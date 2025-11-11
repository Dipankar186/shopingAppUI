import 'package:get/get.dart';
import 'package:userpostapp/Utils/AppLogger.dart';
import 'package:userpostapp/Utils/Constants.dart';

class ApiClient extends GetConnect implements GetxService {
  final AppLogger logger = AppLogger();
  late String token = Constants.TOKEN;
  late String appBaseUrl;

  late Map<String, String> _mainheaders;
  ApiClient({required this.appBaseUrl}) {
    baseUrl = appBaseUrl;
    timeout = Duration(seconds: 120);
    _mainheaders = {
      'Content-type': 'applicatin/json; charset = UTF-8',
      'authrization': 'Bearer$token',
    };
  }

  Future<Response> getData(String url) async {
    try {
      Response response = await get(url, headers: _mainheaders);
      return response;
    } catch (e) {
      return Response(statusCode: 1, statusText: e.toString());
    }
  }
}
