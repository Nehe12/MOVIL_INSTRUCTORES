import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' ;
// import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// void main() {
//   runApp(MaterialApp(
//     title: 'DataTable Example',
//     theme: ThemeData(primarySwatch: Colors.blue),
//     home: DataTableExampleApp(),
//   ));
// }

class DataTableExampleApp extends StatefulWidget {
  const DataTableExampleApp({Key? key}) : super(key: key);

  @override
  _DataTableExampleAppState createState() => _DataTableExampleAppState();
}

class _DataTableExampleAppState extends State<DataTableExampleApp> {
  List<dynamic> activeInstructors = [];
  List<dynamic> inactiveInstructors = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchData();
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DataTable Example'),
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
