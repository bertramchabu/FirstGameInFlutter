import 'package:first_game_in_flutter/screens/authentication_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animated_splash/flutter_animated_splash.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      const Color.fromARGB(211, 41, 2, 114),
      const Color.fromARGB(255, 82, 5, 12),
      const Color.fromARGB(171, 13, 253, 33),
      const Color.fromARGB(251, 0, 233, 250),
    ];

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: colors,
            radius: 12,
            center: Alignment.bottomLeft,
            tileMode: TileMode.repeated,
            // focal: AlignmentGeometry.xy(0, 0),
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSplash(
                type: Transition.fade,
                curve: Curves.fastLinearToSlowEaseIn,
                navigator: const LoginScreen(),
                durationInSeconds: 3,
                child: Text("Your Splash"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
