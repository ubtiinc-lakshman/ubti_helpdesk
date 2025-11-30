import 'package:flutter/material.dart';

class BackgroundLogo extends StatelessWidget {
  final Widget child;

  const BackgroundLogo({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Logo
        Center(
          child: Opacity(
            opacity: 0.08, // Transparent watermark feel
            child: Container(
              margin: const EdgeInsets.only(bottom: 40),
              child: Image.asset(
                "assets/images/app_logo.png",
                width: 300,
                height: 300,
                fit: BoxFit.contain,
                color: Colors.black.withOpacity(0.15),
                // subtle shadow effect
                colorBlendMode: BlendMode.srcATop,
              ),
            ),
          ),
        ),

        // Your actual screen UI
        child,
      ],
    );
  }
}
