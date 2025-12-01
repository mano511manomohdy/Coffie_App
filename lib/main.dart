import 'package:creativa_coffe/feature/home/ui_screen/home_screen.dart';
import 'package:creativa_coffe/feature/intro/splash.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? islogged = prefs.getBool("isLogged");
  runApp(MainApp(l: islogged));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key, required this.l});
  final bool? l;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: l == true ? const HomeScreen() : const Splash(),
    );
  }
}
