import 'package:chatapp/screens/chat_screen.dart';
import 'package:chatapp/screens/register_screen.dart';
import 'package:chatapp/screens/signin_screen.dart';
import 'package:chatapp/screens/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _auth = FirebaseAuth.instance;

  MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // home: const ChatScreen(),
      initialRoute: _auth.currentUser != null
          ? ChatScreen.screenRoutes
          : WelcomeScreen.screenRoutes,
      routes: {
        WelcomeScreen.screenRoutes: (context) => const WelcomeScreen(),
        RegeisterScreen.screenRoutes: (context) => const RegeisterScreen(),
        SignInScreen.screenRoutes: (context) => const SignInScreen(),
        ChatScreen.screenRoutes: (context) => const ChatScreen(),
      },
    );
  }
}
