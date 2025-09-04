
// Detail Tag Widget
import 'package:flutter/material.dart';

class DetailTag extends StatelessWidget {
  final String label;
  final Color color;

  DetailTag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TextStyle(color: Colors.white70, fontSize: 13)),
    );
  }
}

// Cast Item Widget
class CastItem extends StatelessWidget {
  final String actor;
  final String role;

  CastItem({required this.actor, required this.role});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(actor, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
          SizedBox(height: 4),
          Text(role, style: TextStyle(color: Colors.white70, fontSize: 13)),
        ],
      ),
    );
  }
}

// Tag Widget
class Tag extends StatelessWidget {
  final String label;
  final Color color;

  Tag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        label,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}