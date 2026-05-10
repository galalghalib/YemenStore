import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/product_model.dart';
import '../../providers/cart_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/sizes.dart';
import '../../core/constants/strings.dart';
import '../../core/widgets/custom_snackbar.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
      appBar: AppBar(
        title: Text(
          product.name,
          style: const TextStyle(fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          // Favorite Button in AppBar
          IconButton(
            onPressed: () {
              favoritesProvider.toggleFavorite(product);
              if (favoritesProvider.isFavorite(product.id)) {
                CustomSnackbar.showSuccess(context, AppStrings.addedToFavorites);
              } else {
                CustomSnackbar.showInfo(context, AppStrings.removedFromFavorites);
              }
            },
            icon: Icon(
              favoritesProvider.isFavorite(product.id)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: favoritesProvider.isFavorite(product.id)
                  ? Colors.red
                  : (isDark ? AppColors.textDark : AppColors.textLight),
              size: 24,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image (Large)
            Container(
              width: double.infinity,
              height: 350,
              color: isDark ? AppColors.surfaceDark : AppColors.backgroundLight,
              child: Image.network(
                product.imageUrl,
                width: double.infinity,
                height: 350,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: double.infinity,
                    height: 350,
                    color: Colors.grey.shade200,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 60,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            // Product Info
            Padding(
              padding: const EdgeInsets.all(AppSizes.spacingLG),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    product.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.textDark : AppColors.textLight,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingSM),
                  // Product Price
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.spacingMD,
                      vertical: AppSizes.spacingSM,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          product.price.toStringAsFixed(0),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          AppStrings.currency,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingLG),
                  // Description Section
                  const Text(
                    'الوصف:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingSM),
                  Text(
                    _getDescription(product.categoryName),
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingLG),
                  // Category Section
                  const Text(
                    'القسم:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingSM),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.spacingMD,
                      vertical: AppSizes.spacingSM,
                    ),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
                      borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                      border: Border.all(
                        color: isDark ? AppColors.borderDark : AppColors.borderLight,
                      ),
                    ),
                    child: Text(
                      product.categoryName,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark ? AppColors.textDark : AppColors.textLight,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingXL),
                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        cartProvider.addToCart(product);
                        CustomSnackbar.showSuccess(context, AppStrings.addedToCart);
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.radiusMD),
                        ),
                      ),
                      child: const Text(
                        AppStrings.addToCart,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDescription(String categoryName) {
    switch (categoryName) {
      case 'إلكترونيات':
        return 'منتج إلكتروني عالي الجودة بتقنية حديثة. يتميز بأداء ممتاز وتصميم أنيق.';
      case 'أزياء':
        return 'قطعة أزياء عصرية مصنوعة من أجود الخامات. تناسب جميع الأوقات والمناسبات.';
      case 'عطور':
        return 'عطر فاخر برائحة تدوم طويلاً. مزيج من العطور الشرقية والغربية الفواحة.';
      case 'أكسسوارات':
        return 'إكسسوار أنيق يضيف لمسة جمالية لإطلالتك. مصنوع بدقة وجودة عالية.';
      case 'رياضة':
        return 'معدات رياضية عالية الجودة. مصممة لتناسب جميع المستويات الرياضية.';
      default:
        return 'منتج مميز بجودة عالية وسعر مناسب. ننصحك بتجربته.';
    }
  }
}