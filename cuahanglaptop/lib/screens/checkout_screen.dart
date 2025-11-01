// lib/screens/checkout_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';

import '../models/cart_provider.dart';

enum PaymentMethod { cod, bankTransfer }

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _addressCtl = TextEditingController();
  final _noteCtl = TextEditingController();

  PaymentMethod _method = PaymentMethod.cod;
  bool _placing = false;
  // Removed: payment verification flag

  @override
  void dispose() {
    _nameCtl.dispose();
    _phoneCtl.dispose();
    _addressCtl.dispose();
    _noteCtl.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    if (!_formKey.currentState!.validate()) return;

    final cart = context.read<CartProvider>();
    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Giỏ hàng đang trống')),
      );
      return;
    }

    // Removed: payment verification check

    setState(() => _placing = true);

    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? 'guest';
      final ordersRef = FirebaseDatabase.instance.ref('orders/$uid').push();

      final orderItems = cart.items.map((ci) {
        // CI nên có: product, quantity
        final p = ci.product;
        return {
          'name': p.name,
          'price': p.price,
          'image': p.image,
          'category': p.category.name,
          'quantity': ci.quantity,
          'subtotal': (p.price * ci.quantity),
        };
      }).toList();

      final totalQuantity = cart.items.fold<int>(0, (s, e) => s + e.quantity);
      final totalAmount = cart.totalPrice; // đảm bảo CartProvider có getter này

      final orderData = {
        'createdAt': ServerValue.timestamp,
        'paymentMethod': _method.name, // 'cod' | 'bankTransfer'
        'shipping': {
          'name': _nameCtl.text.trim(),
          'phone': _phoneCtl.text.trim(),
          'address': _addressCtl.text.trim(),
          'note': _noteCtl.text.trim(),
        },
        'summary': {
          'totalItems': totalQuantity,
          'totalAmount': totalAmount,
        },
        'items': orderItems,
        'status': 'pending',
      };

      await ordersRef.set(orderData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đặt hàng thành công!')),
        );
      }

      // Xoá giỏ & quay lại
      cart.clearCart();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Đặt hàng thất bại: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final totalQuantity = cart.items.fold<int>(0, (s, e) => s + e.quantity);
    final totalAmount = cart.totalPrice;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thanh toán', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4A90E2), Color(0xFF7B61FF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Tóm tắt
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Tổng sản phẩm: $totalQuantity'),
                        const SizedBox(height: 6),
                        const Text('Phí vận chuyển: 0đ'),
                      ]),
                      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                        const Text('Tổng số tiền:', style: TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          '${totalAmount.toStringAsFixed(2)} \$',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.redAccent),
                        ),
                      ]),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Hình thức thanh toán
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      RadioListTile<PaymentMethod>(
                        value: PaymentMethod.cod,
                        groupValue: _method,
                        onChanged: (v) => setState(() {
                          _method = v!;
                        }),
                        title: const Text('Thanh toán khi nhận hàng (COD)'),
                      ),
                      RadioListTile<PaymentMethod>(
                        value: PaymentMethod.bankTransfer,
                        groupValue: _method,
                        onChanged: (v) => setState(() {
                          _method = v!;
                        }),
                        title: const Text('Chuyển khoản ngân hàng'),
                      ),

                      if (_method == PaymentMethod.bankTransfer)
                        Container(
                          margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7F9FF),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFDBE4FF)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Quét mã để thanh toán', style: TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  'assets/qr_bank.png',
                                  height: 180,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text('Ngân hàng: VIETCAPITAL BANK'),
                              const Text('Chủ TK: BUI TAN DAT'),
                              const Text('Số TK: 9021144733368'),
                              const Text('Nội dung: Thanh toan LaptopShop + SĐT'),
                              const SizedBox(height: 12),
                              // Removed: payment confirmation button and logic
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Địa chỉ nhận hàng
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameCtl,
                        decoration: const InputDecoration(
                          labelText: 'Họ và tên',
                          prefixIcon: Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Nhập họ tên' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _phoneCtl,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Số điện thoại',
                          prefixIcon: Icon(Icons.phone_iphone),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().length < 9) ? 'SĐT không hợp lệ' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _addressCtl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Địa chỉ nhận hàng',
                          prefixIcon: Icon(Icons.location_on_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.trim().isEmpty) ? 'Nhập địa chỉ' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _noteCtl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: 'Ghi chú (tuỳ chọn)',
                          prefixIcon: Icon(Icons.notes_outlined),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Nút đặt hàng
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.shopping_bag_outlined),
                  label: _placing
                      ? const SizedBox(height: 22, width: 22, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Đặt hàng'),
                  onPressed: _placing ? null : _placeOrder,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
