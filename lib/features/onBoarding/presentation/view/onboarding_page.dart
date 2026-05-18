import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inter_test/core/routes/app_go_routes.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      title: "ONLINE PAYMENT",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent quis venenatis metus.",
      image: "assets/images/payment.png",
    ),
    OnboardingModel(
      title: "ONLINE SHOPPING",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent quis venenatis metus.",
      image: "assets/images/shopping.png",
    ),
    OnboardingModel(
      title: "HOME DELIVERY SERVICE",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Praesent quis venenatis metus.",
      image: "assets/images/delivery.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1E1E1E),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (_, index) {
                  final page = pages[index];

                  return Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        Align(
                          alignment: Alignment.topCenter,
                          child: Text(
                            "Onboarding-${index + 1}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 24,
                            ),
                          ),
                        ),

                        const SizedBox(height: 25),

                        Expanded(
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xff24B6CF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Column(
                              children: [
                                const SizedBox(height: 60),

                                Image.asset(page.image, height: 250),

                                const Spacer(),

                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                    vertical: 30,
                                  ),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(30),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        page.title,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),

                                      const SizedBox(height: 14),

                                      Text(
                                        page.description,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 12,
                                        ),
                                      ),

                                      const SizedBox(height: 30),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          TextButton(
                                            onPressed: () {
                                              if (currentIndex <
                                                  pages.length - 1) {
                                                _controller.nextPage(
                                                  duration: const Duration(
                                                    milliseconds: 400,
                                                  ),
                                                  curve: Curves.easeInOut,
                                                );
                                              } else {
                                                context.go(AppRoutes.loginScreen);
                                              }
                                            },
                                            child: const Text(
                                              "Skip",
                                              style: TextStyle(
                                                color: Colors.orange,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),

                                          CircleAvatar(
                                            radius: 20,
                                            backgroundColor:
                                                Colors.orange.shade300,
                                            child: IconButton(
                                              onPressed: () {
                                                if (currentIndex <
                                                    pages.length - 1) {
                                                  _controller.nextPage(
                                                    duration: const Duration(
                                                      milliseconds: 400,
                                                    ),
                                                    curve: Curves.ease,
                                                  );
                                                }
                                              },
                                              icon: const Icon(
                                                Icons.arrow_forward,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: currentIndex == index ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index ? Colors.orange : Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class OnboardingModel {
  final String title;
  final String description;
  final String image;

  OnboardingModel({
    required this.title,
    required this.description,
    required this.image,
  });
}
