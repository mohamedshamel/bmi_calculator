import 'package:flutter/material.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({
    super.key,
    required this.color,
    required this.name,
    required this.iconData,
  });
  final Color color;
  final String name;
  final IconData iconData;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: null,
          ),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Icon(iconData, color: Colors.white, size: (width * 0.55).clamp(40.0, 96.0).toDouble()),
              SizedBox(height: (width * 0.11).clamp(12.0, 20.0).toDouble()),
              Text(
                name,
                style: TextStyle(
                  fontSize: (width * 0.11).clamp(12.0, 20.0).toDouble(),
                  color: Color(0xff8B8C9E),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
