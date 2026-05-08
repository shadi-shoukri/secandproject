import 'package:flutter/material.dart';
import '../model/product.dart';
import 'product_details_screen.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  final List<Product> products = [
    Product(
      name: "Phone",
      price: 200,
      description: "Smart phone device",
      image: "assets/images/Samsung-Galaxy-S25-official-render-1-1154x1154.webp",
    ),
    Product(
      name: "Laptop",
      price: 800,
      description: "High performance laptop",
      image: "assets/images/a-hp-spectre-x360-4k-oled-laptop-computer-taken-on-october-8-2021.webp",
    ),
    Product(
      name: "Headphones",
      price: 50,
      description: "Wireless headphones",
      image: "assets/images/headphones-gaming-headset-3d-rendering-listening-audio-electronic-device-photo.webp",
    ),
    Product(
      name: "PC",
      price: 50,
      description: "Desktop PC for gaming",
      image: "assets/images/CB-GAM-CORE-VERT_UV_01 new.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        backgroundColor: Colors.blue,
        title: const Text(
          "Products",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,

        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

        itemBuilder: (context, index) {
          final product = products[index];

          return GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailsScreen(
                    name: product.name,
                    price: product.price,
                    description: product.description,
                    image: product.image,
                  ),
                ),
              );

              if (result != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(result)),
                );
              }
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: AssetImage(product.image),
                  fit: BoxFit.cover,
                ),
              ),

            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                borderRadius: BorderRadius.circular(15),

              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   //mainAxisAlignment: MainAxisAlignment.center,
                   Text(
                     product.name,
                     style: const TextStyle(
                       color: Colors.white,
                       fontSize: 18,
                       fontWeight: FontWeight.bold,
                     ),
                   ),

                   Text(
                     "${product.price} \$",
                     style: const TextStyle(color: Colors.white),)
                ],
              ),
            ),),
          );
        },
      ),
    );
  }
}
