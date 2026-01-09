import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:roomzy/core/common/widgets/buttons/custom_elevated_button.dart';
import 'package:roomzy/core/common/widgets/buttons/outlined_icon_button.dart';
import 'package:roomzy/core/common/widgets/custom_text_field.dart';
import 'package:roomzy/core/common/widgets/loader.dart';
import 'package:roomzy/core/config/route/app_routes.dart';
import 'package:roomzy/core/config/theme/app_colors.dart';
import 'package:roomzy/core/config/theme/app_themes.dart';
import 'package:roomzy/core/extensions/context_extensions.dart';
import 'package:roomzy/core/utils/show_snackbar.dart';
import 'package:roomzy/features/auth/domain/utils/input_validator.dart';
import 'package:roomzy/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:roomzy/features/auth/presentation/pages/widget/applogo.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late final FocusNode _emailFocus;
  late final FocusNode _passwordFocus;
  late final TextEditingController _email;
  late final TextEditingController _password;

  late GlobalKey<FormState> _formKey;

  late bool _obsecureText;

  @override
  void dispose() {
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _emailFocus = FocusNode();
    _passwordFocus = FocusNode();
    _email = TextEditingController();
    _password = TextEditingController();

    _formKey = GlobalKey<FormState>();

    _obsecureText = true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _emailFocus.unfocus();
        _passwordFocus.unfocus();
      },
      child: Scaffold(
        extendBody: false,
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            Form(
              key: _formKey,
              child: Container(
                height: context.height,
                padding: context.paddingHorizontal,
                child: SingleChildScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      SizedBox(height: context.paddingTop),

                      AppLogo(),
                      Text(
                        "Let's get you Login!",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontFamily: AppThemes.libreBaskervilleFont,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Enter your information below",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 22),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedIconElevatedButton(
                              onPressed: () {},
                              icon: SvgPicture.asset("assets/icons/google.svg"),
                              buttonText: "Google",
                              btnBgColor: AppColors.transparent,
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: OutlinedIconElevatedButton(
                              onPressed: () {},
                              icon: Icon(
                                Icons.facebook,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              buttonText: "Facebook",
                              btnBgColor: AppColors.transparent,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: context.height * 0.04),
                      Row(
                        children: [
                          Expanded(child: Divider()),
                          Padding(
                            padding: context.paddingHorizontal,
                            child: Text(
                              "Or login with",
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary
                                        .withAlpha((0.5 * 255).round()),
                                  ),
                            ),
                          ),
                          Expanded(child: Divider()),
                        ],
                      ),
                      SizedBox(height: context.height * 0.04),

                      CustomTextFormField(
                        hintText: "Enter Email",
                        labelText: "Email Address",
                        validator: InputValidator.validateEmail,
                        focusNode: _emailFocus,
                        controller: _email,
                        onTap: () {
                          FocusScope.of(context).requestFocus(_emailFocus);
                          setState(() {});
                        },

                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_passwordFocus);
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 8),
                      CustomTextFormField(
                        hintText: "Enter Password",
                        labelText: "Password",
                        focusNode: _passwordFocus,
                        controller: _password,
                        validator: InputValidator.validatePassword,
                        obsecureText: _obsecureText,
                        suffix: GestureDetector(
                          onTap: () {
                            _obsecureText = !_obsecureText;
                            setState(() {});
                          },
                          child: SizedBox(
                            height: 20,
                            width: null,
                            child: AnimatedSwitcher(
                              duration: Duration(milliseconds: 200),
                              child: _obsecureText
                                  ? SvgPicture.asset(
                                      key: ValueKey(_obsecureText),
                                      "assets/icons/visibility-on.svg",
                                      fit: BoxFit.fitHeight,
                                    )
                                  : SvgPicture.asset(
                                      key: ValueKey(_obsecureText),
                                      "assets/icons/visibility-off.svg",
                                      fit: BoxFit.fitHeight,
                                    ),
                            ),
                          ),
                        ),
                        onTap: () {
                          FocusScope.of(context).requestFocus(_passwordFocus);
                          setState(() {});
                        },
                      ),
                      SizedBox(height: 4),
                      Align(
                        heightFactor: 0.5,
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: Text("Forgot password?"),
                        ),
                      ),

                      SizedBox(height: 12),

                      BlocConsumer<AuthBloc, AuthState>(
                        listener: (context, state) {
                          switch (state) {
                            case AuthFailure():
                              showSnackbar(context, state.failure.message);
                            case AuthAuthenticated():
                              context.goNamed(RouteNames.home);
                            default:
                              return;
                          }
                        },
                        builder: (context, state) {
                          return CustomElevatedButton(
                            onPressed: _loginHandler,
                            buttonText: "Login",
                            child: state is AuthLoading ? Loader() : null,
                          );
                        },
                      ),

                      SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: context.paddingTop,
              right: 0,
              left: 0,
              child: Center(
                child: Text.rich(
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  TextSpan(
                    text: "Don't have an account? ",
                    children: [
                      TextSpan(
                        text: "Register Now",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w900,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.pushNamed(RouteNames.signup);
                          },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _loginHandler() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthLoginEvent(
          email: _email.text.trim(),

          password: _password.text.trim(),
        ),
      );
    }
  }
}
