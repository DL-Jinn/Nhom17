import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import '../models/product.dart';

class RtdbService {
  RtdbService._();
  static final RtdbService I = RtdbService._();

  // Nếu bạn đã re-run flutterfire configure và options có databaseURL,
  // dùng: final _db = FirebaseDatabase.instance;
  // Còn nếu chưa, chỉ định tay databaseURL như sau:
  final FirebaseDatabase _db = FirebaseDatabase.instanceFor(
    app: Firebase.app(),
    databaseURL: 'https://baocaocuoikyandroid-default-rtdb.firebaseio.com',
  );

  // Tạm dùng uid cố định để test (thấy rõ trên Console).
  // Khi có Auth, thay bằng FirebaseAuth.instance.currentUser!.uid
  final String _uid = 'demo-user-1';

  /// Ghi giỏ hàng theo trạng thái mới nhất (overwrite)
  Future<void> syncCart(Map<String, dynamic> cartJson) async {
    final ref = _db.ref('carts/$_uid');
    await ref.set({
      'updatedAt': ServerValue.timestamp,
      ...cartJson,
    });
  }

  /// Ghi sự kiện "thêm vào giỏ" & tăng số lượng mặt hàng theo productId (atomic)
  Future<void> addToCartEvent(Product p) async {
    final itemRef = _db.ref('carts/$_uid/items/${p.name}'); // demo: dùng name làm id
    await itemRef.runTransaction((current) {
      final map = (current as Map?)?.map((k, v) => MapEntry(k.toString(), v)) ?? {};
      final qty = (map['qty'] ?? 0) as int;
      return Transaction.success({
        'name': p.name,
        'price': p.price,
        'image': p.image,
        'category': p.category.name,
        'qty': qty + 1,
        'updatedAt': ServerValue.timestamp,
      });
    });

    // cập nhật tổng
    final totalRef = _db.ref('carts/$_uid/summary');
    await totalRef.update({
      'lastItem': p.name,
      'lastUpdated': ServerValue.timestamp,
    });
  }
}
