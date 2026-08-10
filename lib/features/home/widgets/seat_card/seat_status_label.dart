import 'package:flutter/material.dart';

class SeatStatusLabel extends StatelessWidget {
  const SeatStatusLabel({super.key, required this.text, required this.color});

  final String text;
  final Color color;

  factory SeatStatusLabel.available() {
    return const SeatStatusLabel(text: 'Available', color: Colors.green);
  }

  factory SeatStatusLabel.occupied() {
    return const SeatStatusLabel(text: 'Occupied', color: Colors.blue);
  }

  factory SeatStatusLabel.planExpired() {
    return const SeatStatusLabel(text: 'Plan Expired', color: Colors.orange);
  }

  factory SeatStatusLabel.sessionExpired() {
    return const SeatStatusLabel(text: 'Session Expired', color: Colors.orange);
  }

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: .scaleDown,
      child: Text(
        text,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: color, fontWeight: FontWeight.w500),
      ),
    );
  }
}
