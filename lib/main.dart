import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:inter_test/core/Injection.dart/dependency_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  getIt.reset();

  await init();

  runApp(MyApp(router: getIt<GoRouter>()));
}

class MyApp extends StatelessWidget {
  final GoRouter router;

  const MyApp({super.key, required this.router});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
