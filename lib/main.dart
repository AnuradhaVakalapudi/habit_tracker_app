import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/auth_provider.dart';
import 'package:habit_tracker_app/providers/habbit_provider.dart';
import 'package:habit_tracker_app/screens/habit_history_screen.dart';
import 'package:habit_tracker_app/screens/add_habit_screen.dart';
import 'package:habit_tracker_app/screens/habbit_screen.dart';
import 'package:habit_tracker_app/screens/login_screen.dart';
import 'package:habit_tracker_app/screens/splash_screen.dart';
import 'package:habit_tracker_app/storage/habit_storage.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AuthProvider.initt();
  await HabitStorage.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(create: (_) => AuthProvider()),
        ChangeNotifierProvider<HabbitProvider>(create: (_) => HabbitProvider()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          primarySwatch: Colors.blue,
          brightness: Brightness.light,
          scaffoldBackgroundColor: Colors.grey[100],
          textTheme: TextTheme(
            bodyMedium: TextStyle(fontSize: 16, color: Colors.black),
          ),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            elevation: 4,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/splash',

        routes: {
          '/splash': (context) => SplashScreen(),
          '/': (context) => LoginScreen(),
          '/habbit': (context) => HabbitScreen(),
          '/add_habit': (context) => AddHabitScreen(),
          '/history': (context) => HabitHistoryScreen(),
        },
      ),
    ),
  );
}
