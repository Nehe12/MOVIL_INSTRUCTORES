import 'package:fianl_proyect/views/Discipulos/Discipulos.dart';
import 'package:flutter/material.dart';
import 'package:fianl_proyect/views/Login.dart';
import 'package:fianl_proyect/views/RegisterScreen.dart';
// import 'loginScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fianl_proyect/views/HomeScreen.dart';

// import 'dart:js_interop';
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({Key? key}) : super(key: key);
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Future<void> verificasession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? role = prefs.getString('role');
    print("discipulos");
    print(prefs.containsKey('login'));
    if (!prefs.containsKey("login")) {
      print(prefs.containsKey('login'));
      print("discipulos");
    Navigator.of(context).push(MaterialPageRoute(
            builder: (context) {
              return loginScreen();
            },
          ));
    }else {
      Navigator.of(context).push(MaterialPageRoute(
            builder: (context) {
              return HomeScreen();
            },
          ));
      // switch (role) {
      //     case '1':
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(builder: (context) => HomeScreen()),
      //       );
      //       break;
      //     case '2':
      //       break;
      //     case '3':
      //       break;
      //     case '4':
      //       Navigator.push(
      //         context,
      //         MaterialPageRoute(builder: (context) => HomeScreen()),
      //       );
      //       break;
      //     default:
      //   }
    

    }
    
  }

  void initState() {
    super.initState();
    verificasession();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color.fromARGB(179, 2, 2, 91),
          Color(0xff281537),
        ])),
        child: Column(children: [
          const Padding(
            padding: EdgeInsets.only(top: 75.0),
            child: Image(
                image:
                    AssetImage('assets/images/IWG-Spanish-blue.f78b8483.png')),
          ),
          const SizedBox(
            height: 60,
          ),
          const Text(
            'Welcome Back',
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
          const SizedBox(
            height: 30,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const loginScreen()));
            },
            child: Container(
              height: 53,
              width: 320,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white),
              ),
              child: const Center(
                child: Text(
                  'SIGN IN',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const RegScreen()));
            },
            child: Container(
              height: 53,
              width: 320,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white),
              ),
              child: const Center(
                child: Text(
                  'SIGN UP',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ),
            ),
          ),
          /*const Spacer(),
           const Text('Login with Social Media',style: TextStyle(
               fontSize: 17,
               color: Colors.white
           ),),//
          const SizedBox(height: 12,),
           const Image(image: AssetImage('assets/social.png'))*/
        ]),
      ),
    );
  }
}
