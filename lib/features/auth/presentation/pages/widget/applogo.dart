import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Transform.translate(
        offset: Offset(-9.0, 0.0),
        child: SizedBox(
          width: 170,
          child: Image.asset(
            "assets/images/roomzy_logo.png",
            fit: BoxFit.fitHeight,
          ),
        ),
      ),
    );
  }
}
