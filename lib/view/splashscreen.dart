import 'package:ai39a/constants/app_images.dart';
import 'package:ai39a/view/authentication/login_screen.dart';
import 'package:ai39a/view/dashboard/dashboard_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  getData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? userId = await prefs.getString('userId');

    await Future.delayed(Duration(seconds: 3), () {
      if (userId == null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => LoginScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => DashboardScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(facebookIcon),

          CupertinoActivityIndicator(),
          CircularProgressIndicator(),

          SpinKitHourGlass(color: Colors.blue, size: 50.0),
          SpinKitDancingSquare(color: Colors.blue, size: 50.0),
        ],
      ),
    );
  }
}