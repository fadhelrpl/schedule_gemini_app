import 'package:flutter/material.dart';
import 'package:flutter_gemini/flutter_gemini.dart';
import 'package:get/get.dart';

import 'splash/splash_view.dart';
import 'auth/login_view.dart';
import 'auth/register_view.dart';
import 'home/home_view.dart';
import 'agenda/add_agenda_view.dart';
import 'agenda/agenda_controller.dart';
import 'summary/summary_view.dart';
import 'summary/summary_controller.dart';
import 'profile/profile_view.dart';
import 'profile/profile_controller.dart';
import 'mediator/mediator.dart';
import 'theme/app_theme.dart';

import 'package:lite_storage/lite_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LiteStorage.init();

  Mediator();

  Gemini.init(apiKey: 'AIzaSyCTNjJ9Tl-JU4YPWXXBSq5M0A6jHbysfjc');

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final String? savedTheme = LiteStorage.read('theme_mode');
    final ThemeMode initialThemeMode = savedTheme == 'dark'
        ? ThemeMode.dark
        : (savedTheme == 'light' ? ThemeMode.light : ThemeMode.system);

    return GetMaterialApp(
      title: 'Schedule App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: initialThemeMode,
      initialRoute: '/splash',
      getPages: [
        GetPage(name: '/splash', page: () => const SplashView()),
        GetPage(name: '/login', page: () => LoginView()),
        GetPage(name: '/register', page: () => const RegisterView()),
        GetPage(
          name: '/home',
          page: () => const HomeView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => AgendaController());
          }),
        ),
        GetPage(
          name: '/add-agenda',
          page: () => const AddAgendaView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => AgendaController());
          }),
        ),
        GetPage(
          name: '/summary',
          page: () => const SummaryView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => SummaryController());
          }),
        ),
        GetPage(
          name: '/profile',
          page: () => const ProfileView(),
          binding: BindingsBuilder(() {
            Get.lazyPut(() => ProfileController());
          }),
        ),
      ],
    );
  }
}
