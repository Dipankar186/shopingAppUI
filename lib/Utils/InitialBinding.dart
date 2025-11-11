import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:userpostapp/Utils/ApiClient.dart';
import 'package:userpostapp/Utils/Constants.dart';

Future<void> init() async {
  Get.lazyPut(() => ApiClient(appBaseUrl: Constants.BASEURL));
}
