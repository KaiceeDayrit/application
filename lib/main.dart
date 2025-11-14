import 'package:flutter/material.dart';
import 'tabtocontinue.dart';
import 'login.dart';
import 'signup.dart';
import 'forgetpassword.dart';
import 'home.dart';
import 'recipe.dart';
import 'profile.dart';
import 'diary.dart';
import 'weather.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF6F6FF),
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const TapToContinue());

          case '/login':
            return MaterialPageRoute(builder: (_) => const Login());

          case '/signup':
            return MaterialPageRoute(builder: (_) => const SignUp());

          case '/forgot-password':
            return MaterialPageRoute(builder: (_) => const ForgetPassword());

          case '/home':
            return MaterialPageRoute(builder: (_) => const Home());

          case '/profile':
            return MaterialPageRoute(builder: (_) => const Profile());

          case '/diary':
            return MaterialPageRoute(builder: (_) => const Diary());

          case '/weather':
            return MaterialPageRoute(builder: (_) => const WeatherScreen());

          default:
            return _errorRoute('Unknown route: ${settings.name}');
        }
      },
    );
  }

  MaterialPageRoute _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Navigation Error')),
        body: Center(child: Text(message)),
      ),
    );
  }
}
