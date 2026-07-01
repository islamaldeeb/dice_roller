import 'package:flutter/material.dart';

import 'gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        //backgroundColor: Colors.yellow,
        body: GradientContainer(),
      ),
    ),
  );
}



Widget myCustomText(String msg) {
  return Text(
    msg,
    style: TextStyle(
      color: Colors.black45,
      fontSize: 25,
      fontStyle: FontStyle.italic,
    ),
  );
}
