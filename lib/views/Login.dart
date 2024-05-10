import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fianl_proyect/views/HomeScreen.dart';
import 'package:fianl_proyect/views/Discipulos/Discipulos.dart';

class loginScreen extends StatefulWidget {
  const loginScreen({Key? key}) : super(key: key);

  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  TextEditingController password = TextEditingController();
  TextEditingController usuario = TextEditingController();

  void login(String usuario, password) async {
    try {
      Response response = await post(
          Uri.parse(
              'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/login'),
          body: {'password': password, 'usuario': usuario});

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        String accessToken = data['token'];
        String role = data['role'];

        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', accessToken);
        await prefs.setString('role', role);

        print(data['token']);
        print(data['role']);
        print("Usuario logueado!");

        prefs.setBool('login', true);
        // prefs.setString('usuario', usuario);

        var preff = prefs.getBool('login');
        print(preff);

        switch (role) {
          case '1':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
            break;
          case '2':
            break;
          case '3':
            break;
          case '4':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
            break;
          default:
        }
      } else {
        print('failed');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> verificasession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? role = prefs.getString('role');
    print("ROLE: $role");
    print("login");
    print(prefs.containsKey('login'));
    if (prefs.containsKey("login")) {
      print(prefs.containsKey('login'));
      print("login");
       Navigator.of(context).push(MaterialPageRoute(
             builder: (context) {
               return HomeScreen();
             },
           ));
      // switch (role) {
      //   case '1':
      //     Navigator.of(context).push(MaterialPageRoute(
      //       builder: (context) {
      //         return Discipulos();
      //       },
      //     ));
      //     break;
      //   case '2':
      //     break;
      //   case '3':
      //     break;
      //   case '4':
      //     Navigator.of(context).push(MaterialPageRoute(
      //       builder: (context) {
      //         return HomeScreen();
      //       },
      //     ));
      //     break;
      //   default:
      // }
    }
   
  }

  void initState() {
    super.initState();
    verificasession();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Container(
          height: double.infinity,
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
              Color.fromARGB(179, 2, 2, 91),
              Color(0xff281537),
            ]),
          ),
          child: const Padding(
            padding: EdgeInsets.only(top: 60.0, left: 22),
            child: Text(
              'Hello\nSign in!',
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 200.0),
          child: Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(40), topRight: Radius.circular(40)),
              color: Colors.white,
            ),
            height: double.infinity,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.only(left: 18.0, right: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   TextField(
                    controller: usuario,
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.check,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Usuario',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                   TextField( 
                    controller: password,
                    obscureText: true,
                    decoration: InputDecoration(
                        suffixIcon: Icon(
                          Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        label: Text(
                          'Password',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(179, 2, 2, 91),
                          ),
                        )),
                  ),
                  /*const SizedBox(height: 20,),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text('Forgot Password?',style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Color(0xff281537),
                    ),),
                  ),*/
                  const SizedBox(
                    height: 70,
                  ),
                  
                  Container(
                      height: 55,
                      width: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: const LinearGradient(colors: [
                          Color.fromARGB(226, 0, 0, 77),
                          Color(0xff281537),
                        ]),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                           login(usuario.text.toString(), password.text.toString());
                        },
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                            Colors.transparent,
                          ),
                          overlayColor: MaterialStateProperty.all<Color>(
                            Colors.transparent,
                          ),
                          foregroundColor: MaterialStateProperty.all<Color>(
                            Colors.white,
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'SIGN IN',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Color.fromARGB(255, 255, 255, 255)),
                          ),
                        ),
                      )),
                  /* const SizedBox(height: 150,),
                  const Align(
                    alignment: Alignment.bottomRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("Don't have account?",style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.grey
                        ),),
                        Text("Sign up",style: TextStyle(///done login page
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black
                        ),),
                      ],
                    ),
                  )*/
                ],
              ),
            ),
          ),
        ),
      ],
    ));
  }
}
