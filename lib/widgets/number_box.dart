import 'package:flutter/material.dart';

class NumberBox extends StatelessWidget {
  final String value;
  final VoidCallback? onTap; 

  const NumberBox({
    super.key,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 120,
        height: 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2),
        ),
        child: Text(
          value,
          style: const TextStyle(fontSize: 40),
        ),
      ),
    );
  }
}