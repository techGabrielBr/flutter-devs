import 'package:http/http.dart' as http;

class HttpClient {
  final http.Client client;

  HttpClient(this.client);

  Future<http.Response> get(String url) async {
    return await client.get(Uri.parse(url));
  }
}