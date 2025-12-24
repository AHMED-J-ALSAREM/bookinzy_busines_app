class PaymentModel {
  final int id;
  final int locationId;
  final int serviceId;
  final int staffId;
  final int startsAt;
  final int endsAt;
  final int busyFrom;
  final int busyTo;
  final int customerId;
  final String status;
  final String paymentMethod;
  final String paymentStatus;
  final String paidAmount;
  final String? note;
  final String? locale;
  final DateTime createdAt;
  final List<Price> prices;

  PaymentModel({
    required this.id,
    required this.locationId,
    required this.serviceId,
    required this.staffId,
    required this.startsAt,
    required this.endsAt,
    required this.busyFrom,
    required this.busyTo,
    required this.customerId,
    required this.status,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.paidAmount,
    this.note,
    this.locale,
    required this.createdAt,
    required this.prices,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      locationId: json['location_id']??"",
      serviceId: json['service_id']??"",
      staffId: json['staff_id']??"",
      startsAt: json['starts_at']??"",
      endsAt: json['ends_at'],
      busyFrom: json['busy_from'],
      busyTo: json['busy_to'],
      customerId: json['customer_id']??0,
      status: json['status'],
      paymentMethod: json['payment_method']??"",
      paymentStatus: json['payment_status']??"",
      paidAmount: json['paid_amount']??"0.0",
      note: json['note'],
      locale: json['locale'],
      createdAt: DateTime.parse(json['created_at']),
      prices: (json['prices'] as List<dynamic>)
          .map((e) => Price.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'location_id': locationId,
      'service_id': serviceId,
      'staff_id': staffId,
      'starts_at': startsAt,
      'ends_at': endsAt,
      'busy_from': busyFrom,
      'busy_to': busyTo,
      'customer_id': customerId,
      'status': status,
      'payment_method': paymentMethod,
      'payment_status': paymentStatus,
      'paid_amount': paidAmount,
      'note': note,
      'locale': locale,
      'created_at': createdAt.toIso8601String(),
      'prices': prices.map((e) => e.toJson()).toList(),
    };
  }
}

class Price {
  final int id;
  final int appointmentId;
  final String uniqueKey;
  final String price;
  final int negativeOrPositive;

  Price({
    required this.id,
    required this.appointmentId,
    required this.uniqueKey,
    required this.price,
    required this.negativeOrPositive,
  });

  factory Price.fromJson(Map<String, dynamic> json) {
    return Price(
      id: json['id'],
      appointmentId: json['appointment_id'],
      uniqueKey: json['unique_key'],
      price: json['price'],
      negativeOrPositive: json['negative_or_positive'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'appointment_id': appointmentId,
      'unique_key': uniqueKey,
      'price': price,
      'negative_or_positive': negativeOrPositive,
    };
  }
}
