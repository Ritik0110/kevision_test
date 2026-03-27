import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/home_model/product_model.dart';
import '../../services/network_api_services.dart';
import '../../utils/app_routes.dart';
import '../../utils/app_urls.dart';
import '../../utils/app_variables.dart';

class HomeController extends GetxController {
  final scrollController = ScrollController();
  

  var isLoading = true.obs;
  var isMoreLoading = false.obs;
  var hasMore = true.obs;
  int total = 0;
  var service = NetWorkApiService();
  var model = ProductModel();
  var productData = <Products>[].obs;
  final int limit = 10;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    scrollController.addListener(() async{
      if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
        if (hasMore.value && !isMoreLoading.value) {
          await getProductData();
        }
      }
    });
  }


  Future getProductData()async{
    var resp = await service.getApi(AppUrls.products,queryParameters: {
      "limit": limit,
      "skip":productData.length
    });
    model = ProductModel.fromJson(resp);
    total = model.total!.toInt();
    productData.addAll(model.products!);
  }
  void logout() async{
    var pref = await SharedPreferences.getInstance();
    pref.remove(AppVariables.userId);
    Get.offAllNamed(AppRoutes.login);
  }

  Future<void> fetchProducts() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      productData.clear();
      await getProductData();

    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }



  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
