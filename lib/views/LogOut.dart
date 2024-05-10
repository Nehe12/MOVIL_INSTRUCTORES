// import 'package:fianl_proyect/main.dart';
import 'package:fianl_proyect/views/WelcomeScreen.dart';
import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

class logout {
  Future<void> clearSharedPrefs(BuildContext context) async {
    print('cerrando');
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print(prefs.containsKey('login'));
    await prefs.remove('login');
    await prefs.remove('role');
    await prefs.remove('token');
    // await prefs.setBool("login", false);
    if (!prefs.containsKey("login")) {
      print(prefs.containsKey('login'));
      //await prefs.setBool("login", false);
      print(prefs.containsKey('login'));
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => WelcomeScreen()),
      );
    }
  }
}
