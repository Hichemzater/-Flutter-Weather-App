import 'package:flutter/material.dart';

class NoWeatherBody extends StatelessWidget {
  const NoWeatherBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('There is no weather😕', style: TextStyle(fontSize: 27)),
            Center(
              child: Text(
                'Start Searching Now 🔍',
                style: TextStyle(fontSize: 27),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
