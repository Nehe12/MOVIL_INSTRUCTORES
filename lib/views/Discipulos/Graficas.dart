import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:fl_chart/fl_chart.dart';

class ChartPie extends StatefulWidget {
  const ChartPie({Key? key}) : super(key: key);

  @override
  _ChartPieState createState() => _ChartPieState();
}

class _ChartPieState extends State<ChartPie> {
  bool isLoading = true;
   List<dynamic> reportes = [];

  String apiUri =
      'https://ainstructores.adventistasumn.org/apiinstructoresumn/public/api/v1/discipulos';
  Future<void> fetchData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? accessToken = prefs.getString('token');
    if (accessToken != null) {
      try {
        final response = await http.get(
          Uri.parse(apiUri),
          headers: {
            'Authorization': 'Bearer $accessToken',
          },
        );
        if (response.statusCode == 200) {
          final List<dynamic>  data = jsonDecode(response.body)['report'];
          //  print(data['report']);
          setState(() {
            reportes = List<Map<String, dynamic>>.from(data);
              print(reportes);
              isLoading = false;
          });
          
        } else {
          var data = jsonDecode(response.body.toString());
          print(data['msg']);
          throw Exception('Failes to load data');
        }
      } catch (e) {
        print("Error fetching data: $e");
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Usuario rechazado'),
        ),
      );
    }
  }

  Widget buildPieChart() {
    if (reportes.isNotEmpty) {
      return PieChart(
        PieChartData(
          sections: [
            PieChartSectionData(
              value: reportes[0]['cantidad'].toDouble(),
              title: reportes[0]['d_sexo'].toString(),
              color: Colors.blue,
            ),
            PieChartSectionData(
              value: reportes[1]['cantidad'].toDouble(),
              title: reportes[1]['d_sexo'].toString(),
              color: Colors.green,
            ),
          ],
          centerSpaceRadius: 30,
          sectionsSpace: 1,
          pieTouchData: PieTouchData(enabled: false),
        ),
      );
    } else {
      return Center(child: CircularProgressIndicator());
    }
  }

  Widget buildBarChart() {
    if (reportes.isNotEmpty) {
      return BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 5,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: SideTitles(
              showTitles: true,
              getTextStyles: (value) => const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              margin: 10,
              getTitles: (double value) {
                switch (value.toInt()) {
                  case 0:
                    return reportes[0]['d_sexo'].toString();
                  case 1:
                    return reportes[1]['d_sexo'].toString();
                  default:
                    return '';
                }
              },
            ),
            leftTitles: SideTitles(showTitles: false),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(x: 0, barRods: [
              BarChartRodData(
                y: reportes[0]['cantidad'].toDouble(),
                colors: [Colors.blue],
              ),
            ]),
            BarChartGroupData(x: 1, barRods: [
              BarChartRodData(
                y: reportes[1]['cantidad'].toDouble(),
                colors: [Colors.green],
              ),
            ]),
          ],
        ),
      );
    } else {
      return Center(child: CircularProgressIndicator());
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
    Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(appBar:PreferredSize(
      preferredSize: Size.fromHeight(kToolbarHeight + 30.0),
          child: AppBar(
            bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.0), // Altura del espacio adicional
          child: Container(
            height: 40,
            alignment: Alignment.center,
            child: Text(
              'Gráficas',
              style: TextStyle(
                // color: Color.fromARGB(255, 6, 88, 240),
                fontSize: 16.0,
              ),
            ),
            
          ),
        ),
          
        ),
      ),
        body: isLoading
            ? Center(child: CircularProgressIndicator())
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: buildPieChart(),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: buildBarChart(),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}


/*Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: buildPieChart(),
                  ),
                  ),
                  Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: buildBarChart(),
                  ),
                ),
              ],
            )*/