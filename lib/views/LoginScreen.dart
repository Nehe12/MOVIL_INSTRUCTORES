import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fianl_proyect/views/HomeScreen.dart';
import 'package:fianl_proyect/views/Discipulos/Discipulos.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});
  //const LoginView({super.key, required this.title});

  //final String title;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  // TextEditingController _controller = TextEditingController();
  //TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController usuario = TextEditingController();
  // String _textoEnviado = '';
  // int _counter = 0;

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
        await prefs.setString('role', data['role']);

        print(data['token']);
        print(data['role']);
        print("Usuario logueado!");

        prefs.setBool('login', true);
        prefs.setString('usuario', usuario);

        var preff = prefs.getBool('login');
        print(preff);

        switch (role) {
          case '1':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Discipulos()),
            );
            break;
          case '2':
            break;
          case '3':
            break;
          case '4':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => DataTableExampleApp()),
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
    String? role = prefs.getString('token');
    if (prefs.containsKey("login")) {
      switch (role) {
        case '1':
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) {
              return Discipulos();
            },
          ));
          break;
        case '2':
          break;
        case '3':
          break;
        case '4':
          Navigator.of(context).push(MaterialPageRoute(
            builder: (context) {
              return DataTableExampleApp();
            },
          ));
          break;
        default:
      }
    }
  }

  void initState() {
    super.initState();
    verificasession();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //title: Text(widget.title),
      ),
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        /*Padding(
            padding: EdgeInsets.only(left: 8, top: 15, right: 8),
            child: TextField(
                controller: email,
                decoration: InputDecoration(
                    labelText: "Email",
                    hintText: "algo@alguien.com",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8))))),*/
        Padding(
            padding: EdgeInsets.only(left: 8, top: 15, right: 8),
            child: TextField(
                controller: password,
                decoration: InputDecoration(
                    labelText: "Pasword",
                    hintText: "Password",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8))))),
        Padding(
            padding: EdgeInsets.only(left: 8, top: 15, right: 8),
            child: TextField(
                controller: usuario,
                decoration: InputDecoration(
                    labelText: "Usuario",
                    hintText: "Usuario",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8))))),
        SizedBox(height: 30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                login(usuario.text.toString(), password.text.toString());
              },
              child: Text('Login'),
            ),
          ],
        ),
      ]),
    );
  }
}
