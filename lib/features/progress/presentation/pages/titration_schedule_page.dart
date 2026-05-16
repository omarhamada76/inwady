import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class TitrationSchedulePage extends StatefulWidget {
  const TitrationSchedulePage({super.key});

  @override
  State<TitrationSchedulePage> createState() => _TitrationSchedulePageState();
}

class _TitrationSchedulePageState extends State<TitrationSchedulePage> {
  // Selectable drug presets: 'mounjaro' or 'ozempic'
  String _selectedDrug = 'mounjaro';

  // Prescription steps for Mounjaro (weekly injection)
  final List<Map<String, dynamic>> _mounjaroSteps = [
    {
      'dose': '٢.٥ ملجم',
      'weeks': 'الأسابيع ١ - ٤',
      'purpose': 'مرحلة بدء وتهيئة الجسم (Initiation)',
      'status': 'completed', // completed, active, locked
      'desc': 'تقليل الحساسية المبدئية للجهاز الهضمي وتدريب مستقبلات الهرمون.',
    },
    {
      'dose': '٥ ملجم',
      'weeks': 'الأسابيع ٥ - ٨',
      'purpose': 'الجرعة النشطة الأولى (Active Step)',
      'status': 'active',
      'desc': 'الجرعة الحالية - تبدأ عملية خسارة الوزن الفعلية بمعدلات مستقرة.',
    },
    {
      'dose': '٧.٥ ملجم',
      'weeks': 'الأسابيع ٩ - ١٢',
      'purpose': 'التصعيد والتسريع (Escalation)',
      'status': 'locked',
      'desc': 'زيادة كبح الشهية وتسريع حرق الدهون عند استقرار قراءات الوزن.',
    },
    {
      'dose': '١٠ ملجم',
      'weeks': 'الأسابيع ١٣ - ١٦',
      'purpose': 'جرعة المحافظة العلاجية (Therapeutic Maintenance)',
      'status': 'locked',
      'desc': 'جرعة الدعم طويلة الأمد للمحافظة على معدل كتلة الجسم المستهدف.',
    },
  ];

