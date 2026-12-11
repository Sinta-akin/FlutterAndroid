import 'package:android1/firebase_options.dart';
import 'package:android1/repository/user_repo.dart';
import 'package:android1/repository/user_repo_impl.dart';
import 'package:android1/view/authentication/login_screen.dart';
import 'package:android1/viewmodel/user_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:android1/view/splashscreen.dart';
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
              UserViewModel(userRepo: context.read<UserRepo>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          appBarTheme: const AppBarTheme(backgroundColor: Colors.white),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
