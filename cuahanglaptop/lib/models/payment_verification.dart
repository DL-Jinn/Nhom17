class PaymentVerification {
  final String orderId;
  final String userId;
  final String imageUrl;
  final double amount;
  final DateTime timestamp;
  bool isVerified;

  PaymentVerification({
    required this.orderId,
    required this.userId,
    required this.imageUrl,
    required this.amount,
    required this.timestamp,
    this.isVerified = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'userId': userId,
      'imageUrl': imageUrl,
      'amount': amount,
      'timestamp': timestamp.toIso8601String(),
      'isVerified': isVerified,
    };
  }

  factory PaymentVerification.fromJson(Map<String, dynamic> json) {
    return PaymentVerification(
      orderId: json['orderId'],
      userId: json['userId'],
      imageUrl: json['imageUrl'],
      amount: json['amount'].toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
      isVerified: json['isVerified'] ?? false,
    );
  }
}