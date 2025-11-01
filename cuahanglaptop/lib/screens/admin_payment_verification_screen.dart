import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminPaymentVerificationScreen extends StatefulWidget {
  const AdminPaymentVerificationScreen({super.key});

  @override
  State<AdminPaymentVerificationScreen> createState() => _AdminPaymentVerificationScreenState();
}

class _AdminPaymentVerificationScreenState extends State<AdminPaymentVerificationScreen> {
  final DatabaseReference _ordersRef = FirebaseDatabase.instance.ref().child('orders');

  Future<void> _verifyPayment(String orderId, bool isApproved) async {
    try {
      await _ordersRef.child(orderId).update({
        'paymentReceipt.status': isApproved ? 'verified' : 'rejected',
        'paymentReceipt.verifiedAt': ServerValue.timestamp,
        'paymentReceipt.verifiedBy': FirebaseAuth.instance.currentUser?.uid,
        'status': isApproved ? 'processing' : 'payment_rejected'
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isApproved 
                ? 'Đã xác nhận thanh toán thành công' 
                : 'Đã từ chối thanh toán'
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Xác minh thanh toán'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B61FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: StreamBuilder(
        stream: _ordersRef
            .orderByChild('paymentReceipt/status')
            .equalTo('pending')
            .onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Lỗi: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData || snapshot.data?.snapshot.value == null) {
            return const Center(
              child: Text('Không có thanh toán cần xác minh'),
            );
          }

          Map<dynamic, dynamic> orders = 
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              String orderId = orders.keys.elementAt(index);
              Map<dynamic, dynamic> order = orders[orderId];
              Map<dynamic, dynamic> receipt = order['paymentReceipt'];

              return Card(
                margin: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ListTile(
                      title: Text('Đơn hàng: $orderId'),
                      subtitle: Text(
                        'Số tiền: ${receipt['amount'].toStringAsFixed(0)}đ\n'
                        'Thời gian: ${DateTime.fromMillisecondsSinceEpoch(receipt['uploadedAt']).toString()}'
                      ),
                    ),
                    if (receipt['imageUrl'] != null)
                      Image.network(
                        receipt['imageUrl'],
                        height: 200,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return SizedBox(
                            height: 200,
                            child: Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const SizedBox(
                            height: 200,
                            child: Center(
                              child: Icon(
                                Icons.error_outline,
                                color: Colors.red,
                                size: 48,
                              ),
                            ),
                          );
                        },
                      ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _verifyPayment(orderId, true),
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('Xác nhận'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _verifyPayment(orderId, false),
                            icon: const Icon(Icons.cancel_outlined),
                            label: const Text('Từ chối'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}