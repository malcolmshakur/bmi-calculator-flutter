import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final double bmi;

  ResultPage({required this.bmi});

  @override
  Widget build(BuildContext context) {
    // Determine the message and color based on BMI value
    String resultText = '';
    String message = '';
    Color textColor = Colors.white;

    if (bmi >= 18.5 && bmi <= 24.9) {
      resultText = 'NORMAL';
      message = 'Perfect!';
      textColor = Colors.green;
    } else if (bmi < 18.5) {
      resultText = 'TOO LOW';
      message = 'You should eat more!';
      textColor = Colors.red;
    } else if (bmi > 24.9) {
      resultText = 'TOO HIGH';
      message = 'You should exercise more!';
      textColor = Colors.red;
    }

    return Scaffold(
      appBar: AppBar(title: Text('YOUR RESULT')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(30),
            margin: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Color(0xFF1D1E33),  // Dark background color
              borderRadius: BorderRadius.circular(10),
            ),
            height: 400,  // Increased the height of the container
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'YOUR RESULT',
                  style: TextStyle(
                    fontSize: 40,  // Increased the font size
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 40),
                Text(
                  'BMI: ${bmi.toStringAsFixed(1)}',
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  resultText,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: textColor,  // Set the text color based on BMI category
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 20,
                    color: textColor,  // Use the same color for the message
                  ),
                ),
              ],
            ),
          ),
          Spacer(),  // This will push the 'Re-Calculate' button to the bottom
          GestureDetector(
            onTap: () {
              Navigator.pop(context); // Go back to the home page
            },
            child: Container(
              color: Color(0xFFEB1555),  // Red color for the button
              width: double.infinity,
              height: 80,  // Same height as the 'CALCULATE' button on the first page
              child: Center(
                child: Text(
                  'RE-CALCULATE',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
