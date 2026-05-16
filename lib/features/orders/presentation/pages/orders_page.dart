import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import 'order_details_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFF4F8FC), Colors.white],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  Text(
                    "طلباتي",
                    style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                  Text(
                    "تتبع حالة شحنات الأدوية الخاصة بك",
                    style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
                  ),
                  SizedBox(height: 32.h),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.only(bottom: 20.h),
                      children: [
                        _buildOrderCard(
                          context,
                          "مونجارو 5 ملجم",
                          "الطلب #12345",
                          "وصلت اليوم",
                          "مكتمل",
                          Colors.green,
                        ),
                        _buildOrderCard(
                          context,
                          "مونجارو 5 ملجم",
                          "الطلب #12102",
                          "15 مايو 2024",
                          "مكتمل",
                          Colors.green,
                        ),
                        _buildOrderCard(
                          context,
                          "أوزمبيك 1 ملجم",
                          "الطلب #11987",
                          "01 مايو 2024",
                          "مكتمل",
                          Colors.green,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderCard(BuildContext context, String title, String id, String date, String status, Color statusColor) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OrderDetailsPage(
                orderTitle: title,
                orderId: id,
                orderDate: date,
                status: status,
                statusColor: statusColor,
              ),
            ),
          );
        },
        child: GlassCard(
          padding: EdgeInsets.all(20.w),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Icon(LucideIcons.package, color: AppColors.primary, size: 24.sp),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      id,
                      style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      date,
                      style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor, fontSize: 12.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
