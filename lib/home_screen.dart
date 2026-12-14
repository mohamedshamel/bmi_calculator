import 'package:bmi_calculator/result_screen.dart';
import 'package:bmi_calculator/widget/counter_calulation.dart';
import 'package:bmi_calculator/widget/gender_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String gender = '';
  double height = 170;
  int age = 26;
  int weight = 60;
  @override
  Widget build(BuildContext context) {
    double hight = MediaQuery.sizeOf(context).height.clamp(320.0, 800.0).toDouble();//to diff screen

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Color(0xff24263B),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 600),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                return SingleChildScrollView(
                  child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                          child: Column(
                            children: [
                              SizedBox(height: 15),
                              Row(
                                mainAxisAlignment: .center,
            
                                children: [
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() {
                                        gender = "Male";
                                      }),
                                      child: Stack(
                                        children: [
                                          GenderCard(
                                            color: Color(0xff24263B),
                                            name: "Male",
                                            iconData: Icons.male,
                                          ),
                                          if (gender == "Male")
                                            Align(
                                              alignment: Alignment.topLeft,
                                              child: Icon(
                                                Icons.check_circle,
                                                color: Colors.green,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: width * (15 / 400)),
                                  Expanded(
                                    child: GestureDetector(
                                      onTap: () => setState(() {
                                        gender = "Female";
                                      }),
                                      child: Stack(
                                        children: [
                                          GenderCard(
                                            color: Color(0xff333244),
                                            name: "Female",
                                            iconData: Icons.female,
                                          ),
                                          if (gender == "Female")
                                            Align(
                                              alignment: Alignment.topLeft,
                                              child: Icon(
                                                Icons.check_circle,
                                                color: Colors.green,
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: hight * (15 / 800)),
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(horizontal: 25),
                                decoration: BoxDecoration(
                
                                  color: Color(0xff333244),
                                  borderRadius: BorderRadius.circular(12),
                                  border: null,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(height: hight * (20 / 800)),
                                    Text(
                                      "Height",
                                      style: TextStyle(
                                        color: Color(0xff8B8C9E),
                                        fontSize: 20,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                    Row(
                                      mainAxisAlignment: .center,
                                      children: [
                                        Text(
                                          height.toInt().toString(),
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 40,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        Text(
                                          "cm",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Slider(
                                      min: 0,
                                      max: 230,
                                      value: height,
                                      onChanged: (value) {
                                        setState(() {
                                          height = value;
                                        });
                                      },
                                    ),
                                    SizedBox(height: hight * (40 / 800)),
                                  ],
                                ),
                              ),
                              SizedBox(height: hight * (10 / 800)),
                              Row(
                                mainAxisAlignment: .center,
                                children: [
                                  CounterCalulation(
                                    color: Color(0xff24263B),
                                    name: 'Weight',
                                    counter: weight,
                                    onAdd: () {
                                      setState(() {
                                        weight++;
                                      });
                                    },
                                    onRemove: () {
                                      setState(() {
                                        if (weight > 0) {
                                          weight--;
                                        }
                                      });
                                    },
                                  ),
                                  SizedBox(width: width * (13 / 400)),
                                  CounterCalulation(
                                    color: Color(0xff333244),
                                    name: "Age",
                                    counter: age,
                                    onAdd: () {
                                      setState(() {
                                        age++;
                                      });
                                    },
                                    onRemove: () {
                                      setState(() {
                                        if (age > 0) {
                                          age--;
                                        }
                                      });
                                    },
                                  ),
                                ],
                              ),
                              SizedBox(height: hight * (10 / 800)),
                            ],
                          ),
                        ),
                );
              },
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 600),
            child: InkWell(
                    onTap: () {
                      double bmi = bmiresult(height, weight.toDouble());
                      String statas = bmistates(bmi);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(bmi: bmi, status: statas),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 13),
                      width: double.infinity,
                      decoration: BoxDecoration(color: Color(0xffE83D67)),
                      child: Text(
                        textAlign: TextAlign.center,
                        "Calculate",
                        style: TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

double bmiresult(double hight, double wight) {
  double r = 0;
  double hh = (hight / 100) * (hight / 100);
  r = wight / hh;
  return r;
}

String bmistates(double bmiresult) {
  if (bmiresult < 18.5) {
    return "Underweight";
  } else if (bmiresult < 25) {
    return "Normal";
  } else if (bmiresult < 30) {
    return "Overweight";
  } else {
    return "Obese";
  }
}
