import 'package:flutter_core/flutter.dart';

import 'providers/counter_provider.dart';
import 'routers/app_router.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        StateNotifierProvider(create: (context) => CounterProvider()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(routerConfig: AppRouter.router);
  }
}
