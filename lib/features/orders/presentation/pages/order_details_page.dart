import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class OrderDetailsPage extends StatelessWidget {
  final String orderTitle;
  final String orderId;
  final String orderDate;
  final String status;
  final Color statusColor;

  const OrderDetailsPage({
    super.key,
    required this.orderTitle,
    required this.orderId,
    required this.orderDate,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildStatusCard(),
                    SizedBox(height: 24.h),
                    _buildItemsCard(),
                    SizedBox(height: 24.h),
                    _buildColdChainCard(),
                    SizedBox(height: 24.h),
                    _buildDeliveryCard(),
                    SizedBox(height: 24.h),
                    _buildSummaryCard(),
                    SizedBox(height: 32.h),
                    _buildSupportButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.chevron_left_rounded, color: AppColors.primary, size: 28.sp),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          SizedBox(width: 16.w),
          Text(
            "تفاصيل الطلب",
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    orderId,
                    style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    orderDate,
                    style: TextStyle(fontSize: 16.sp, color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor, fontSize: 14.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          const Divider(),
          SizedBox(height: 24.h),
          _buildTimelineItem("تم تأكيد الطلب", "١٥ مايو ٢٠٢٤، ١٠:٣٠ ص", true),
          _buildTimelineItem("جاري التجهيز", "١٥ مايو ٢٠٢٤، ٠٢:١٥ م", true),
          _buildTimelineItem("خرج للتوصيل", "١٦ مايو ٢٠٢٤، ٠٩:٠٠ ص", true),
          _buildTimelineItem("تم التوصيل", "١٦ مايو ٢٠٢٤، ١١:٤٥ ص", true, isLast: true),
        ],
      ),
    );
  }

  Widget _buildTimelineItem(String title, String time, bool isCompleted, {bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: isCompleted ? AppColors.primary : Colors.grey[200],
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: isCompleted ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8)] : null,
              ),
              child: isCompleted ? Icon(Icons.check, color: Colors.white, size: 12.sp) : null,
            ),
            if (!isLast)
              Container(
                width: 2.w,
                height: 40.h,
                color: isCompleted ? AppColors.primary : Colors.grey[200],
              ),
          ],
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: isCompleted ? AppColors.textPrimary : Colors.grey[400],
                ),
              ),
              Text(
                time,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: isCompleted ? AppColors.textSecondary : Colors.grey[300],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildItemsCard() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "الأصناف",
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          SizedBox(height: 16.h),
          Row(
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(LucideIcons.pill, color: AppColors.primary, size: 28.sp),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      orderTitle,
                      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    Text(
                      "٤ أقلام حقن • ٥ ملجم",
                      style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              Text(
                "١,٤٩٩ ر.س",
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryCard() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.mapPin, color: AppColors.primary, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                "عنوان التوصيل",
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            "حي الياسمين، طريق الملك عبدالعزيز\nالرياض، المملكة العربية السعودية",
            style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        children: [
          _buildSummaryRow("المجموع الفرعي", "١,٤٩٩ ر.س"),
          _buildSummaryRow("رسوم التوصيل", "٠ ر.س"),
          const Divider(),
          _buildSummaryRow("الإجمالي", "١,٤٩٩ ر.س", isTotal: true),
          SizedBox(height: 16.h),
          Row(
            children: [
              Icon(LucideIcons.creditCard, color: AppColors.textSecondary, size: 16.sp),
              SizedBox(width: 8.w),
              Text(
                "بطاقة مدى (منتهي بـ ٤٣٢١)",
                style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 16.sp : 14.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              color: isTotal ? AppColors.textPrimary : AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18.sp : 14.sp,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.bold,
              color: isTotal ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupportButton() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.helpCircle, color: AppColors.primary, size: 20.sp),
          SizedBox(width: 8.w),
          Text(
            "تحتاج مساعدة بخصوص هذا الطلب؟",
            style: TextStyle(color: AppColors.primary, fontSize: 14.sp, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildColdChainCard() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: const BoxDecoration(
                  color: AppColors.coolingIce,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.ac_unit_rounded, color: AppColors.coolingText, size: 20.sp),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "مراقبة الشحن المبرد",
                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                  ),
                  Text(
                    "حالة تبريد الدواء النشطة (٢°م - ٨°م)",
                    style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.clinicalMint,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  "آمن وفعال",
                  style: TextStyle(color: AppColors.clinicalEmerald, fontSize: 11.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.coolingIce, Colors.white],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: AppColors.coolingBlue.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "درجة الحرارة الحالية",
                        style: TextStyle(fontSize: 12.sp, color: AppColors.coolingText, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            "٤.٥°",
                            style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.w900, color: AppColors.coolingText),
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            "مئوية",
                            style: TextStyle(fontSize: 14.sp, color: AppColors.coolingText, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1.w,
                  height: 60.h,
                  color: AppColors.coolingBlue.withValues(alpha: 0.2),
                ),
                SizedBox(width: 20.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "حالة الصندوق الذكي",
                        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(LucideIcons.shieldCheck, color: AppColors.clinicalEmerald, size: 16.sp),
                          SizedBox(width: 6.w),
                          Text(
                            "محمي بالكامل",
                            style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Row(
                        children: [
                          Icon(LucideIcons.batteryCharging, color: AppColors.clinicalEmerald, size: 16.sp),
                          SizedBox(width: 6.w),
                          Text(
                            "البطارية: ٩٤٪",
                            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            "سجل حرارة الرحلة (تحديث مباشر)",
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          SizedBox(height: 12.h),
          _buildTemperatureLogItem("١١:٤٥ ص (عند التوصيل)", "٤.٥°م", "مستقر", true),
          _buildTemperatureLogItem("١٠:٣٠ ص (أثناء الترانزيت)", "٤.٣°م", "مستقر", false),
          _buildTemperatureLogItem("٠٩:٠٠ ص (عند الخروج للتوصيل)", "٤.١°م", "مستقر", false, isLast: true),
        ],
      ),
    );
  }

  Widget _buildTemperatureLogItem(String time, String temp, String status, bool isActive, {bool isLast = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 8.h),
      child: Row(
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: BoxDecoration(
              color: isActive ? AppColors.coolingBlue : Colors.grey[300],
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 12.w),
          Text(
            time,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
          const Spacer(),
          Text(
            temp,
            style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.bold, color: AppColors.coolingText),
          ),
          SizedBox(width: 12.w),
          Text(
            status,
            style: TextStyle(fontSize: 12.sp, color: AppColors.clinicalEmerald, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
