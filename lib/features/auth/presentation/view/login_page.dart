import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:inter_test/core/routes/app_go_routes.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController phoneController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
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
                    children: [
                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(Icons.close, size: 28),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Image.asset("assets/app_icon.png", height: 100),

                      const SizedBox(height: 25),

                      const Text(
                        "Welcome Back!",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Login to continue",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),

                      const SizedBox(height: 30),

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

                      const SizedBox(height: 25),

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
                              AuthPhoneLogin(
                                phoneNum: phoneController.text.trim(),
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

                      const SizedBox(height: 50),

                      const Text(
                        "Or Continue With",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),

                      const SizedBox(height: 25),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 25,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 10,
                                  color: Colors.grey.shade200,
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Image.asset("assets/Google.png", height: 30),
                                const SizedBox(height: 8),
                                const Text("Google"),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 50),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account?",
                            style: TextStyle(color: Colors.grey),
                          ),

                          GestureDetector(
                            onTap: () {
                              context.push(AppRoutes.singupScreen);
                            },
                            child: const Text(
                              " SIGN UP",
                              style: TextStyle(
                                color: Color(0xff1CA7C8),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }

              return SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
