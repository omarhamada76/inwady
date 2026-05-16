import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class PharmacyOffersPage extends StatelessWidget {
  const PharmacyOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFeaturedOffer(),
                  SizedBox(height: 32.h),
                  _buildSectionTitle("عروض حصرية لك"),
                  SizedBox(height: 16.h),
                  _buildOffersGrid(),
                  SizedBox(height: 32.h),
                  _buildSectionTitle("حسب الفئة"),
                  SizedBox(height: 16.h),
                  _buildCategoriesList(),
                  SizedBox(height: 32.h),
                  _buildFlashDeals(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120.h,
      floating: false,
      pinned: true,
      elevation: 0,
      backgroundColor: const Color(0xFFF4F8FC),
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.chevron_left_rounded, color: AppColors.primary, size: 28.sp),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                SizedBox(width: 16.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "عروض الصيدلية",
                      style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                    Text(
                      "وفر أكثر على مستلزماتك الصحية",
                      style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedOffer() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(32.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32.r),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -20,
              child: Icon(LucideIcons.percent, size: 150.sp, color: Colors.white.withValues(alpha: 0.1)),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      "عرض خاص",
                      style: TextStyle(color: Colors.white, fontSize: 12.sp, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "خصم ٥٠٪ على جميع\nالفيتامينات والمكملات",
                    style: TextStyle(color: Colors.white, fontSize: 22.sp, fontWeight: FontWeight.w900, height: 1.2),
                  ),
                  SizedBox(height: 16.h),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF6366F1),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      elevation: 0,
                    ),
                    child: const Text("تسوق الآن", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        Text(
          "عرض الكل",
          style: TextStyle(fontSize: 14.sp, color: AppColors.primary, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildOffersGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        final products = [
          {'name': 'فيتامين سي ١٠٠٠', 'brand': 'Solgar', 'price': '٨٥', 'oldPrice': '١٢٠'},
          {'name': 'أوميغا ٣ زيت سمك', 'brand': 'Nordic', 'price': '١٥٠', 'oldPrice': '١٩٠'},
          {'name': 'كولاجين بودرة', 'brand': 'Vital', 'price': '٢١٠', 'oldPrice': '٢٨٠'},
          {'name': 'بروتين مصل اللبن', 'brand': 'ON', 'price': '٣٤٠', 'oldPrice': '٤١٠'},
        ];
        final p = products[index];
        return _buildProductCard(p['name']!, p['brand']!, p['price']!, p['oldPrice']!);
      },
    );
  }

  Widget _buildProductCard(String name, String brand, String price, String oldPrice) {
    return GlassCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
              ),
              child: Icon(LucideIcons.package, color: AppColors.primary, size: 40.sp),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(brand, style: TextStyle(color: AppColors.textSecondary, fontSize: 10.sp)),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 14.sp, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Text("$price ر.س", style: TextStyle(color: AppColors.primary, fontSize: 14.sp, fontWeight: FontWeight.w900)),
                    SizedBox(width: 8.w),
                    Text(
                      "$oldPrice ر.س",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10.sp,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    final categories = [
      {'name': 'فيتامينات', 'icon': LucideIcons.pill},
      {'name': 'عناية بالبشرة', 'icon': LucideIcons.sparkles},
      {'name': 'مستلزمات طبية', 'icon': LucideIcons.stethoscope},
      {'name': 'بروتينات', 'icon': LucideIcons.activity},
    ];
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return Container(
            width: 80.w,
            margin: EdgeInsets.only(left: 16.w),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
                    ],
                  ),
                  child: Icon(cat['icon'] as IconData, color: AppColors.primary, size: 24.sp),
                ),
                SizedBox(height: 8.h),
                Text(
                  cat['name'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFlashDeals() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE4E6),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "عروض فلاش!",
                  style: TextStyle(color: const Color(0xFFBE123C), fontSize: 18.sp, fontWeight: FontWeight.w900),
                ),
                Text(
                  "ينتهي العرض خلال ساعتين",
                  style: TextStyle(color: const Color(0xFFBE123C).withValues(alpha: 0.7), fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: const Color(0xFFBE123C),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: const Text(
              "٠١:٥٩:٥٩",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }
}
