import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class TVController extends GetxController {
  var shows = <dynamic>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    fetchShows();
    super.onInit();
  }

  Future<void> fetchShows() async {
    try {
      isLoading.value = true;
      final url = Uri.parse("https://api.tvmaze.com/shows");
      final res = await http.get(url);
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        shows.value = data;
      } else {
        shows.clear();
        Get.snackbar("Error", "Gagal fetch shows: ${res.statusCode}");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
