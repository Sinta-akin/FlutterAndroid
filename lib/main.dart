import 'package:android1/firebase_options.dart';
import 'package:android1/repository/product_repo.dart';
import 'package:android1/repository/product_repo_impl.dart';
import 'package:android1/repository/user_repo.dart';
import 'package:android1/repository/user_repo_impl.dart';
import 'package:android1/view/splash_screen.dart';
import 'package:android1/viewmodel/product_view_model.dart';
import 'package:android1/viewmodel/user_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(create: (_) => UserRepoImpl()),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(repo: context.read<UserRepo>()),
        ),
        Provider<ProductRepo>(create: (_) => ProductRepoImpl()),
        ChangeNotifierProvider<ProductViewModel>(
          create: (context) =>
              ProductViewModel(repo: context.read<ProductRepo>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          appBarTheme: AppBarThemeData(backgroundColor: Colors.white),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
