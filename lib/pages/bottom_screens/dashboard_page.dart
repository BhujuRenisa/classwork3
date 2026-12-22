import 'package:classwork3/pages/bottom_screens/aoc_page.dart';
import 'package:classwork3/pages/bottom_screens/arithematic_page.dart';
import 'package:classwork3/pages/bottom_screens/simple_page.dart';
import 'package:classwork3/pages/bottom_screens/student_detail_page.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex =0; 
  List<Widget> lstBottomScreen = [
    const AocPage(), 
    const ArithemeticPage(), 
    const SimplePage(), 
    const StudentPage(), 
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        centerTitle: true,
      ),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
         //blend huna rokne ig 
         items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: 'Aoc', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.calculate), 
            label: 'Arithmetic', 
            ), 
            BottomNavigationBarItem(
            icon: Icon(Icons.percent), 
            label: 'simple', 
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'student', 
            ),   

        ],
        backgroundColor: const Color.fromARGB(255, 209, 197, 159),
        selectedItemColor: const Color.fromARGB(255, 191, 0, 233),
        unselectedItemColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: (index){
          setState(() {
            _selectedIndex = index; 
          }
          );
        },
        ),
    );
  }
}