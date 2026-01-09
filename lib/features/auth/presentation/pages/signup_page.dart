import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:roomzy/core/common/widgets/buttons/custom_elevated_button.dart';
import 'package:roomzy/core/common/widgets/custom_text_field.dart';
import 'package:roomzy/core/common/widgets/loader.dart';
import 'package:roomzy/core/config/route/app_routes.dart';
import 'package:roomzy/core/config/theme/app_themes.dart';
import 'package:roomzy/core/extensions/context_extensions.dart';
import 'package:roomzy/core/utils/show_snackbar.dart';
import 'package:roomzy/features/auth/domain/utils/input_validator.dart';
import 'package:roomzy/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:roomzy/features/auth/presentation/pages/widget/applogo.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  late final FocusNode _emailFocus;
  late final FocusNode _passwordFocus;
  late final FocusNode _firstNameFocus;
  late final FocusNode _lastNameFocus;
  late final FocusNode _confirmPasswordFocus;
  late final TextEditingController _email;
  late final TextEditingController _password;
  late final TextEditingController _confirmPassword;
  late final TextEditingController _firstName;
  late final TextEditingController _lastName;
  late bool _obsecurePassword;
  late bool _obsecureConfirmPassword;
  late GlobalKey<FormState> _formKey;

  @override
  void dispose() {
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _email.dispose();
    _password.dispose();
    _firstNameFocus.dispose();
    _lastNameFocus.dispose();
    _confirmPasswordFocus.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _emailFocus = FocusNode();
    _passwordFocus = FocusNode();
    _firstNameFocus = FocusNode();
    _lastNameFocus = FocusNode();
    _confirmPasswordFocus = FocusNode();

    _email = TextEditingController();
    _password = TextEditingController();
    _confirmPassword = TextEditingController();
    _firstName = TextEditingController();
    _lastName = TextEditingController();

    _formKey = GlobalKey<FormState>();

    _obsecurePassword = true;
    _obsecureConfirmPassword = true;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        extendBody: false,
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            Container(
              height: context.height,
              padding: context.paddingHorizontal,
              child: SingleChildScrollView(
                physics: NeverScrollableScrollPhysics(),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      SizedBox(height: context.paddingTop),
                      AppLogo(),
                      Text(
                        "Register Now!",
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

                      SizedBox(height: context.height * 0.04),

                      CustomTextFormField(
                        height: 8,
                        hintText: "Enter Email",
                        labelText: "Email Address",
                        focusNode: _emailFocus,
                        validator: InputValidator.validateEmail,
                        controller: _email,
                        onTap: () {
                          FocusScope.of(context).requestFocus(_emailFocus);
                          setState(() {});
                        },

                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_firstNameFocus);
                          setState(() {});
                        },
                      ),

                      CustomTextFormField(
                        height: 8,
                        hintText: "Enter First Name",
                        labelText: "First Name",
                        focusNode: _firstNameFocus,
                        validator: InputValidator.validateName,
                        controller: _firstName,
                        onTap: () {
                          FocusScope.of(context).requestFocus(_firstNameFocus);
                          setState(() {});
                        },

                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_lastNameFocus);
                          setState(() {});
                        },
                      ),

                      CustomTextFormField(
                        height: 8,
                        hintText: "Enter Last Name",
                        labelText: "Last Name",
                        focusNode: _lastNameFocus,
                        controller: _lastName,
                        validator: InputValidator.validateName,

                        onTap: () {
                          FocusScope.of(context).requestFocus(_lastNameFocus);
                          setState(() {});
                        },

                        onFieldSubmitted: (value) {
                          FocusScope.of(context).requestFocus(_passwordFocus);
                          setState(() {});
                        },
                      ),

                      CustomTextFormField(
                        height: 8,
                        hintText: "Enter Password",
                        labelText: "Password",
                        focusNode: _passwordFocus,
                        controller: _password,
                        validator: InputValidator.validatePassword,
                        obsecureText: _obsecurePassword,
                        suffix: GestureDetector(
                          onTap: () {
                            _obsecurePassword = !_obsecurePassword;
                            setState(() {});
                          },
                          child: SizedBox(
                            height: 20,
                            width: null,
                            child: AnimatedSwitcher(
                              duration: Duration(milliseconds: 200),
                              child: _obsecurePassword
                                  ? SvgPicture.asset(
                                      key: ValueKey(_obsecurePassword),
                                      "assets/icons/visibility-off.svg",
                                      fit: BoxFit.fitHeight,
                                    )
                                  : SvgPicture.asset(
                                      key: ValueKey(_obsecurePassword),
                                      "assets/icons/visibility-on.svg",
                                      fit: BoxFit.fitHeight,
                                    ),
                            ),
                          ),
                        ),
                        onTap: () {
                          FocusScope.of(context).requestFocus(_passwordFocus);
                          setState(() {});
                        },
                        onFieldSubmitted: (value) {
                          FocusScope.of(
                            context,
                          ).requestFocus(_confirmPasswordFocus);
                          setState(() {});
                        },
                      ),

                      CustomTextFormField(
                        height: 8,
                        hintText: "Confirm Password",
                        labelText: "Confirm Password",
                        focusNode: _confirmPasswordFocus,
                        controller: _confirmPassword,
                        validator: (value) => InputValidator.confirmPassword(
                          _password.text,
                          value,
                        ),

                        obsecureText: _obsecureConfirmPassword,
                        suffix: GestureDetector(
                          onTap: () {
                            _obsecureConfirmPassword =
                                !_obsecureConfirmPassword;
                            setState(() {});
                          },
                          child: SizedBox(
                            height: 20,
                            width: null,
                            child: AnimatedSwitcher(
                              duration: Duration(milliseconds: 200),
                              child: _obsecureConfirmPassword
                                  ? SvgPicture.asset(
                                      key: ValueKey(_obsecureConfirmPassword),
                                      "assets/icons/visibility-off.svg",
                                      fit: BoxFit.fitHeight,
                                    )
                                  : SvgPicture.asset(
                                      key: ValueKey(_obsecureConfirmPassword),
                                      "assets/icons/visibility-on.svg",
                                      fit: BoxFit.fitHeight,
                                    ),
                            ),
                          ),
                        ),
                        onTap: () {
                          FocusScope.of(
                            context,
                          ).requestFocus(_confirmPasswordFocus);
                          setState(() {});
                        },
                      ),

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
                              log("${state.failure}");
                              showSnackbar(context, state.failure.message);
                            case AuthAuthenticated():
                              context.goNamed(RouteNames.home);
                            default:
                              return;
                          }
                        },
                        builder: (context, state) {
                          return CustomElevatedButton(
                            onPressed: _signupHandler,
                            buttonText: "Register",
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
                    text: "Already a member? ",
                    children: [
                      TextSpan(
                        text: "Login",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w900,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            context.pop();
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

  void _signupHandler() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthSignupEvent(
          email: _email.text.trim(),
          confirmPassword: _confirmPassword.text.trim(),
          firstName: _firstName.text.trim(),
          lastName: _lastName.text.trim(),
          password: _password.text.trim(),
        ),
      );
    }
  }
}
