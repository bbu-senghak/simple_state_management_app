import 'package:flutter/material.dart';
import 'package:simple_state_management_app/data/local/user_data_local.dart';
import 'package:simple_state_management_app/modules/auth/login_view.dart';
import 'package:simple_state_management_app/screens/product/product_screen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _openNextScreen();
  }

  Future<void> _openNextScreen() async {
    await Future.delayed(Duration(seconds: 1));
    if (!mounted) {
      return;
    }

    var nextScreen = UserDataLocal.getAccessToken().isEmpty
        ? LoginView()
        : ProductScreen();

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => nextScreen),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyan,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Colors.white),
            SizedBox(height: 20),
            Text("Loading", style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
