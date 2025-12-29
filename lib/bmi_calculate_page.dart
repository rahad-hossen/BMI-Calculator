
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class bmi_calculte extends StatefulWidget{
  final name;
  bmi_calculte(this.name);
  @override
  State<bmi_calculte> createState() => _bmi_calculteState();
}

class _bmi_calculteState extends State<bmi_calculte> {

  var result = "";
  var weight_in = TextEditingController();
  var inch_in = TextEditingController();
  var ft_in = TextEditingController();
  var bg_color = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(top: 200),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 45),
                    child: Container(
                      child: RichText(
                        text: TextSpan(
                          text:"Welcome, ",
                          style: TextStyle(
                            fontSize: 30,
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
                  ),
                  SizedBox(height: 25,),
                  Padding(
                    padding: const EdgeInsets.only(left: 45),
                    child: Text("Hare you calculate your BMI !\nPlease give me your some details of body."),
                  ),
                  SizedBox(height: 40,),
                  Center(
                    child: Container(
                      width: 350,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: weight_in,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hint: Text("Your body weight (KG)"),
                          prefixIcon: Icon(
                            Icons.line_weight
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blue,width: 2),
                          ),

                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: Container(
                      width: 350,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: ft_in,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hint: Text("Your Hight (Ft)"),
                          prefixIcon: Icon(
                              Icons.height
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blue,width: 2),
                          ),

                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: Container(
                      width: 350,
                      child: TextField(
                        keyboardType: TextInputType.number,
                        controller: inch_in,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hint: Text("Your body inch"),
                          prefixIcon: Icon(
                              Icons.height
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: Colors.blue,width: 2),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Center(
                    child: ElevatedButton(
                        onPressed: (){


                          var weight = weight_in.text.toString();
                          var feet = ft_in.text.toString();
                          var inch = inch_in.text.toString();

                            if(weight != '' && feet != '' && inch != ''){

                              var wt,ft,ih,total_inch,total_meter,BMI;

                              wt = int.parse(weight);
                              ft = int.parse(feet);
                              ih = int.parse(inch);

                              total_inch = (ft * 12)+ih;
                              total_meter = (total_inch * 0.0254);

                              BMI = wt / (total_meter * total_meter);


                              setState(() {
                                if (BMI >=25){
                                  result = "You are overweight!!\nYour BMI- ${BMI.toStringAsFixed(4)}";
                                  bg_color = Colors.red.shade200;
                                }else if (BMI < 18.5){
                                  result = "You are underweight!!\nYour BMI- ${BMI.toStringAsFixed(4)}";
                                  bg_color = Colors.deepOrange.shade50;
                                } else{
                                  result = "You're Healthy!!\nYour BMI- ${BMI.toStringAsFixed(4)}";
                                  bg_color = Colors.green.shade200;
                                }
                              });

                            }else{
                              setState(() {
                                result = "Please fill all field";
                                bg_color = Colors.blue.shade50;
                              });
                            }

                        },
                        child: Text("Calculate",style: TextStyle(color: Colors.white),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shadowColor: Colors.blue.shade100,
                        padding: EdgeInsets.only(left: 60,right: 60)
                      ),
                    ),
                  ),
                  SizedBox(height: 10,),
                  Center(
                    child: Container(
                      height: 80,
                      width: 350,
                      // color: Colors.blue.shade50,
                      color: bg_color,
                      child: Center(child: Text("$result", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25, color: Colors.black45),)),

                    ),
                  )

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

