import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/network/http_client_adapter.dart';

final class _FakeAdapter({final Object? _closeError})
    implements HttpClientAdapter {
  int fetches = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    fetches++;
    return ResponseBody.fromString('ok', 200);
  }

  @override
  void close({bool force = false}) {
    if (_closeError case final error?) {
      Error.throwWithStackTrace(error, StackTrace.current);
    }
  }
}

Future<Object?> _get(HttpClientAdapter adapter) async {
  final dio = Dio()..httpClientAdapter = adapter;
  return (await dio.get<Object?>('https://example.com/')).data;
}

void main() {
  test('starts the native stack once, on the first request', () async {
    var created = 0;
    final native = _FakeAdapter();
    final adapter = LazyHttpClientAdapter(() {
      created++;
      return native;
    });
    expect(created, 0);
    expect(await _get(adapter), 'ok');
    await _get(adapter);
    expect(created, 1);
    expect(native.fetches, 2);
  });

  // An Exception stands for a Java exception, an Error for a linkage problem.
  for (final problem in <Object>[Exception('java'), ArgumentError('config')]) {
    test('falls back for good after a ${problem.runtimeType}', () async {
      var attempts = 0;
      final fallback = _FakeAdapter();
      final adapter = LazyHttpClientAdapter(() {
        attempts++;
        Error.throwWithStackTrace(problem, StackTrace.current);
      }, fallback: () => fallback);
      await _get(adapter);
      await _get(adapter);
      expect(attempts, 1);
      expect(fallback.fetches, 2);
    });
  }

  test('turns requests away once closed', () async {
    final adapter = LazyHttpClientAdapter(() => fail('must stay lazy'))
      ..close();
    await expectLater(_get(adapter), throwsA(isA<DioException>()));
  });

  test('can be closed while the native stack is busy', () async {
    final adapter = LazyHttpClientAdapter(
      () => _FakeAdapter(closeError: StateError('requests are running')),
    );
    await _get(adapter);
    expect(() => adapter.close(force: true), returnsNormally);
  });
}
