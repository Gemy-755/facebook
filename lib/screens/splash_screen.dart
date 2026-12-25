import 'dart:async';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train/core/app_assets.dart';
import 'package:train/core/app_colors.dart';
import 'package:train/screens/login_screen.dart';
import 'package:train/widgets/meta_branding.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/splash';

  final bool autoNavigate;

  const SplashScreen({super.key, this.autoNavigate = true});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.autoNavigate) {
      _timer = Timer(const Duration(seconds: 2), () {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, LoginScreen.routeName);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(flex: 3),
              SvgPicture.asset(
                AppAssets.facebookLogo,
                width: 100,
                height: 100,
              ),
              const Spacer(flex: 4),
              const Padding(
                padding: EdgeInsets.only(bottom: 24),
                child: MetaBranding(showFrom: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
