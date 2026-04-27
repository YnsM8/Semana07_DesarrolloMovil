import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/home/main_screen.dart';

// Variable global para manejar el estado del tema en tiempo real
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const AromaAndinoApp());
}

class AromaAndinoApp extends StatelessWidget {
  const AromaAndinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder redibuja la app entera cuando themeNotifier cambia
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Aroma Andino',
          debugShowCheckedModeBanner: false,

          // Configuración del Tema Claro
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFD84315),
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),

          // Configuración del Tema Oscuro
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFFD84315),
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),

          // Aplica el modo actual (Claro u Oscuro)
          themeMode: currentMode,
          home: const MainScreen(),
        );
      },
    );
  }
}
