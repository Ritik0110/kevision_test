import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/home_control/home_controller.dart';
import '../../models/home_model/product_model.dart';
import '../common_widgets/common_button.dart';
import '../common_widgets/custom_text.dart';
import '../../utils/extension/extension.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        title: CustomText.semiBoldText(
          title: "Products",
          fontSize: 20,
          color: Colors.white,
        ),
        actions: [
          IconButton(
            onPressed: controller.logout,
            icon: const Icon(Icons.logout, color: Colors.white),
          ),
        ],
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: SizedBox());
        }else if (controller.productData.isEmpty) {
          return const Center(child: Text("No products found"));
        }
        return RefreshIndicator(
          onRefresh: controller.fetchProducts,
          child: ListView.separated(
            controller: controller.scrollController,
            padding: const EdgeInsets.all(12),
            itemCount: controller.productData.length + (controller.isMoreLoading.value ? 1 : 0),
            separatorBuilder: (context, index) => 12.sizedBoxHeight,
            itemBuilder: (context, index) {
              if (index < controller.productData.length) {
                var product = controller.productData[index];
                return _buildProductCard(product);
              } else {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              }
            },
          ),
        );
      }),
    );
  }

  Widget _buildProductCard(Products product) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                product.images?.first ?? '',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Container(width: 100, height: 100, color: Colors.grey.shade200),
              ),
            ),
            12.sizedBoxWidth,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText.boldText(
                    title: product.title??"",
                    fontSize: 16,
                    maxLines: 1,
                    isCenter: false,
                  ),
                  4.sizedBoxHeight,
                  CustomText.regularText(
                    title: product.description??"",
                    fontSize: 12,
                    maxLines: 2,
                    isCenter: false,
                    color: Colors.grey.shade600,
                  ),
                  8.sizedBoxHeight,
                  Row(
                    children: [
                      CustomText.boldText(
                        title: "\$${product.price}",
                        fontSize: 16,
                        isCenter: false,
                      ),
                      8.sizedBoxWidth,
                      CustomText.mediumText(
                        title: "${product.discountPercentage}% off",
                        fontSize: 12,
                        color: Colors.blue,
                        isCenter: false,
                      ),
                    ],
                  ),
                  4.sizedBoxHeight,
                  Row(
                    children: List.generate(5, (index) {
                      return Icon(
                        Icons.star,
                        size: 16,
                        color: index < product.rating!.floor()
                            ? Colors.orange
                            : Colors.grey.shade300,
                      );
                    }),
                  ),
                  4.sizedBoxHeight,
                  CustomText.mediumText(
                    title: product.category??"",
                    fontSize: 12,
                    color: Colors.blue,
                    isCenter: false,
                  ),
                  10.sizedBoxHeight,
                  CommonButton(
                    textLabel: "Add to Cart",
                    btnWidth: 120,
                    btnHeight: 35,
                    fontSize: 14,
                    buttonColor: const Color(0xFF2196F3),
                    txtCol: Colors.white,
                    rounded: 8,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
