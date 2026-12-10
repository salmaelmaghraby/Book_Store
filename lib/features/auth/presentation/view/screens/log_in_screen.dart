
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../manager/cubit/auth_cubit.dart';
import '../widgets/custom_auth_text_field.dart';
import '../widgets/custom_primary_button.dart';
import '../widgets/screen_color_codes.dart';



class LogInScreen extends StatefulWidget {
  const LogInScreen({super.key});

  @override
  State<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends State<LogInScreen> {

  // Form and Controllers
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Password Visibility
  bool _isPasswordObscured = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Email Validation
  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your email';
    }

    if (!value.trim().contains('@') ||
        !value.trim().contains('.')) {
      return 'Please enter a valid email';
    }

    return null;
  }

  // Password Validation
  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }

    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }

    return null;
  }

  // Sign In Button
  void _signIn() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthCubit>().logInFromCubit(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  // Sign Up Navigation
  void _navigateToSignUp() {
    Navigator.pushNamed(context, '/signup');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScreenColorCodes.beige,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              // App Logo
              Image.asset(
                'assets/images.jpg',
                height: 190,
              ),

              // App Name
              Text(
                'Book Haven',
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 36,
                  color: ScreenColorCodes.forestGreen,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Discover. Read. Enjoy.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 45),

              // Login Form
              Form(
                key: _formKey,

                child: Column(
                  children: [

                    // Email Field
                    CustomAuthTextField(
                      hintText: 'Email Address',
                      prefixIcon: Icons.email_outlined,
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                    ),

                    const SizedBox(height: 20),

                    // Password Field
                    CustomAuthTextField(
                      hintText: 'Password',
                      prefixIcon: Icons.lock_outline,
                      controller: _passwordController,
                      obscureText: _isPasswordObscured,
                      validator: _validatePassword,

                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordObscured
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                        ),

                        onPressed: () {
                          setState(() {
                            _isPasswordObscured =
                            !_isPasswordObscured;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Sign In Button
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess &&
                      state.action == AuthAction.login) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/home',
                          (route) => false,
                    );
                  }

                  if (state is AuthFailure &&
                      state.action == AuthAction.login) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(state.errMassage),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return CustomPrimaryButton(
                    text: state is AuthLoading  &&
                        state.action == AuthAction.login ? 'Signing In...' : 'Sign In',
                    onPressed: state is AuthLoading  &&
                        state.action == AuthAction.login ? null : _signIn,
                  );
                },
              ),

              const SizedBox(height: 25),

              // Sign Up Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    "Don't have an account? ",
                    style: GoogleFonts.poppins(
                      fontSize: 13,
                      color: ScreenColorCodes.forestGreen,
                    ),
                  ),

                  TextButton(
                    onPressed: _navigateToSignUp,

                    child: Text(
                      'Sign Up',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: ScreenColorCodes.forestGreen,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
