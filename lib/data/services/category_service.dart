import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/category.dart';

/// طبقة Service خام لجدول categories، بلا منطق عمل (ذلك في Repository).
class CategoryService {
  CategoryService(this._client);

  final SupabaseClient _client;

  Future<List<ProductCategory>> fetchAll() async {
    final rows = await _client.from('categories').select().order('sort_order');
    return rows.map((row) => ProductCategory.fromJson(row)).toList();
  }
}
