import 'dart:developer' as dev;
import 'dart:math';
import 'package:flutter/material.dart';

class GradientContainer extends StatefulWidget {
  const GradientContainer({super.key});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  var image = 'images/dice-1.png';

  final random = Random();
  void onButtonClicked() {
    var num = random.nextInt(6) + 1;
    setState(() {
      image = 'images/dice-$num.png';
    });
    dev.log('The Button is Clicked');
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      //color: Colors.amber,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red, Colors.orange, Colors.yellow],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Column(
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(image, width: 100),
            SizedBox(height: 20),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              onPressed: onButtonClicked,
              child: Text('Click'),
            ),
          ],
        ),
      ),
    );
  }
}
