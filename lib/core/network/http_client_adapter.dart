import 'dart:io' show Platform;
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart';

/// Builds a [HttpClientAdapter] on demand.
typedef AdapterFactory = HttpClientAdapter Function();

/// The platform's own HTTP stack: Cronet on Android, NSURLSession on iOS and
/// macOS, `dart:io` on Linux and Windows.
HttpClientAdapter createHttpClientAdapter() =>
    LazyHttpClientAdapter(switch (Platform.operatingSystem) {
      'android' => _cronet,
      'ios' || 'macos' => _urlSession,
      _ => IOHttpClientAdapter.new,
    });

// The app keeps its own forecast cache, so neither stack may write responses
// (whose URLs contain coordinates) to disk.
HttpClientAdapter _cronet() =>
    CronetAdapter(CronetEngine.build(cacheMode: .disabled, enableBrotli: true));

HttpClientAdapter _urlSession() =>
    CupertinoAdapter(URLSessionConfiguration.ephemeralSessionConfiguration());

/// Creates its delegate on the first request and stays on `dart:io` for good
/// when the native stack cannot start, e.g. without Google Play services.
final class LazyHttpClientAdapter(
  final AdapterFactory _create, {
  final AdapterFactory _fallback = IOHttpClientAdapter.new,
}) implements HttpClientAdapter {
  HttpClientAdapter? _delegate;
  var _closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (_closed) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'The HTTP client is closed.',
      );
    }
    return await _resolve().fetch(options, requestStream, cancelFuture);
  }

  HttpClientAdapter _resolve() {
    if (_delegate case final delegate?) return delegate;
    try {
      return _delegate = _create();
    } on Object {
      // Java exceptions, linkage errors and argument errors all mean the same.
      return _delegate = _fallback();
    }
  }

  @override
  void close({bool force = false}) {
    _closed = true;
    try {
      _delegate?.close(force: force);
    } on Object {
      // Both native stacks refuse to stop while a request is running. The
      // closed flag already turns new requests away, so nothing is left to do.
    }
  }
}
