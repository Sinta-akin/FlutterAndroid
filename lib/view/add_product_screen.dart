import 'package:android1/model/product_model.dart';
import 'package:android1/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ProductViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: Column(
        children: [
          TextFormField(
            controller: nameController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("product name"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: priceController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("Rs 20"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: descController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("product description"),
              filled: true,
              fillColor: Colors.grey.shade100,
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.transparent),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
          ),
          const SizedBox(height: 20),
          vm.loading
              ? const CircularProgressIndicator()
              : SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      final model = ProductModel(
                        id: "",
                        name: nameController.text,
                        price: double.tryParse(priceController.text) ?? 0.0,
                        description: descController.text,
                      );
                      final success = await vm.addProduct(model);
                      if (!mounted) return;
                      if (success) {
                        Fluttertoast.showToast(
                          msg: "product added successfully",
                        );
                        Navigator.pop(context);
                      } else {
                        Fluttertoast.showToast(msg: vm.error.toString());
                      }
                    },
                    child: const Text("Add Product"),
                  ),
                ),
        ],
      ),
    );
  }
}
