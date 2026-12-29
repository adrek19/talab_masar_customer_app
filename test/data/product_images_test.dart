import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:talab_masar/data/repositories/demo_data.dart';

void main() {
  test('لكل صنف صورة مرفقة باسم رمزه', () {
    for (final product in demoProducts) {
      final path = 'assets/images/products/${product.sku.toLowerCase()}.png';
      expect(File(path).existsSync(), isTrue, reason: path);
    }
  });
}
