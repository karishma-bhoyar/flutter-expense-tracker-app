import 'package:dio/dio.dart';

Future<void> testApiConnection() async {
  final dio = Dio();

  try {
    final response = await dio.get('http://127.0.0.1:8000/openapi.json');

    print('Backend Connected Successfully!');
    print('Status Code: ${response.statusCode}');
    print('Response received: ${response.data != null}');
  } on DioException catch (e) {
    print('Connection Failed!');
    print(e.message);
  }
}
