import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/open_meteo_client.dart';

/// Answers one request.
typedef Answer = FutureOr<void> Function(HttpRequest request);

/// A local HTTP server, so that tests cover the real client.
final class FakeServer._(final HttpServer _server) {
  static Future<FakeServer> start(Answer answer) async {
    final server = FakeServer._(await .bind(InternetAddress.loopbackIPv4, 0));
    server._server.listen((request) async {
      server.requests.add(request.uri);
      try {
        await answer(request);
      } on Exception {
        // The client gave up in the meantime.
      }
    });
    addTearDown(() => server._server.close(force: true));
    return server;
  }

  final List<Uri> requests = [];

  String get url => 'http://127.0.0.1:${_server.port}/v1/test';

  /// A client that talks to servers like this one.
  static OpenMeteoClient client({Duration? timeout}) {
    final dio = Dio(BaseOptions(receiveTimeout: timeout));
    addTearDown(() => dio.close(force: true));
    return OpenMeteoClient(dio);
  }

  Future<void> stop() => _server.close(force: true);
}

extension HttpRequestX on HttpRequest {
  Future<void> reply(Object? json, {int status = 200}) =>
      replyRaw(jsonEncode(json), status: status);

  Future<void> replyRaw(
    String body, {
    int status = 200,
    ContentType? type,
  }) async {
    response
      ..statusCode = status
      ..headers.contentType = type ?? ContentType.json
      ..write(body);
    await response.close();
  }
}
