import 'package:flutter_core/flutter.dart';

import 'config/di_config.dart';
import 'domain/repositories/note_repository.dart';
import 'routers/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final NoteRepository repository = DIConfig.isLocal
      ? await LocalDI.provideRepository()
      : RemoteDI.provideRepository();

  runApp(
    MultiProvider(
      providers: [
        Provider<NoteRepository>.value(value: repository),
        ...SharedDI.providers(),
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
