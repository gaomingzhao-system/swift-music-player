import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/api_failure.dart';
import 'package:tempo_weather_app/core/network/result.dart';
import 'package:tempo_weather_app/core/network/retry_policy.dart';

import '../../support/fake_server.dart';

void main() {
  /// The failure of a request that is answered with [answer].
  Future<ApiFailure> failureFor(Answer answer, {Duration? timeout}) async {
    final server = await FakeServer.start(answer);
    final result = await FakeServer.client(timeout: timeout).get(
      server.url,
      query: const {},
      decode: (json) => json['temperature']! as num,
    );
    return switch (result) {
      Failure(:final failure) => failure,
      Success(:final value) => fail('Unexpected success: $value'),
    };
  }

  test('decodes the body and sends the query', () async {
    final server = await FakeServer.start(
      (request) => request.reply({'temperature': 21.5}),
    );
    final result = await FakeServer.client().get(
      server.url,
      query: {'latitude': 35.68, 'hourly': 'rain,showers'},
      decode: (json) => json['temperature']! as num,
    );
    expect(result.unwrap(), 21.5);
    expect(server.requests.single.queryParameters, {
      'latitude': '35.68',
      'hourly': 'rain,showers',
    });
  });

  test('explains a rejected request', () async {
    final failure = await failureFor(
      (request) => request.reply({
        'error': true,
        'reason': 'Unknown variable',
      }, status: 400),
    );
    expect(failure, isA<ServerFailure>());
    failure as ServerFailure;
    expect(failure.statusCode, 400);
    expect(failure.reason, 'Unknown variable');
  });

  test('recognises an exhausted request limit', () async {
    expect(
      await failureFor((request) => request.reply({}, status: 429)),
      isA<RateLimitedFailure>(),
    );
  });

  test('survives an error page instead of JSON', () async {
    final failure = await failureFor(
      (request) => request.replyRaw(
        '<html></html>',
        status: 502,
        type: ContentType.html,
      ),
    );
    expect(failure, isA<ServerFailure>());
  });

  test('rejects what it cannot read', () async {
    final answers = <String, Answer>{
      'login page': (request) =>
          request.replyRaw('<html></html>', type: ContentType.html),
      'cut-off JSON': (request) => request.replyRaw('{"temperature":'),
      'list': (request) => request.reply([1]),
      'missing field': (request) => request.reply({'wind': 1}),
      'wrong type': (request) => request.reply({'temperature': 'warm'}),
    };
    for (final MapEntry(key: name, value: answer) in answers.entries) {
      expect(await failureFor(answer), isA<MalformedFailure>(), reason: name);
    }
  });

  test('reports a server that cannot be reached', () async {
    final server = await FakeServer.start((_) {});
    final url = server.url;
    await server.stop();
    final result = await FakeServer.client().get(
      url,
      query: const {},
      decode: (json) => json,
    );
    expect((result as Failure).failure, isA<UnreachableFailure>());
  });

  test('gives up on a server that does not answer', () async {
    expect(
      await failureFor(
        (_) => Completer<void>().future,
        timeout: const Duration(milliseconds: 50),
      ),
      isA<UnreachableFailure>(),
    );
  });

  test('stops when cancelled', () async {
    final token = CancelToken();
    final server = await FakeServer.start((_) => token.cancel());
    final result = await FakeServer.client().get(
      server.url,
      query: const {},
      decode: (json) => json,
      cancelToken: token,
    );
    expect((result as Failure).failure, isA<CancelledFailure>());
  });

  test('repeats only what may heal by itself, twice', () {
    const waits = [Duration(seconds: 1), Duration(seconds: 2), null];
    for (final failure in const [UnreachableFailure(), ServerFailure(503)]) {
      expect([for (var i = 0; i < 3; i++) retryPolicy(i, failure)], waits);
    }
    for (final failure in const [
      RateLimitedFailure(),
      ServerFailure(400),
      MalformedFailure('?'),
      CancelledFailure(),
    ]) {
      expect(retryPolicy(0, failure), isNull);
    }
    expect(retryPolicy(0, StateError('bug')), isNull);
  });
}
