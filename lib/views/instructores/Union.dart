import 'dart:async';
import 'dart:convert';
import 'package:fianl_proyect/views/LogOut.dart';
import 'package:fianl_proyect/views/Login.dart';
import 'package:fianl_proyect/views/WelcomeScreen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' ;
// import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// void main() {
//   runApp(MaterialApp(
//     title: 'DataTable Example',
//     theme: ThemeData(primarySwatch: Colors.blue),
//     home: DataTableUnion(),
//   ));
// }

class DataTableUnion extends StatefulWidget {
  const DataTableUnion({Key? key}) : super(key: key);

  @override
  _DataTableUnionState createState() => _DataTableUnionState();
}

class _DataTableUnionState extends State<DataTableUnion> {
  List<dynamic> activeInstructors = [];
  List<dynamic> inactiveInstructors = [];
  bool isLoading = true;

  
  Future<void> verificasession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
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
    }
  }
  String apiUrl ='https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/instructores';
  Future<void> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    
    
    String? accessToken = prefs.getString('token');
    if (accessToken != null) {
      try {
        final response = await get(Uri.parse( apiUrl),
          headers: {'Authorization': 'Bearer $accessToken'},
        );
        print("Esta es la respuesta: "+response.body);
        // if (response.statusCode == 200) {
          print(response.body);
          final Map<String, dynamic> data = jsonDecode(response.body);
          setState(() {
            activeInstructors = data['instructoresActivos'].values.toList();
            inactiveInstructors = data['instructoresInactivos'].values.toList();
            isLoading = false;
          });
        // } else 
        {
          throw Exception('Failed to load data:${response.statusCode}');
        }
      } catch (e ) {
        e is Response;
        print('Error fetching data: ${Response}');
        // print('Error fetching data: ${Response.response.body}');
      }
    }else{
      print("Error de autenticacjon");
    }
  }

  int getTotalInstructors() {
    return activeInstructors.length + inactiveInstructors.length;
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
      preferredSize: Size.fromHeight(kToolbarHeight + 30.0),
          child: AppBar(
            bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.0), // Altura del espacio adicional
          child: AppBar(
            // title: Text('DataTable Example'),
        actions: <Widget>[
              PopupMenuButton<String>(
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: '1',
                    child: Container(
                      // width: 200,
                      height: 50,
                      child: Center(child: Text('No lo toques')),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: '2',
                    child: Container(
                      // width: 200,
                      height: 50,
                      child: Center(child: Text('Ver Gráficas')),
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: '3',
                    child: Container(
                      // width: 200,
                      height: 50,
                      child: Center(child: Text('Log Out')),
                    ),
                  ),
                ],
                onSelected: (String value) {
                  switch (value) {
                    case '1':
                    ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Eres un negro")),
                      );
                      break;
                    case '2':
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) => ChartPie()),
                      // );
                      break;
                    case '3':
                      logout out = new logout();
                      out.clearSharedPrefs(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Sesión terminada")),
                      );
                      break;
                    default:
                  }
                },
              ),
            ],
          )
        
      ),
      ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Text('Navigation Drawer'),
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
            ),
            ListTile(
              title: Text('Active Instructors'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Inactive Instructors'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: DataTable(
                columns: const <DataColumn>[
                  DataColumn(label: Text('ID')),
                  DataColumn(label: Text('Nombre')),
                  DataColumn(label: Text('Apellido Paterno')),
                  DataColumn(label: Text('Apellido Materno')),
                  DataColumn(label: Text('Email')),
                  DataColumn(label: Text('Celular')),
                ],
                rows: activeInstructors.map((instructor) {
                  return DataRow(cells: [
                    DataCell(Text(instructor['id_usuario'].toString())),
                    DataCell(Text(instructor['nombre'].toString())),
                    DataCell(Text(instructor['a_paterno'].toString())),
                    DataCell(Text(instructor['a_materno'].toString())),
                    DataCell(Text(instructor['email'].toString())),
                    DataCell(Text(instructor['celular'].toString())),
                  ]);
                }).toList(),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text('Total Instructors'),
                content: Text('Total: ${getTotalInstructors()}'),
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
    );
  }
}
