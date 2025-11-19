import 'package:pas_11pplg2_04/controllers/auth_controller.dart';
import 'package:pas_11pplg2_04/controllers/login_controller.dart';
import 'package:get/get.dart';

class LoginBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController());
  }

}