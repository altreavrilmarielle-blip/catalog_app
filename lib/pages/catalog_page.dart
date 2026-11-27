import 'package:material_ui/material_ui.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import '../widgets/product_title.dart';
import 'product_detail_page.dart';


class CatalogPage extends StatelessWidget {
  const CatalogPage({
    super.key,
    required this.items,
    required this.onToggleTheme,
  });

  final List<Product> items;
  final VoidCallback onToggleTheme;

  void _open(BuildContext context, Product p) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalog'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        final w = constraints.maxWidth;

        if (w < 600) {
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (_, i) => ProductTile(
              product: items[i],
              onTap: () => _open(context, items[i]),
            ),
          );
        }

        // Taller cards when the user enlarges the system font.
        final scale =
        MediaQuery.textScalerOf(context).scale(1.0).clamp(1.0, 2.0);

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: w < 840 ? 2 : 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.8 / scale,
          ),
          itemCount: items.length,
          itemBuilder: (_, i) => ProductCard(
            product: items[i],
            onTap: () => _open(context, items[i]),
          ),
        );
      }),
    );
  }
}