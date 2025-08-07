import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ufs_technologies_task/app/modules/home/controllers/home_controller.dart';

class CartView extends GetView<HomeController> {
  CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Cart'), centerTitle: true),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const Center(child: Text("Cart is empty"));
        }
        return ListView.builder(
          itemCount: controller.cartItems.length,
          itemBuilder: (context, index) {
            final item = controller.cartItems[index];
            return ListTile(
              leading: Image.network(
                item.imageUrl,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(item.name),
              subtitle: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () {
                      if (item.quantity > 1) {
                        controller.updateQuantity(item.id, item.quantity - 1);
                      } else {
                        controller.removeFromCart(item.id);
                      }
                    },
                  ),
                  Text(
                    '${item.quantity}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      controller.updateQuantity(item.id, item.quantity + 1);
                    },
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }
}
