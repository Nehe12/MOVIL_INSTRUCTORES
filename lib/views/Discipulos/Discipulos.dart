import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MaterialApp(
    title: 'Discipulos',
    theme: ThemeData(primarySwatch: Colors.blue),
    home: Discipulos(),
  ));
}

class Discipulos extends StatefulWidget {
  const Discipulos({Key? key}) : super(key: key);

  @override
  _DiscipulosState createState() => _DiscipulosState();
}

class _DiscipulosState extends State<Discipulos> {
  TextEditingController d_phone = TextEditingController();
  TextEditingController d_nombre = TextEditingController();
  TextEditingController d_apellidoPaterno = TextEditingController();
  TextEditingController d_apellidoMaterno = TextEditingController();
  TextEditingController d_direccion = TextEditingController();
  TextEditingController d_email = TextEditingController();
  TextEditingController d_sexo = TextEditingController();
  TextEditingController d_fechaNacimiento = TextEditingController();
  List<dynamic> discipulos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  String apiUrl =
      'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/discipulos';
  Future<void> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('token');
    if (accessToken != null) {
      try {
        final response = await http.get(
          Uri.parse(apiUrl),
          headers: {'Authorization': 'Bearer $accessToken'},
        );
        print(response);
        if (response.statusCode == 200) {
          print(response);
          final Map<String, dynamic> data =
              jsonDecode(response.body.toString());
          setState(() {
            discipulos = data['discipulos'];
            isLoading = false;
          });
        } else {
          throw Exception('Failed to load data');
        }
      } catch (e) {
        print('Error fetching data: $e');
      }
    } else {
      print("Error de autenticación");
    }
  }

  void delete(String id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('token');
    try {
      final response = await http.delete(
        Uri.parse(
            'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/discipulos/' +
                id),
        headers: {'Authorization': 'Bearer $accessToken'},
        // body: {id:'id','userId': userid, 'body': body,"title":title}
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        print("Post Deleteado");

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Discipulos()),
        );
        // print(data['token']);
        // print('Login successfully');
      } else {
        print('failed');
      }
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Discipulos'),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: DataTable(
                columns: const <DataColumn>[
                  // DataColumn(label: Text('ID')),
                  DataColumn(label: Text('Nombre')),
                  // DataColumn(label: Text('Apellido Paterno')),
                  // DataColumn(label: Text('Apellido Materno')),
                  // DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Celular')),
                  DataColumn(label: Text('Acciones')),
                ],
                rows: discipulos.map((discipulo) {
                  return DataRow(cells: [
                    // DataCell(Text(discipulo['id_discipulo'].toString())),
                    DataCell(Text(discipulo['d_nombre'].toString())),
                    // DataCell(Container(width: 10,child: Text(discipulo['d_apellidoPaterno'].toString()))),
                    // DataCell(Text(discipulo['d_apellidoMaterno'].toString())),
                    // DataCell(Text(discipulo['d_email'].toString())),
                    DataCell(Text(discipulo['d_phone'].toString())),
                    DataCell(Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.delete),
                          tooltip: 'Show Snackbar',
                          onPressed: () {
                            delete(discipulo['id_discipulo'].toString());
                            // ScaffoldMessenger.of(context).showSnackBar(
                            //     const SnackBar(
                            //         content: Text('This is a snackbar')));
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit),
                          tooltip: 'Show Snackbar',
                          onPressed: () {
                            // delete(data['id'].toString());
                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('This is a snackbar')));
                          },
                        ),
                      ],
                    ))
                  ]);
                }).toList(),
              ),
            ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text('Total Instructors'),
                    content: Text('Total: '),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('Close'),
                      ),
                    ],
                  );
                },
              );
            },
            tooltip: 'Total Instructors',
            child: Icon(Icons.info),
          ),
          SizedBox(
            width: 16,
          ),
          FloatingActionButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute<void>(
                builder: (BuildContext context) {
                  return Scaffold(
                      appBar: AppBar(
                        title: const Text('Next page'),
                      ),
                      body: Column(
                        children: [
                          TextField(
                            // controller: confirmPasswordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              suffixIcon: Icon(
                                Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              labelText: 'Confirm Password',
                              labelStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color.fromARGB(179, 2, 2, 91),
                              ),
                            ),
                          ),
                          Padding(
                              padding:
                                  EdgeInsets.only(left: 8, top: 15, right: 8),
                              child: TextField(
                                  // controller: _userid,
                                  decoration: InputDecoration(
                                      labelText: "User ID",
                                      hintText: "userid",
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8))))),
                          Padding(
                              padding:
                                  EdgeInsets.only(left: 8, top: 15, right: 8),
                              child: TextField(
                                  // controller: _body,
                                  decoration: InputDecoration(
                                      labelText: "Body",
                                      hintText: "body",
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8))))),
                          Padding(
                              padding:
                                  EdgeInsets.only(left: 8, top: 15, right: 8),
                              child: TextField(
                                  // controller: _title,
                                  decoration: InputDecoration(
                                      labelText: "Title",
                                      hintText: "Title",
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(8))))),
                          SizedBox(height: 30),
                          ElevatedButton(
                            onPressed: () {
                              // newpost(
                              //   _userid.text.toString(),
                              //   _body.text.toString(),
                              //   _title.text.toString(),
                              // );
                            },
                            child: Text('Enviar'),
                          ),
                        ],
                      )

                      // const Center(
                      //   child: Text(
                      //     'This is the next page',
                      //     style: TextStyle(fontSize: 24),
                      //   ),
                      // ),
                      );
                },
              ));
            },
            tooltip: 'Create',
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
