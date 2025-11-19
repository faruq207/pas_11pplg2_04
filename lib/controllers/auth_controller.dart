import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/routes.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  Future<void> login(String username, String password) async {
    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse("https://mediadwi.com/api/latihan/login"),
        body: {
          "username": username,
          "password": password,
        },
      );

      final data = json.decode(response.body);

      if (response.statusCode == 200 && data["status"] == true) {
        // ambil token
        final token = data["token"];

        // simpan ke SharedPreferences
        SharedPreferences pref = await SharedPreferences.getInstance();
        await pref.setString("token", token);

        Get.offAllNamed(Routes.home);
      } else {
        Get.snackbar("Login Gagal", data["message"]);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.remove("token");
    Get.offAllNamed(Routes.login);
  }
}
