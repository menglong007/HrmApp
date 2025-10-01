import 'package:flutter/material.dart';

extension StatusTextStyle on TextStyle {
  TextStyle forStatus(String status) {
    Color color;
    switch (status) {
      case 'Arrived Early':
        color = Color(0xFFA3E635); // Light Green
        break;
      case 'Arrived On Time':
        color = Color(0xFF22C55E); // Green
        break;
      case 'Arrived Late':
        color = Color(0xFFF97316); // Orange
        break;
      case 'Left Early':
        color = Color(0xFFF87171); // Light Red
        break;
      case 'Left On Time':
        color = Color(0xFF3B82F6); // Blue
        break;
      case 'Left Late':
        color = Color(0xFFDC2626); // Dark Red
        break;
      default:
        color = Colors.black; // Default color if status is unrecognized
    }
    return copyWith(color: color);
  }
}
