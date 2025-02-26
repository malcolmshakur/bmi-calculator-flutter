import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'dart:async';
import 'result_page.dart'; // Import the result page

const activeCardColor = Color(0xFF1D1E33);
const inactiveCardColor = Color(0xFF111328);
const bottomContainerColor = Color(0xFFEB1555);

class InputPage extends StatefulWidget {
  @override
  _InputPageState createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  Color maleCardColor = inactiveCardColor;
  Color femaleCardColor = inactiveCardColor;
  int height = 180;
  int weight = 60;
  int age = 25;
  Timer? _timer;

  void toggleGender(int gender) {
    setState(() {
      if (gender == 1) {
        maleCardColor = maleCardColor == activeCardColor ? inactiveCardColor : activeCardColor;
        femaleCardColor = inactiveCardColor;
      } else {
        femaleCardColor = femaleCardColor == activeCardColor ? inactiveCardColor : activeCardColor;
        maleCardColor = inactiveCardColor;
      }
    });
  }

  void startTimer(VoidCallback action) {
    _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
      setState(() {
        action();
      });
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  // BMI Calculation
  double calculateBMI() {
    double heightInMeters = height / 100.0;
    return weight / (heightInMeters * heightInMeters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI CALCULATOR')),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: GestureDetector(
                    onTap: () => toggleGender(1),
                    child: GenderCard(
                      icon: FontAwesomeIcons.mars,
                      label: 'MALE',
                      color: maleCardColor,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => toggleGender(2),
                    child: GenderCard(
                      icon: FontAwesomeIcons.venus,
                      label: 'FEMALE',
                      color: femaleCardColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(15.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                color: activeCardColor,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('HEIGHT',
                      style: TextStyle(fontSize: 22, color: Colors.white)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text('$height',
                          style: TextStyle(
                              fontSize: 50,
                              fontWeight: FontWeight.bold,
                              color: Colors.white)),
                      Text(' cm',
                          style: TextStyle(fontSize: 18, color: Colors.white)),
                    ],
                  ),
                  Slider(
                    value: height.toDouble(),
                    min: 100.0,
                    max: 216.0,
                    activeColor: bottomContainerColor,
                    inactiveColor: Colors.grey,
                    onChanged: (double newValue) {
                      setState(() {
                        height = newValue.round();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(15.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: activeCardColor,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('WEIGHT',
                            style:
                            TextStyle(fontSize: 22, color: Colors.white)),
                        Text('$weight',
                            style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (weight > 10) weight--;
                                });
                              },
                              onLongPress: () {
                                startTimer(() {
                                  if (weight > 10) weight--;
                                });
                              },
                              onLongPressUp: stopTimer,
                              child: RoundIconButton(
                                icon: FontAwesomeIcons.minus,
                              ),
                            ),
                            SizedBox(width: 15),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (weight < 200) weight++;
                                });
                              },
                              onLongPress: () {
                                startTimer(() {
                                  if (weight < 200) weight++;
                                });
                              },
                              onLongPressUp: stopTimer,
                              child: RoundIconButton(
                                icon: FontAwesomeIcons.plus,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.all(15.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: activeCardColor,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('AGE',
                            style:
                            TextStyle(fontSize: 22, color: Colors.white)),
                        Text('$age',
                            style: TextStyle(
                                fontSize: 50,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (age > 5) age--;
                                });
                              },
                              onLongPress: () {
                                startTimer(() {
                                  if (age > 5) age--;
                                });
                              },
                              onLongPressUp: stopTimer,
                              child: RoundIconButton(
                                icon: FontAwesomeIcons.minus,
                              ),
                            ),
                            SizedBox(width: 15),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (age < 120) age++;
                                });
                              },
                              onLongPress: () {
                                startTimer(() {
                                  if (age < 120) age++;
                                });
                              },
                              onLongPressUp: stopTimer,
                              child: RoundIconButton(
                                icon: FontAwesomeIcons.plus,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              double bmi = calculateBMI();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultPage(bmi: bmi),
                ),
              );
            },
            child: Container(
              color: bottomContainerColor,
              margin: EdgeInsets.only(top: 10.0),
              width: double.infinity,
              height: 80,
              child: Center(
                child: Text(
                  'CALCULATE',
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// GENDER CARD WIDGET
class GenderCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  GenderCard({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: color,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.white),
          SizedBox(height: 10),
          Text(label,
              style: TextStyle(fontSize: 18, color: Colors.white)),
        ],
      ),
    );
  }
}

// ROUND ICON BUTTON FOR WEIGHT ADJUSTMENT
class RoundIconButton extends StatelessWidget {
  final IconData icon;

  RoundIconButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF4C4F5E),
      ),
      padding: EdgeInsets.all(15),
      child: Icon(icon, color: Colors.white),
    );
  }
}
