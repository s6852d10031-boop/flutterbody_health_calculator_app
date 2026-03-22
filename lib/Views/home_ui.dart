import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_app/Views/about_ui.dart';
import 'package:flutter_body_health_calculator_app/Views/bmi_ui.dart';
import 'package:flutter_body_health_calculator_app/Views/bmr_ui.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  // สร้างตัวแปรเก็บหมายเลข index เพื่อเอาไปใช้กับ barItem
  int selectedIndex = 1;

// สร้างตัวแปรเก็บหน้าจอย่อยที่จะเอามาใช้กับ body 
// ข้อมูลที่อยู่ในตัวแปรแบบ List จะมี index กำกับ
List subPage = [
  BmiUi(),
  AboutUi(),
  BmrUi(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ส่วนของ AppBar -----
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 181, 32, 231),
        title: Text(
          'BHC App',
          style: TextStyle(
            color: const Color.fromARGB(255, 253, 254, 255),
          ),
        ),
        centerTitle: true,
      ),
       // ส่วนของ BottomNavigationBar ----
      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          setState(() {
            selectedIndex = index;
          });
        },
        currentIndex: selectedIndex,
        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey[400],
        showUnselectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person,
            ),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'เกี่ยวกับ',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.directions_run_outlined,
            ),
            label: 'BMR',
          ),
        ],
      ),
      // ส่วนของ body ---
    body: subPage[selectedIndex],
    );
  }
}