  // Prescription steps for Ozempic
  final List<Map<String, dynamic>> _ozempicSteps = [
    {
      'dose': '٠.٢٥ ملجم',
      'weeks': 'الأسابيع ١ - ٤',
      'purpose': 'تهيئة الجهاز الهضمي وبدء التكيف',
      'status': 'completed',
      'desc': 'المستوى الأساسي لبناء هرمون GLP-1 في مجرى الدم.',
    },
    {
      'dose': '٠.٥ ملجم',
      'weeks': 'الأسابيع ٥ - ٨',
      'purpose': 'الجرعة العلاجية الأولى',
      'status': 'active',
      'desc': 'تحفيز حرق السعرات بشكل معتدل وتنشيط إفراز الأنسولين الطبيعي.',
    },
    {
      'dose': '١.٠ ملجم',
      'weeks': 'الأسابيع ٩ - ١٢',
      'purpose': 'جرعة التحكم الفعالة والقصوى',
      'status': 'locked',
      'desc': 'الجرعة الأقوى للوصول لأقصى فائدة في خسارة الوزن للأوزان المتوسطة.',
    },
    {
      'dose': '٢.٠ ملجم',
      'weeks': 'الأسابيع ١٣+',
      'purpose': 'جرعة الثبات والمحافظة القصوى',
      'status': 'locked',
      'desc': 'المستوى النهائي لتجنب عودة الوزن الزائد وتأكيد النتائج.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final activeSteps = _selectedDrug == 'mounjaro' ? _mounjaroSteps : _ozempicSteps;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      body: Stack(
        children: [
          // Aurora ambient glow
          Positioned(
            top: -100.h,
            left: -80.w,
            child: Container(
              width: 280.w,
              height: 280.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.clinicalEmerald.withValues(alpha: 0.08),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                _buildDrugSelector(),
                SizedBox(height: 16.h),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTitrationInfo(),
                        SizedBox(height: 28.h),
                        Text(
                          "خطة التصعيد التراكمية",
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                        ),
                        SizedBox(height: 16.h),
                        _buildTimeline(activeSteps),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "جدول الجرعات الذكي",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              Text(
                "تتبع جدول تدرج وتصعيد جرعة علاجك",
                style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDrugSelector() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Container(
        padding: EdgeInsets.all(6.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.05)),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildSelectorTab(
                label: "مونجارو (Mounjaro)",
                isSelected: _selectedDrug == 'mounjaro',
                onTap: () => setState(() => _selectedDrug = 'mounjaro'),
              ),
            ),
            Expanded(
              child: _buildSelectorTab(
                label: "أوزمبيك (Ozempic)",
                isSelected: _selectedDrug == 'ozempic',
                onTap: () => setState(() => _selectedDrug = 'ozempic'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectorTab({required String label, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(vertical: 12.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTitrationInfo() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.clinicalMint,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.clinicalEmerald.withValues(alpha: 0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.activity, color: AppColors.clinicalEmerald, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                "ما هي خطة تصعيد الجرعات؟",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.clinicalEmerald),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            "تبدأ رحلتك بجرعات تمهيدية صغيرة لبناء تكيف كامل للجهاز الهضمي مع العلاج وتلافي الصدمة المعوية. يتم تصعيد الجرعة أسبوعياً كل ٤ أسابيع بتوجيه الطبيب عند استقرار مفعول النزول والشهية.",
            style: TextStyle(fontSize: 12.sp, color: AppColors.clinicalEmerald.withValues(alpha: 0.9), height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeline(List<Map<String, dynamic>> steps) {
    return GlassCard(
      padding: EdgeInsets.symmetric(vertical: 24.h, horizontal: 20.w),
      child: Column(
        children: List.generate(steps.length, (index) {
          final step = steps[index];
          final isCompleted = step['status'] == 'completed';
          final isActive = step['status'] == 'active';
          final isLast = index == steps.length - 1;

          Color accentColor = Colors.grey[300]!;
          if (isCompleted) {
            accentColor = AppColors.clinicalEmerald;
          } else if (isActive) {
            accentColor = AppColors.primary;
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Vertical timeline line & indicator nodes
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 28.w,
                    height: 28.w,
                    decoration: BoxDecoration(
                      color: isActive ? AppColors.primary : (isCompleted ? AppColors.clinicalMint : Colors.grey[100]),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isActive ? AppColors.primary : (isCompleted ? AppColors.clinicalEmerald : Colors.grey[300]!),
                        width: 2,
                      ),
                      boxShadow: isActive
                          ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 10)]
                          : null,
                    ),
                    child: Center(
                      child: isCompleted
                          ? Icon(Icons.check, color: AppColors.clinicalEmerald, size: 14.sp)
                          : (isActive
                              ? Container(
                                  width: 8.w,
                                  height: 8.w,
                                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                )
                              : Text(
                                  "${index + 1}",
                                  style: TextStyle(fontSize: 11.sp, color: Colors.grey[400], fontWeight: FontWeight.bold),
                                )),
                    ),
                  ),
                  if (!isLast)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 2.w,
                      height: 90.h,
                      color: isCompleted ? AppColors.clinicalEmerald : Colors.grey[200],
                    ),
                ],
              ),
              SizedBox(width: 16.w),
              // Step info card
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 20.h),
                  child: Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.white : Colors.grey[50]!.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: isActive ? AppColors.primary.withValues(alpha: 0.15) : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              step['dose'],
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: isActive ? AppColors.primary : (isCompleted ? AppColors.textPrimary : Colors.grey[500]),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: accentColor.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                step['weeks'],
                                style: TextStyle(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.bold,
                                  color: isActive ? AppColors.primary : (isCompleted ? AppColors.clinicalEmerald : Colors.grey[400]),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          step['purpose'],
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.bold,
                            color: isActive ? AppColors.textPrimary : (isCompleted ? AppColors.textPrimary : Colors.grey[400]),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          step['desc'],
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: isActive ? AppColors.textSecondary : Colors.grey[400],
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
