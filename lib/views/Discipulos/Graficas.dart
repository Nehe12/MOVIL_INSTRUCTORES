import 'package:flutter/material.dart';

class ChartPie extends StatefulWidget{
   const ChartPie({Key? key}) : super(key: key);

@override
  _ChartPieState createState() => _ChartPieState();
}
class _ChartPieState extends State<ChartPie>{


@override
Widget build(BuildContext context) {
  return MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.white),
          )
        )
      ),
      body: 
      Column(
        
      )
  
      )
  );

}

}