import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:ufs_technologies_task/app/modules/models/model_cart.dart';
import 'package:ufs_technologies_task/app/modules/models/model_categories.dart';
import 'package:ufs_technologies_task/app/modules/models/model_categoryfoods.dart';

class HomeController extends GetxController {
  var isDatafetching = false.obs;
  var isMealsLoading = false.obs;

  final RxnString selectedCategory = RxnString();
  ModelCategoryFooditems? modelCategory;

  var meals = <Meal>[].obs;
  var cartItems = <CartItem>[].obs;

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  Future<void> fetchCategories() async {
    try {
      isDatafetching.value = true;
      final response = await http.get(
        Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php"),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        modelCategory = ModelCategoryFooditems.fromJson(data);

        if (modelCategory!.categories.isNotEmpty) {
          selectedCategory.value = modelCategory!.categories.first.strCategory;
          fetchMealsByCategory(selectedCategory.value!);
        }
      } else {
        Get.snackbar(
          "Error",
          "Failed to load categories",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isDatafetching.value = false;
    }
  }

  Future<void> fetchMealsByCategory(String category) async {
    try {
      isMealsLoading.value = true;
      final response = await http.get(
        Uri.parse(
          "https://www.themealdb.com/api/json/v1/1/filter.php?c=$category",
        ),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final mealsModel = MealsModel.fromJson(data);
        meals.assignAll(mealsModel.meals);
      } else {
        meals.clear();
        Get.snackbar(
          "Error",
          "Failed to load meals",
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      meals.clear();
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      isMealsLoading.value = false;
    }
  }

  void addToCart(CartItem item) {
    final existing = cartItems.firstWhereOrNull(
      (element) => element.id == item.id,
    );
    if (existing != null) {
      existing.quantity++;
      cartItems.refresh();
    } else {
      cartItems.add(item);
    }
  }

  void removeFromCart(String id) {
    final existing = cartItems.firstWhereOrNull((element) => element.id == id);
    if (existing != null) {
      if (existing.quantity > 1) {
        existing.quantity--;
      } else {
        cartItems.remove(existing);
      }
      cartItems.refresh();
    }
  }

  int getItemQuantity(String id) {
    final existing = cartItems.firstWhereOrNull((element) => element.id == id);
    return existing?.quantity ?? 0;
  }

  void updateQuantity(String id, int newQuantity) {
    final index = cartItems.indexWhere((item) => item.id == id);
    if (index != -1) {
      cartItems[index].quantity = newQuantity;
      cartItems.refresh();
    }
  }

  void clearCart() {
    cartItems.clear();
    Get.snackbar(
      "Done",
      "Cart cleared",
      backgroundColor: Colors.orange,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
    );
  }
}
