import 'package:bmi_calculator/Spalash_screen.dart';
import 'package:bmi_calculator/bmi_calculate_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: spalash(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  var name_in = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Center(child: Text(widget.title, style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),)),
      ),
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              child: RichText(
                text: TextSpan(text: "BMI ",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.grey,fontSize: 27),children: <TextSpan>[
                  TextSpan(text: "Calculator", style: TextStyle(fontWeight: FontWeight.bold, color:  Colors.blue, fontSize: 40) )
                ]),
              ),
            ),
            SizedBox(height: 30,),
            Container(child: Text("Whats is your name ?"),),
            Container(
              width: 100,
              child: TextField(
                controller: name_in,
                keyboardType: TextInputType.name,
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
                onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => bmi_calculte(name_in.text.toString())));
                },
                child: Text("Let's go",style: TextStyle(color: Colors.white,),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue
              ),
            )
          ],
        ),
      )
    );
  }
}
