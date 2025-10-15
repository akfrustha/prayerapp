// import 'package:flutter/material.dart';
// //import 'package:prayerapp/screen/settingscreen.dart';
// import 'package:prayerapp/theme.dart';

// void main(){
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       theme: AppTheme.defaultTheme,
//       //home: SettingsScreen() );
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/auth_service.dart';
//import 'package:prayerapp/services/auth_service.dart';
//import 'package:prayerapp/screen/dashboard_page.dart';
import 'package:prayerapp/screen/login.dart';
 import 'package:prayerapp/theme.dart';
 import 'package:prayerapp/screen/settingscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthService(),
      child: MaterialApp(
        title: 'Flutter Auth Demo',
        debugShowCheckedModeBanner: false,
        // theme: ThemeData(
        //   primarySwatch: Colors.blue,
        //   useMaterial3: true,
        // ),
        home: const AuthWrapper(),
        theme: AppTheme.defaultTheme,
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthService>(
      builder: (context, authService, _) {
        if (authService.isAuthenticated) {
          //return const DashboardPage();
          return  SettingsScreen();
        } else {
          return const LoginPage();
        }
      },
    );
  }
}