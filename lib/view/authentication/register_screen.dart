import 'package:android1/model/user_model.dart';
import 'package:android1/viewmodel/user_view_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool visibility = true;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("abc@gmail.com"),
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
            controller: passwordController,
            keyboardType: TextInputType.text,
            obscureText: visibility,
            decoration: InputDecoration(
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(
                  visibility == true ? Icons.visibility : Icons.visibility_off,
                ),
              ),
              hint: const Text("*******"),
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
            controller: nameController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("full name"),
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
            controller: addressController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("kathmandu"),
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
            controller: contactController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hint: const Text("98*******"),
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
          SizedBox(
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
                final success = await vm.register(
                  emailController.text,
                  passwordController.text,
                );
                if (!mounted) return;
                if (success) {
                  final model = UserModel(
                    id: vm.userId ?? "",
                    name: nameController.text,
                    address: addressController.text,
                    contact: contactController.text,
                    email: emailController.text,
                  );
                  final response = await vm.addUser(vm.userId ?? "", model);
                  if (!mounted) return;
                  if (response) {
                    Navigator.pop(context);
                  } else {
                    Fluttertoast.showToast(msg: vm.error.toString());
                  }
                } else {
                  Fluttertoast.showToast(msg: vm.error.toString());
                }
              },
              child: const Text("Register"),
            ),
          ),
        ],
      ),
    );
  }
}
