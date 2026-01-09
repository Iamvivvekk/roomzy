import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:roomzy/features/auth/presentation/bloc/auth_bloc.dart';

import '../../../../core/config/route/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _redirect();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          switch (state) {
            case AuthAuthenticated():
              return context.goNamed(RouteNames.home);
            case AuthLoading():
              return;
            default:
              return context.goNamed(RouteNames.login);
          }
        },
        child: Center(
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: 0.5, end: 1.0),
            duration: Duration(milliseconds: 800),
            builder: (context, value, child) {
              return Transform.scale(scale: value, child: child);
            },
            child: Image.asset("assets/images/roomzy_logo.png", height: 60),
          ),
        ),
      ),
    );
  }

  Future<void> _redirect() async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) {
      return;
    }
    context.read<AuthBloc>().add(AuthGetUserEvent());
  }
}
