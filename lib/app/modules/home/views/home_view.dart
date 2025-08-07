import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ufs_technologies_task/app/modules/home/views/carts.dart';
import 'package:ufs_technologies_task/app/modules/models/model_cart.dart';
import 'package:ufs_technologies_task/app/routes/app_pages.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      floatingActionButton: Obx(() {
        return controller.cartItems.isNotEmpty
            ? FloatingActionButton.extended(
                onPressed: () => Get.to(() => CartView()),
                label: const Text("View Cart"),
                icon: const Icon(Icons.shopping_cart),
                backgroundColor: Colors.orange,
              )
            : const SizedBox.shrink();
      }),

      appBar: AppBar(
        title: const Text('Delivery App'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              Get.offAllNamed(Routes.LOGIN);
            },
          ),
        ],
      ),
      body: Obx(
        () => controller.isDatafetching.value
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButton<String>(
                        isExpanded: true,
                        hint: const Text('Select Category'),
                        value: controller.selectedCategory.value,
                        underline: const SizedBox(),
                        items: controller.modelCategory!.categories.map((
                          category,
                        ) {
                          return DropdownMenuItem<String>(
                            value: category.strCategory,
                            child: Text(category.strCategory.toString()),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            controller.selectedCategory.value = value;
                            controller.fetchMealsByCategory(value);
                          }
                        },
                      ),
                    ),
                  ),
                  if (controller.selectedCategory.value != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${controller.selectedCategory.value} Meals',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: Obx(
                      () => controller.isMealsLoading.value
                          ? const Center(child: CircularProgressIndicator())
                          : controller.meals.isEmpty
                          ? const Center(
                              child: Text(
                                "No meals found",
                                style: TextStyle(fontSize: 16),
                              ),
                            )
                          : Padding(
                              padding: const EdgeInsets.all(10),
                              child: GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      childAspectRatio: 3 / 4,
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 10,
                                    ),
                                itemCount: controller.meals.length,
                                itemBuilder: (context, index) {
                                  final meal = controller.meals[index];
                                  return SizedBox(
                                    height: 250,
                                    child: Card(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      elevation: 4,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                const BorderRadius.vertical(
                                                  top: Radius.circular(12),
                                                ),
                                            child: Image.network(
                                              meal.strMealThumb ?? '',
                                              height: 120,
                                              fit: BoxFit.cover,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                    return Container(
                                                      color: Colors.grey[300],
                                                      height: 120,
                                                      child: const Icon(
                                                        Icons.food_bank,
                                                        size: 50,
                                                        color: Colors.grey,
                                                      ),
                                                    );
                                                  },
                                              loadingBuilder:
                                                  (context, child, progress) {
                                                    if (progress == null)
                                                      return child;
                                                    return Container(
                                                      height: 120,
                                                      color: Colors.grey[200],
                                                      child: const Center(
                                                        child:
                                                            CircularProgressIndicator(),
                                                      ),
                                                    );
                                                  },
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Text(
                                                  meal.strMeal ?? '',
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                                const SizedBox(height: 8),
                                                Obx(() {
                                                  final isAdded = controller
                                                      .cartItems
                                                      .any(
                                                        (item) =>
                                                            item.id ==
                                                            meal.idMeal,
                                                      );

                                                  return ElevatedButton.icon(
                                                    onPressed: isAdded
                                                        ? null
                                                        : () {
                                                            controller.addToCart(
                                                              CartItem(
                                                                id:
                                                                    meal.idMeal ??
                                                                    '',
                                                                name:
                                                                    meal.strMeal ??
                                                                    '',
                                                                imageUrl:
                                                                    meal.strMealThumb ??
                                                                    '',
                                                              ),
                                                            );
                                                          },
                                                    icon: Icon(
                                                      isAdded
                                                          ? Icons.check_circle
                                                          : Icons
                                                                .add_shopping_cart,
                                                    ),
                                                    label: Text(
                                                      isAdded ? "Added" : "Add",
                                                    ),
                                                    style: ElevatedButton.styleFrom(
                                                      backgroundColor:
                                                          Colors.orange,
                                                      foregroundColor:
                                                          Colors.white,
                                                      minimumSize:
                                                          const Size.fromHeight(
                                                            36,
                                                          ),
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10,
                                                            ),
                                                      ),
                                                    ),
                                                  );
                                                }),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
