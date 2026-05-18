import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:inter_test/core/routes/app_go_routes.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_event.dart';
import 'package:inter_test/features/auth/presentation/bloc/auth_state.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController otpController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Image.asset("assets/back_button.png"),
        ),
      ),

      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("LOgin Successfully")));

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
                      const SizedBox(height: 20),

                      Text(
                        "OTP Verification",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        "Enter the verification code we just sent on your email address.",
                        style: TextStyle(color: Colors.black, fontSize: 12),
                      ),

                      const SizedBox(height: 12),

                      TextField(
                        controller: otpController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          hintText: "OTP Number",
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
                              AuthOTP(phoneNum: "", otp: otpController.text.trim())
                            );
                          },
                          child: const Text(
                            "Verify",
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
      ),
    );
  }
}
