import 'package:flutter/material.dart';
import '../../data/dummy/categories_data.dart';
import '../../data/dummy/products_data.dart';
import '../../core/widgets/product_card.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/sizes.dart';
import '../../core/constants/strings.dart';
import '../../data/models/category_model.dart';
import '../home/home_screen.dart';

class CategoriesScreen extends StatefulWidget {
  final String? initialCategoryId;

  const CategoriesScreen({
    super.key,
    this.initialCategoryId,
  });

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    _selectedCategoryId = widget.initialCategoryId;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categories = dummyCategories;

    // عرض منتجات الفئة المختارة
    if (_selectedCategoryId != null) {
      final category = categories.firstWhere((c) => c.id == _selectedCategoryId);
      final products = dummyProducts.where((p) => p.categoryId == _selectedCategoryId).toList();

      return Scaffold(
        appBar: AppBar(
          title: Text(category.name),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () {
              setState(() {
                _selectedCategoryId = null;
              });
            },
          ),
        ),
        body: Column(
          children: [
            _buildCategoriesBar(categories, isDark),
            const SizedBox(height: 8),
            Expanded(
              child: products.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.inbox, size: 64, color: isDark ? Colors.grey.shade600 : Colors.grey.shade400),
                          const SizedBox(height: 16),
                          Text(AppStrings.noProductsFound),
                        ],
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(AppSizes.spacingMD),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: AppSizes.productCardAspectRatio,
                        crossAxisSpacing: AppSizes.spacingMD,
                        mainAxisSpacing: AppSizes.spacingMD,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: products[index]);
                      },
                    ),
            ),
          ],
        ),
      );
    }

    // عرض جميع الفئات (الصفحة الرئيسية للفئات)
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.categories),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            }
          },
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(AppSizes.spacingLG),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.0,
          crossAxisSpacing: AppSizes.spacingLG,
          mainAxisSpacing: AppSizes.spacingLG,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final productCount = dummyProducts.where((p) => p.categoryId == category.id).length;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryId = category.id;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [AppColors.surfaceDark, AppColors.primary.withOpacity(0.1)]
                      : [AppColors.surfaceLight, AppColors.primary.withOpacity(0.05)],
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
                border: Border.all(color: isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
                    ),
                    child: Icon(_getIconForCategory(category.icon), size: 36, color: AppColors.primary),
                  ),
                  const SizedBox(height: AppSizes.spacingMD),
                  Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.textDark : AppColors.textLight,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingXS),
                  Text(
                    '$productCount منتجات متاح',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesBar(List<Category> categories, bool isDark) {
    return Container(
      height: 85,
      margin: const EdgeInsets.only(top: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.spacingMD),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = _selectedCategoryId == category.id;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategoryId = category.id;
              });
            },
            child: Container(
              width: 70,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              child: Column(
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusLG),
                    ),
                    child: Icon(
                      _getIconForCategory(category.icon),
                      size: 28,
                      color: isSelected ? Colors.white : AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    category.name,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected
                          ? AppColors.primary
                          : (isDark ? AppColors.textDark : AppColors.textLight),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _getIconForCategory(String iconCode) {
    switch (iconCode) {
      case 'electrical_services':
        return Icons.electrical_services;
      case 'checkroom':
        return Icons.checkroom;
      case 'spa':
        return Icons.spa;
      case 'watch':
        return Icons.watch;
      case 'sports_basketball':
        return Icons.sports_basketball;
      default:
        return Icons.category;
    }
  }
}