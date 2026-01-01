import 'package:electronics_store/core/constants/app_colors.dart';
import 'package:electronics_store/root.dart';
import 'package:electronics_store/shared/custom_text.dart';
import 'package:electronics_store/shared/logo.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.25),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _controller.forward();

    Future.delayed(
      const Duration(seconds: 3),
      () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Root()),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primary,
              AppColors.primary.withOpacity(0.85),
            ],
          ),
        ),
        child: Column(
          children: [
            const Gap(50),

            /// Logo
            SlideTransition(
              position: _slideAnimation,
              child: Logo(),
            ),

            const Gap(12),

            /// Text
            SlideTransition(
              position: _slideAnimation,
              child: CustomText(
                text: "Delicious food",
                color: Colors.white,
                size: 20,
                weight: FontWeight.bold,
              ),
            ),

            const Spacer(),

            /// Bottom Image
            ScaleTransition(
              scale: _scaleAnimation,
              child: Image.asset(
                "images/download__4_-removebg-preview.png",
              ),
            ),

            const Gap(30),
          ],
        ),
      ),
    );
  }
}
