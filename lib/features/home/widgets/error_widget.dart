import 'package:flutter/material.dart';

class ErrorWidget extends StatelessWidget {
  final String errorMsg;
  const ErrorWidget({super.key, required this.errorMsg});

  @override
  Widget build(BuildContext context) {
    return  Center(
      child:  Text("your error message is $errorMsg"),
    );
  }
}

