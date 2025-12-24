import 'package:flutter/material.dart';

enum PaymentStatus {
  paid,
  not_paid,
  pending,
  canceled
}

extension PaymentStatusExtension on PaymentStatus? {
  String get displayName {
    switch (this) {
      case PaymentStatus.paid:
        return "Paid";
      case PaymentStatus.not_paid:
        return "Not Paid";
      case PaymentStatus.pending:
        return "Pending";
      case PaymentStatus.canceled:
        return "Canceled";
      case null:
        return "Unknown";
    }
  }

  Color get color {
    switch (this) {
      case PaymentStatus.paid:
        return Colors.green;
      case PaymentStatus.not_paid:
        return Colors.grey;
      case PaymentStatus.pending:
        return Colors.yellow.shade700;
      case PaymentStatus.canceled:
        return Colors.red;
      case null:
        return Colors.grey; // Default color for null status
    }
  }

  static PaymentStatus? fromString(String? status) {
    if (status == null) return null; // Handle null status input

    switch (status.toLowerCase()) {
      case 'paid':
        return PaymentStatus.paid;
      case 'not_paid':
        return PaymentStatus.not_paid;
      case 'unpaid':
        return PaymentStatus.not_paid;
      case 'pending':
        return PaymentStatus.pending;
      case 'canceled':
        return PaymentStatus.canceled;
      case 'cancelled':
        return PaymentStatus.canceled;
      default:
        return null; // Return null for unexpected status
    }
  }
}
