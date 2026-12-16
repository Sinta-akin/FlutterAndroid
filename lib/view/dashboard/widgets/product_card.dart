import 'package:android1/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final ProductModel? data;

  const ProductCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: const Text("hello"),
          title: Text(
            data?.name ?? "----",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: const Text("this is subtitle"),
          trailing: const Icon(Icons.star_border),
        ),
        Image.asset("assets/images/apple.png"),
      ],
    );
  }
}
