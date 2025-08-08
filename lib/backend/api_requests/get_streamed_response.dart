import 'package:http/http.dart' as http;

/// Sends the prepared [request] and returns the streamed response.
/// FlutterFlow-generated ApiManager expects this helper to exist.
Future<http.StreamedResponse> getStreamedResponse(
  http.BaseRequest request, {
  http.Client? client,
}) async {
  final c = client ?? http.Client();
  try {
    return await c.send(request);
  } finally {
    if (client == null) {
      c.close();
    }
  }
}
