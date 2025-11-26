import 'package:flutter/material.dart';

class DisplayArea extends StatelessWidget {
  final String expression;
  final String result;
  final String? error;

  const DisplayArea({
    super.key,
    required this.expression,
    required this.result,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      alignment: Alignment.bottomRight,
      height: 150,
      color: Colors.black87,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Expression
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              expression,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 24,
              ),
            ),
          ),

          // Error
          if (error != null)
            Text(
              error!,
              style: const TextStyle(
                color: Colors.redAccent,
                fontSize: 18,
              ),
            ),

          // Result
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Text(
              result,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
