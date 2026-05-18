import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:inter_test/core/routes/app_go_routes.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_state.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Login Successfully")),
              );

              context.go(AppRoutes.dashboardScreen);
            }

            if (state is AuthError) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          },

          builder: (context, state) {
            if (state is AuthLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is AuthLoaded) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Sign Up",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: emailController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Email",
                        prefixIcon: Image.asset("assets/Email.png"),
                        filled: true,
                        fillColor: Colors.grey,

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Special Charcters",
                        prefixIcon: Image.asset("assets/Password.png"),
                        filled: true,
                        fillColor: Colors.grey,

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: passwordController,
                      obscureText: true,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Repeat Password",
                        prefixIcon: Image.asset("assets/Password.png"),
                        filled: true,
                        fillColor: Colors.grey,

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "Phone Number",
                        prefixIcon: Image.asset("assets/Mobile.png"),
                        filled: true,
                        fillColor: Colors.grey,

                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff1CA7C8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          context.read<AuthBloc>().add(
                            AuthOTP(
                              phoneNum: passwordController.text.trim(),
                              otp: "",
                            ),
                          );

                          context.go(
                            AppRoutes.otpScreen,
                            extra: phoneController.text.trim(),
                          );
                        },
                        child: const Text(
                          "GET OTP",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
