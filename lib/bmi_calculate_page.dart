
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class bmi_calculte extends StatefulWidget{
  final name;
  bmi_calculte(this.name);
  @override
  State<bmi_calculte> createState() => _bmi_calculteState();
}

class _bmi_calculteState extends State<bmi_calculte> {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: RichText(
                text: TextSpan(
                  text: "Thank you, ",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: widget.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}