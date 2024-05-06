import 'dart:async';
import 'dart:convert';
import 'dart:io';
// import 'dart:js_interop';
import 'package:fianl_proyect/views/Discipulos/Graficas.dart';
import 'package:fianl_proyect/views/LogOut.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fianl_proyect/views/Login.dart';

//  void main() {
//    runApp(MaterialApp(
//      title: 'Discipulos',
//      theme: ThemeData(primarySwatch: Colors.blue),
//      home: Discipulos(),
//    ));
//  }

class Discipulos extends StatefulWidget {
  const Discipulos({Key? key}) : super(key: key);

  @override
  _DiscipulosState createState() => _DiscipulosState();
}

class _DiscipulosState extends State<Discipulos> {
  
  TextEditingController emailController = TextEditingController();
  TextEditingController d_phone = TextEditingController();
  TextEditingController d_nombre = TextEditingController();
  TextEditingController d_apellidoPaterno = TextEditingController();
  TextEditingController d_apellidoMaterno = TextEditingController();
  TextEditingController d_direccion = TextEditingController();
  TextEditingController d_email = TextEditingController();
  TextEditingController d_sexo = TextEditingController();
  TextEditingController d_fechaNacimiento = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  List<dynamic> discipulos = [];
  bool isLoading = true;
  // List<dynamic> _filteredData = [];

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
        // d_fechaNacimiento.text = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
        d_fechaNacimiento.text =
            "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
      });
    }
  }

  Future<void> verificasession() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey("login")) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (context) {
          return loginScreen();
        },
      ));
    }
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
          var data = jsonDecode(response.body.toString());
          print(data['msg']);
          throw Exception('Failed to load data');
        }
      } catch (e) {
        print('Error fetching data: $e');
      }
    } else {
      print("Error de autenticación");
    }
  }

  void newpost(String d_phone, d_nombre, d_apellidoPaterno, d_apellidoMaterno,
      d_direccion, d_email, d_sexo, d_fechaNacimiento) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('token');
    try {
      final response = await http.post(
        Uri.parse(
            'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/discipulos'),
        body: {
          'd_phone': d_phone,
          'd_nombre': d_nombre,
          "d_apellidoPaterno": d_apellidoPaterno,
          'd_apellidoMaterno': d_apellidoMaterno,
          'd_direccion': d_direccion,
          'd_email': d_email,
          'd_sexo': d_sexo,
          "d_fechaNacimiento": d_fechaNacimiento,
        },
        headers: {'Authorization': 'Bearer $accessToken'},
      );

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());

        print("Post created");

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Discipulos()),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(data['msg'])));
      } else {
        var data = jsonDecode(response.body.toString());
        var msg = data['msg'];
        print(data['msg']);
        print('failed');
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Discipulos()),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('failed to create post!')));
      }
    } catch (e) {
      print(e.toString());
    }
  }

  void update(
      String
      id_discipulo,
      d_phone,
      d_nombre,
      d_apellidoPaterno,
      d_apellidoMaterno,
      d_direccion,
      d_email,
      d_sexo,
      d_fechaNacimiento
      ) async {
     print(id_discipulo );
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('token');
     try {
       final response = await http.put(
         Uri.parse(
             'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/discipulos/$id_discipulo'),
         body: {
           'd_phone': d_phone,
           'd_nombre': d_nombre,
           "d_apellidoPaterno": d_apellidoPaterno,
           'd_apellidoMaterno': d_apellidoMaterno,
           'd_direccion': d_direccion,
           'd_email': d_email,
           'd_sexo': d_sexo,
            "d_fechaNacimiento": d_fechaNacimiento,
         },
         headers: {
           'Authorization': 'Bearer $accessToken',
         },
       );

       if (response.statusCode == 200) {
         var data = jsonDecode(response.body.toString());

         print("Post Update");

         Navigator.push(
           context,
           MaterialPageRoute(builder: (context) => Discipulos()),
         );
         ScaffoldMessenger.of(context).showSnackBar(
             const SnackBar(content: Text('Post update sucessfull')));
       } else {
         var data = jsonDecode(response.body.toString());
         print(data['msg']);
         print('failed');
         ScaffoldMessenger.of(context)
             .showSnackBar(const SnackBar(content: Text('failed update')));
       }
     } catch (e) {
      
       print("Error: " + e.toString());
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
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Post delete')));
        // print(data['token']);
        // print('Login successfully');
      } else {
        print('failed');
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Failed to Post delete')));
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> _performSearch() async {
    setState(() {
      isLoading = true;
    });

    //Simulates waiting for an API call
    await Future.delayed(const Duration(milliseconds: 1000));

    setState(() {
      discipulos = discipulos
          .where((element) => element['d_nombre']
              .toLowerCase()
              .contains(_searchController.text.toLowerCase()))
          .toList();
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
     verificasession();
    discipulos = discipulos;
    _searchController.addListener(_performSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Discipulos',
        home: Scaffold(
          appBar: AppBar(
            title: TextField(
              controller: _searchController,
              style: const TextStyle(color: Color.fromARGB(179, 2, 2, 91)),
              cursorColor: Color.fromARGB(255, 86, 1, 65),
              decoration: const InputDecoration(
                hintText: 'Search...',
                hintStyle: TextStyle(color: Color.fromARGB(136, 7, 26, 146)),
                // border: InputBorder.none,
              ),
            ),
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => ChartPie()),
                      );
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
          ),
          // drawer: Drawer(
          //   child: Padding(
          //     padding: const EdgeInsets.fromLTRB(16.0, 100.0, 16.0, 100.0), // Espacio arriba y abajo
          //     child: Container(
          //       width: MediaQuery.of(context).size.width * 0.7,
          //       child: Column(
          //         crossAxisAlignment: CrossAxisAlignment.start,
          //         children: [
          //           Padding(
          //             padding: const EdgeInsets.all(16.0),
          //             child: Text(
          //               'Opciones',
          //               style: TextStyle(
          //                   fontSize: 20, fontWeight: FontWeight.bold),
          //             ),
          //           ),
          //           ListTile(
          //             title: Text('Cerrar Sesión'),
          //             onTap: () {
          //               logout out = new logout();
          //               out.clearSharedPrefs(context);
          //             },
          //           ),
          //           ListTile(
          //             title: Text('Ayuda'),
          //             onTap: () {
          //               // Acción al hacer clic en Ayuda
          //             },
          //           ),
          //           // Agrega más opciones según sea necesario
          //         ],
          //       ),
          //     ),
          //   ),
          // ),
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
                    rows: discipulos.map((discipulos) {
                      return DataRow(cells: [
                        // DataCell(Text(_filteredData['id_discipulo'].toString())),
                        DataCell(Text(discipulos['d_nombre'].toString())),
                        // DataCell(Container(width: 10,child: Text(discipulo['d_apellidoPaterno'].toString()))),
                        // DataCell(Text(discipulo['d_apellidoMaterno'].toString())),
                        // DataCell(Text(discipulo['d_email'].toString())),
                        DataCell(Text(discipulos['d_phone'].toString())),
                        DataCell(Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.delete),
                              tooltip: 'Show Snackbar',
                              onPressed: () {
                                delete(
                                    discipulos['id_discipulo'].toString());
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //     const SnackBar(
                                //         content: Text('This is a snackbar')));
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit),
                              // tooltip: 'Show Snackbar',
                              onPressed: () {
                                d_phone.text = discipulos['d_phone'].toString();
                                d_nombre.text = discipulos['d_nombre'].toString();
                                d_apellidoPaterno.text = discipulos['d_apellidoPaterno'].toString();
                                d_apellidoMaterno.text = discipulos['d_apellidoMaterno'].toString();
                                d_direccion.text = discipulos['d_direccion'].toString();
                                d_email.text = discipulos['d_email'].toString();
                                d_sexo.text = discipulos['d_sexo'].toString();
                                d_fechaNacimiento.text = discipulos['d_fechaNacimiento'].toString();                              
                                Navigator.push(context, MaterialPageRoute<void>(
                                  builder: (BuildContext context) {
                                    return Scaffold(
                                        appBar: AppBar(
                                          title: const Text('Update Disciple'),
                                        ),
                                        body: Stack(
                                          children: [
                                            SingleChildScrollView(
                                              child: Column(
                                                children: [
                                                  
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_phone,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_phone'].toString(),
                                                        labelText: 'Telefono',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                      ),
                                                      
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_nombre,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_nombre'].toString(),
                                                        labelText: 'Nombre',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                      ),
                                                      
                                                      
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_apellidoPaterno,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_apellidoPaterno'].toString(),
                                                        labelText: 'Apellido Paterno',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                      ),
                                                      
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),],
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_apellidoMaterno,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_apellidoMaterno'].toString(),
                                                        labelText: 'Apellido Materno',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_direccion,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_direccion'].toString(),
                                                        labelText: 'Dirección',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                      ),
                                                      
                                                      
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_email,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_email'].toString(),
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                      ),
                                                      
                                                      
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_sexo,
                                                      // obscureText: true,
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_sexo'].toString(),
                                                        labelText: 'Sexo',
                                                          labelStyle: TextStyle(
                                                            fontWeight: FontWeight.bold,
                                                            color:
                                                                Color.fromARGB(179, 2, 2, 91),
                                                          ),
                                                        
                                                      ),
                                                      
                                                      
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller: d_fechaNacimiento,
                                                      onTap: () =>
                                                          _selectDate(context),
                                                      decoration:
                                                          InputDecoration(
                                                        
                                                        hintText: discipulos['d_fechaNacimiento'].toString(),
                                                        labelText: 'Fecha de Nacimiento',
                                                        labelStyle: TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          color:
                                                              Color.fromARGB(179, 2, 2, 91),
                                                        ),
                                                        
                                                        suffixIcon: Icon(Icons
                                                            .calendar_today), 
                                                      ),
                                                      
                                                      
                                                    ),
                                                  ),
                                                  
                                                  
                                                  
                                                  /*Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8,
                                                        top: 15,
                                                        right: 8),
                                                    child: TextField(
                                                      controller:
                                                          d_fechaNacimiento,
                                                      // obscureText: true,
                                                      onTap: () =>
                                                          _selectDate(context),
                                                      decoration:
                                                          InputDecoration(
                                                        hintText: discipulos[
                                                                'd_fechaNacimiento']
                                                            .toString(),
                                                        labelText:
                                                            'Fecha de Nacimiento',
                                                        labelStyle: TextStyle(
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Color.fromARGB(
                                                              179, 2, 2, 91),
                                                        ),
                                                        suffixIcon: Icon(Icons
                                                            .calendar_today),
                                                      ),
                                                    ),
                                                  ),*/
                                                  /* Padding(
                                    padding: EdgeInsets.only(
                                        left: 8, top: 15, right: 8),
                                    child: TextField(
                                        // controller: _title,
                                        decoration: InputDecoration(
                                            labelText: "Title",
                                            hintText: "Title",
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8))))),*/
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Container(
                                                      height: 55,
                                                      width: 150,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(30),
                                                        gradient:
                                                            const LinearGradient(
                                                                colors: [
                                                              Color.fromARGB(
                                                                  179,
                                                                  2,
                                                                  2,
                                                                  91),
                                                              Color(0xff281537),
                                                            ]),
                                                      ),
                                                      child: ElevatedButton(
                                                        onPressed: () {
                                                          update(
                                                             discipulos['id_discipulo'].toString(),
                                                            //  discipulos['d_phone'].toString(),
                                                               d_phone.text,
                                                               d_nombre.text,
                                                              //  discipulos['d_nombre'].toString(),
                                                              // discipulos['d_apellidoPaterno'].toString(),
                                                               d_apellidoPaterno.text,
                                                               d_apellidoMaterno.text,
                                                              // discipulos['d_apellidoMaterno'].toString(),
                                                               d_direccion.text,
                                                              // discipulos['d_direccion'].toString(),
                                                               d_email.text,
                                                              // discipulos['d_email'].toString(),
                                                               d_sexo.text,
                                                              // discipulos['d_sexo'].toString(),
                                                               d_fechaNacimiento.text,
                                                              // discipulos['d_fechaNacimiento'].toString()
                                                             );

                                                          // login(usuario.text.toString(), password.text.toString());
                                                        },
                                                        style: ButtonStyle(
                                                          backgroundColor:MaterialStateProperty.all<Color>(Colors.transparent,),
                                                          overlayColor:MaterialStateProperty.all<Color>(Colors.transparent,),
                                                          foregroundColor:MaterialStateProperty.all<Color>(Colors.white,),
                                                        ),
                                                        child: const Center(
                                                          child: Text(
                                                            'UPDATE',
                                                            style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 20,
                                                                color: Color
                                                                    .fromARGB(
                                                                        255,
                                                                        255,
                                                                        255,
                                                                        255)),
                                                          ),
                                                        ),
                                                      )),
                                                ],
                                              ),
                                            )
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
                            title: const Text('New Disciple'),
                          ),
                          body: Stack(
                            children: [
                              SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_phone,
                                        // obscureText: true,
                                        decoration: InputDecoration(
                                          // suffixIcon: Icon(
                                          //   Icons.visibility_off,
                                          //   color: Colors.grey,
                                          // ),
                                          labelText: 'Telefono',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                        inputFormatters: [
                                          FilteringTextInputFormatter.allow(
                                              RegExp(r'[0-9]')),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_nombre,
                                        // obscureText: true,
                                        decoration: InputDecoration(
                                          labelText: 'Nombre',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_apellidoPaterno,
                                        decoration: InputDecoration(
                                          labelText: 'Apellido Paterno',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_apellidoMaterno,
                                        decoration: InputDecoration(
                                          labelText: 'Apellido Materno',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_direccion,
                                        decoration: InputDecoration(
                                          labelText: 'Dirección',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_email,
                                        decoration: InputDecoration(
                                          labelText: 'Email',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                        // keyboardType:
                                        //     TextInputType.emailAddress,
                                        // inputFormatters: [
                                        //   FilteringTextInputFormatter.allow(RegExp(
                                        //       r'^+@+\$'))
                                        // ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_sexo,
                                        decoration: InputDecoration(
                                          labelText: 'Sexo',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 8, top: 15, right: 8),
                                      child: TextField(
                                        controller: d_fechaNacimiento,
                                        onTap: () => _selectDate(context),
                                        decoration: InputDecoration(
                                          labelText: 'Fecha de Nacimiento',
                                          labelStyle: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                                Color.fromARGB(179, 2, 2, 91),
                                          ),
                                          suffixIcon:
                                              Icon(Icons.calendar_today),
                                        ),
                                      ),
                                    ),
                                    /* Padding(
                                    padding: EdgeInsets.only(
                                        left: 8, top: 15, right: 8),
                                    child: TextField(
                                        // controller: _title,
                                        decoration: InputDecoration(
                                            labelText: "Title",
                                            hintText: "Title",
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8))))),*/
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Container(
                                        height: 55,
                                        width: 150,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          gradient:
                                              const LinearGradient(colors: [
                                            Color.fromARGB(179, 2, 2, 91),
                                            Color(0xff281537),
                                          ]),
                                        ),
                                        child: ElevatedButton(
                                          onPressed: () {
                                            String phone = d_phone.text.trim();
                                            String nombre = d_nombre.text.trim();
                                            String apellidoPaterno = d_apellidoPaterno.text.trim();
                                            String apellidoMaterno = d_apellidoMaterno.text.trim();
                                            String direccion = d_direccion.text.trim();
                                            String email = d_email.text.trim();
                                            String sexo = d_sexo.text.trim();
                                            String fechaNacimiento = d_fechaNacimiento.text.trim();
                                            if(phone.isEmpty && nombre.isEmpty && apellidoPaterno.isEmpty && apellidoMaterno.isEmpty
                                            && direccion.isEmpty && email.isEmpty && sexo.isEmpty && fechaNacimiento.isEmpty){
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                    SnackBar(
                                                      content: Text('Campos requeridos'),
                                                    ),
                                                  );
                                            }else{
                                              newpost(
                                                d_phone.text.toString(),
                                                d_nombre.text.toString(),
                                                d_apellidoPaterno.text
                                                    .toString(),
                                                d_apellidoMaterno.text
                                                    .toString(),
                                                d_direccion.text.toString(),
                                                d_email.text.toString(),
                                                d_sexo.text.toString(),
                                                d_fechaNacimiento.text
                                                    .toString());
                                            }
                                          },
                                          style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(
                                              Colors.transparent,
                                            ),
                                            overlayColor: MaterialStateProperty
                                                .all<Color>(
                                              Colors.transparent,
                                            ),
                                            foregroundColor:
                                                MaterialStateProperty.all<
                                                    Color>(
                                              Colors.white,
                                            ),
                                          ),
                                          child: const Center(
                                            child: Text(
                                              'REGISTER',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 20,
                                                  color: Color.fromARGB(
                                                      255, 255, 255, 255)),
                                            ),
                                          ),
                                        )),
                                  ],
                                ),
                              )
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
        ));
  }
}
