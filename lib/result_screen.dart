import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.bmi, required this.status});
  final double bmi;
  final String status;

  @override
  Widget build(BuildContext context) {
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
                final gap = (constraints.maxHeight * 0.12)
                    .clamp(20.0, 80.0)
                    .toDouble();
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          "Your Result",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 35),
                        Container(
                          width: double.infinity,
                          constraints: BoxConstraints(
                            minHeight: (constraints.maxHeight - 150)
                                .clamp(0.0, 500.0)
                                .toDouble(),
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff333244),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: .center,
                              children: [
                                SizedBox(height: gap),
                                Center(
                                  child: Text(
                                    bmi.toStringAsFixed(1),
                                    style: TextStyle(
                                      color: Color(0xff21BF73),
                                      fontSize: 20,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 30),
                                Text(
                                  status,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: gap),
                                Center(
                                  child: Text(
                                    "You Have a Normal Body Weight,Good Job.",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Color(0xff8B8C9E),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 35),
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
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 17),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xffE83D67),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  textAlign: TextAlign.center,
                  "Re - Calculate",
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
