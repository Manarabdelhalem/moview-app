import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:movie_app/core/global/theme/theme_data/theme_data_light.dart';
import 'package:movie_app/core/services/service_locator.dart';
import 'package:movie_app/core/utils/app_string.dart';

import 'package:movie_app/movies/presentation/screens/movies_screen.dart';
import 'package:movie_app/navigation/presentation/screeen/main_screen.dart';
import 'package:movie_app/navigation/presentation/widget/main_view.dart';
import 'package:movie_app/tv/presentation/screens/tv_screen.dart';

void main()async {
   WidgetsFlutterBinding.ensureInitialized();

  ServiceLocator().init();
  await dotenv.load(fileName: ".env");
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(),
    ),
  );
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppString.appName,
      theme: getThemeDataLight(),
   
  home: MainScreen(),

    );
  }
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Hello, World!',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

