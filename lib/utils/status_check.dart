import 'package:flutter/material.dart';

Color getStatusColor(String? status) {
  if (status == null) return Colors.grey;
  switch (status.toLowerCase()) {
    case "submitted":
      return Colors.orange;
    case "approved":
      return Colors.green;
    case "rejected":
      return Colors.red;
    case "cancelled":
    case "canceled": // handle both spellings
      return Colors.grey;
    case "pending":
      return Colors.blue;
    case "final approved":
      return Colors.green;
    default:
      return Colors.black54;
  }
}