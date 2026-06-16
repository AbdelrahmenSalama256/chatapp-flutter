import 'package:chatapp/screens/register_screen.dart';
import 'package:chatapp/screens/signin_screen.dart';
import 'package:chatapp/widgets/my_button.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  static String screenRoutes = 'Welcome_screen';
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(
                  width: 85,
                  height: 85,
                  child: Image.asset("images/logo.png"),
                ),
                Text(
                  "Massage Me",
                  style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                      color: Colors.blue.shade900.withOpacity(0.9)),
                ),
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            MyButton(
                color: Color.fromRGBO(245, 127, 23, 1),
                title: "Sign In",
                onPressed: () {
                  Navigator.pushNamed(context, SignInScreen.screenRoutes);
                }),
            MyButton(
                color: Colors.blue.shade900.withOpacity(0.9),
                title: "Regeister",
                onPressed: () {
                  Navigator.pushNamed(context, RegeisterScreen.screenRoutes);
                }),
          ],
        ),
      ),
    );
  }
}
