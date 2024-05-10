import 'package:flutter/material.dart';
import 'package:fianl_proyect/views/utils/Drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('HomeScreen'),
      ),
       /*body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: CustomNavigationDrawer(
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index; // Cambia el índice al seleccionar una página en el Drawer
          });
        },
      ),*/
      body: Center(
        child: Text('Contenido de HomeScreen'),
      ),
      
      
      bottomNavigationBar: CustomNavigationDrawer(), // Utiliza CustomNavigationDrawer como un widget aquí
    );
  }
}