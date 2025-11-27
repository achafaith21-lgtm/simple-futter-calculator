import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = '';
  String result = '';

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        input = '';
        result = '';
      } else if (value == '=') {
        try {
          result = _calculate(input);
        } catch (e) {
          result = 'Error';
        }
      } else {
        input += value;
      }
    });
  }

  String _calculate(String expression) {
    expression = expression.replaceAll('×', '*').replaceAll('÷', '/');
    final parsed = expression
        .split(RegExp(r'([-+*/])'))
        .where((e) => e.isNotEmpty)
        .toList();
    if (parsed.length < 3) return expression;

    double value = double.parse(parsed[0]);

    for (int i = 1; i < parsed.length; i += 2) {
      String op = parsed[i];
      double next = double.parse(parsed[i + 1]);

      if (op == '+') value += next;
      if (op == '-') value -= next;
      if (op == '*') value *= next;
      if (op == '/') value /= next;
    }

    return value.toString();
  }

  Widget buildButton(
    String text, {
    Color color = Colors.white,
    Color textColor = Colors.black,
    double fontSize = 28,
  }) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => buttonPressed(text),
        child: Container(
          height: 75,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 4,
                offset: const Offset(2, 2),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff1f3f6),
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 12,
                      spreadRadius: 1,
                      color: Colors.black.withOpacity(0.1),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      input,
                      style: const TextStyle(
                        fontSize: 36,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      result,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons
            Expanded(
              flex: 3,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildButton(
                          "C",
                          color: Colors.redAccent,
                          textColor: Colors.white,
                          fontSize: 26,
                        ),
                        buildButton(
                          "÷",
                          color: Colors.orange,
                          textColor: Colors.white,
                        ),
                        buildButton(
                          "×",
                          color: Colors.orange,
                          textColor: Colors.white,
                        ),
                        buildButton(
                          "-",
                          color: Colors.orange,
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton("7"),
                        buildButton("8"),
                        buildButton("9"),
                        buildButton(
                          "+",
                          color: Colors.orange,
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton("4"),
                        buildButton("5"),
                        buildButton("6"),
                        buildButton(
                          "=",
                          color: Colors.green,
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton("1"),
                        buildButton("2"),
                        buildButton("3"),
                        buildButton("0"),
                      ],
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
