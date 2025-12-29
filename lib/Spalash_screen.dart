
import 'dart:async';

import 'package:bmi_calculator/main.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class spalash extends StatefulWidget{

  @override
  State<spalash> createState() => _spalashState();
}

class _spalashState extends State<spalash> {

  @override
  void initState() {
    Timer(Duration(seconds: 4), (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyHomePage(title: "Calculate Your BMI")));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          height: double.infinity,
          width: double.infinity,
          color: Colors.blue.shade500,
          child: Center(
            child: Text(
              "BMI CLAC", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 40),
            ),
          ),
        ),
      ),
    );
  }
}
