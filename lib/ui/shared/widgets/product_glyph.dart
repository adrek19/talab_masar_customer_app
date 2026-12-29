import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/product.dart';

/// أيقونة ولون للصنف الذي لا صورة له بعد، حسب بادئة رمزه (CEM, STL, PVC...).
class ProductGlyph {
  const ProductGlyph(this.icon, this.background);

  factory ProductGlyph.of(Product product) =>
      switch (product.sku.split('-').first.toUpperCase()) {
        'CEM' => ProductGlyph(Icons.inventory_2_outlined, Colors.brown.shade200),
        'STL' => const ProductGlyph(Icons.view_week_outlined, Color(0xFFB0B7C3)),
        'PVC' => ProductGlyph(Icons.plumbing_outlined, Colors.blueGrey.shade200),
        'MIX' => ProductGlyph(Icons.water_drop_outlined, Colors.lightBlue.shade200),
        'TIL' => ProductGlyph(Icons.grid_on_outlined, Colors.amber.shade200),
        'PNT' => ProductGlyph(Icons.format_paint_outlined, Colors.deepOrange.shade200),
        'CBL' => ProductGlyph(Icons.cable_outlined, Colors.yellow.shade700),
        'SRV' => ProductGlyph(Icons.handyman_outlined, AppColors.navy.withValues(alpha: 0.25)),
        _ => ProductGlyph(Icons.inventory_2_outlined, Colors.grey.shade300),
      };

  final IconData icon;
  final Color background;
}
