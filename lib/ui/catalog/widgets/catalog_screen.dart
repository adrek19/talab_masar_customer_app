import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../data/models/product.dart';
import '../../../l10n/app_localizations.dart';
import '../../shared/widgets/app_drawer.dart';
import 'product_card.dart';

/// الشاشة (View) لا تحتوي منطقاً: تقرأ من [CatalogViewModel] عبر
/// Riverpod وتعرض ما يعيده فقط. أي تغيير في منطق التحميل أو التصفية
/// يبقى داخل الـ ViewModel، فلا تحتاج هذا الملف لتعديل عند تغييره.
class CatalogScreen extends ConsumerWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final viewModel = ref.watch(catalogViewModelProvider);
    final cartCount = ref.watch(cartViewModelProvider.select((vm) => vm.cart.itemCount));

    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.cartTooltip,
            onPressed: () => context.push(AppRoute.cart),
            icon: Badge(
              label: Text('$cartCount'),
              isLabelVisible: cartCount > 0,
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      body: CommandBuilder(
        command: viewModel.load,
        onRetry: viewModel.load.execute,
        builder: (context) {
          final sections = viewModel.sections;
          if (sections.isEmpty) {
            return Center(child: Text(l10n.catalogEmpty));
          }
          return CustomScrollView(
            slivers: [
              for (final section in sections) ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
                  sliver: SliverToBoxAdapter(
                    child: Semantics(
                      header: true,
                      child: Text(
                        section.category?.nameAr ?? l10n.catalogOther,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.navy,
                            ),
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid.builder(
                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      mainAxisExtent: productCardHeight,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemCount: section.products.length,
                    itemBuilder: (context, index) => ProductCard(
                      product: section.products[index],
                      onAdd: (p) =>
                          ref.read(cartRepositoryProvider).addProduct(p),
                    ),
                  ),
                ),
              ],
              // مساحة تحت آخر صنف حتى لا يغطيه زر السلة العائم.
              const SliverPadding(padding: EdgeInsets.only(bottom: 96)),
            ],
          );
        },
      ),
      floatingActionButton: cartCount > 0
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.navy,
              foregroundColor: Colors.white,
              onPressed: () => context.push(AppRoute.cart),
              icon: const Icon(Icons.shopping_cart),
              label: Text('${l10n.cartTooltip} ($cartCount)'),
            )
          : null,
    );
  }
}

typedef OnAddToCart = void Function(Product product);
