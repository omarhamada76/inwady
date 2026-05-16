import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class InjectionSitePage extends StatefulWidget {
  const InjectionSitePage({super.key});

  @override
  State<InjectionSitePage> createState() => _InjectionSitePageState();
}

class _InjectionSitePageState extends State<InjectionSitePage> {
  String? _selectedSiteId = 'thigh_left'; // Recommended preset
  
  final List<Map<String, dynamic>> _sites = [
    {
      'id': 'abdomen_left',
      'name': 'البطن - الجانب الأيسر',
      'absorption': 'سريع جداً (الأفضل للجرعات الاعتيادية)',
      'status': 'resting', // resting, recommended, last_used
      'statusText': 'جاهز للاستخدام',
    },
    {
      'id': 'abdomen_right',
      'name': 'البطن - الجانب الأيمن',
      'absorption': 'سريع جداً (الأفضل للجرعات الاعتيادية)',
      'status': 'last_used',
      'statusText': 'المستخدم الأخير (١٠ مايو)',
    },
    {
      'id': 'thigh_left',
      'name': 'الفخذ - الجانب الأيسر',
      'absorption': 'بطيء (يقلل الأعراض الجانبية مثل الغثيان)',
      'status': 'recommended',
      'statusText': 'موصى به للجرعة القادمة',
    },
    {
      'id': 'thigh_right',
      'name': 'الفخذ - الجانب الأيمن',
      'absorption': 'بطيء (يقلل الأعراض الجانبية مثل الغثيان)',
      'status': 'resting',
      'statusText': 'جاهز للاستخدام',
    },
    {
      'id': 'arm_left',
      'name': 'الذراع الأيسر - الخلفي',
      'absorption': 'متوسط (امتصاص متوازن للجرعة)',
      'status': 'resting',
      'statusText': 'جاهز للاستخدام',
    },
    {
      'id': 'arm_right',
      'name': 'الذراع الأيمن - الخلفي',
      'absorption': 'متوسط (امتصاص متوازن للجرعة)',
      'status': 'resting',
      'statusText': 'جاهز للاستخدام',
    },
  ];

  void _saveSite() {
    final selectedSite = _sites.firstWhere((s) => s['id'] == _selectedSiteId);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("تم تسجيل الحقن في موضع [${selectedSite['name']}] بنجاح"),
        backgroundColor: AppColors.clinicalEmerald,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      body: Stack(
        children: [
          // Premium Ambient aurora background
          Positioned(
            top: -100.h,
            left: -100.w,
            child: Container(
              width: 300.w,
              height: 300.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.coolingBlue.withValues(alpha: 0.1),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildRotationTip(),
                        SizedBox(height: 24.h),
                        _buildVisualBodyMap(),
                        SizedBox(height: 28.h),
                        _buildSiteSelectorList(),
                        SizedBox(height: 32.h),
                        _buildActionButtons(),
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
                "موضع الحقن والتدوير",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              Text(
                "أدخل موضع حقنة جرعتك الحالية بدقة",
                style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRotationTip() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.clinicalMint,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.clinicalEmerald.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.sparkles, color: AppColors.clinicalEmerald, size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "توصية طبية ذكية",
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.clinicalEmerald),
                ),
                SizedBox(height: 2.h),
                Text(
                  "يُنصح باستخدام الفخذ الأيسر للجرعة القادمة لضمان راحة أنسجة البطن وتقليل حدة الغثيان.",
                  style: TextStyle(fontSize: 12.sp, color: AppColors.clinicalEmerald.withValues(alpha: 0.9), height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVisualBodyMap() {
    return GlassCard(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Column(
        children: [
          Text(
            "خريطة الجسم لمواضع الحقن المعتمَدة",
            style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Visual human figure using custom containers and labels
              Container(
                width: 120.w,
                height: 220.h,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(60.r),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.08), width: 1.5),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Human silhouette icon
                    Icon(LucideIcons.user, size: 140.sp, color: AppColors.primary.withValues(alpha: 0.12)),
                    
                    // Left Arm Zone Button
                    Positioned(
                      left: 10.w,
                      top: 60.h,
                      child: _buildBodyMapNode('arm_left'),
                    ),
                    // Right Arm Zone Button
                    Positioned(
                      right: 10.w,
                      top: 60.h,
                      child: _buildBodyMapNode('arm_right'),
                    ),
                    // Abdomen L/R Zone Buttons
                    Positioned(
                      left: 38.w,
                      top: 95.h,
                      child: _buildBodyMapNode('abdomen_left'),
                    ),
                    Positioned(
                      right: 38.w,
                      top: 95.h,
                      child: _buildBodyMapNode('abdomen_right'),
                    ),
                    // Thigh L/R Zone Buttons
                    Positioned(
                      left: 38.w,
                      top: 145.h,
                      child: _buildBodyMapNode('thigh_left'),
                    ),
                    Positioned(
                      right: 38.w,
                      top: 145.h,
                      child: _buildBodyMapNode('thigh_right'),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem("الموصى به", AppColors.clinicalEmerald),
              SizedBox(width: 16.w),
              _buildLegendItem("المستخدم سابقاً", AppColors.warning),
              SizedBox(width: 16.w),
              _buildLegendItem("متاح", AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBodyMapNode(String siteId) {
    final site = _sites.firstWhere((s) => s['id'] == siteId);
    final isSelected = _selectedSiteId == siteId;
    
    Color statusColor = AppColors.primary;
    if (site['status'] == 'recommended') {
      statusColor = AppColors.clinicalEmerald;
    } else if (site['status'] == 'last_used') {
      statusColor = AppColors.warning;
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSiteId = siteId;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(isSelected ? 6.w : 4.w),
        decoration: BoxDecoration(
          color: isSelected ? statusColor : Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: statusColor.withValues(alpha: isSelected ? 0.4 : 0.1),
              blurRadius: isSelected ? 8 : 4,
            ),
          ],
          border: Border.all(color: statusColor, width: 2),
        ),
        child: Icon(
          Icons.circle,
          size: isSelected ? 12.sp : 8.sp,
          color: isSelected ? Colors.white : statusColor,
        ),
      ),
    );
  }

  Widget _buildLegendItem(String title, Color color) {
    return Row(
      children: [
        Container(
          width: 10.w,
          height: 10.w,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6.w),
        Text(
          title,
          style: TextStyle(fontSize: 11.sp, color: AppColors.textSecondary, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildSiteSelectorList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "اختر تفصيلياً موضع الحقن",
          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
        ),
        SizedBox(height: 12.h),
        ..._sites.map((site) {
          final isSelected = _selectedSiteId == site['id'];
          Color accentColor = AppColors.primary;
          if (site['status'] == 'recommended') {
            accentColor = AppColors.clinicalEmerald;
          } else if (site['status'] == 'last_used') {
            accentColor = AppColors.warning;
          }

          return Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: InkWell(
              onTap: () {
                setState(() {
                  _selectedSiteId = site['id'];
                });
              },
              borderRadius: BorderRadius.circular(20.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: isSelected ? accentColor : AppColors.primary.withValues(alpha: 0.05),
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: [
                    if (isSelected)
                      BoxShadow(
                        color: accentColor.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: accentColor.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        site['id'].contains('abdomen') ? LucideIcons.circle : LucideIcons.activity,
                        color: accentColor,
                        size: 18.sp,
                      ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                site['name'],
                                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                              ),
                              SizedBox(width: 8.w),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                                decoration: BoxDecoration(
                                  color: accentColor.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(6.r),
                                ),
                                child: Text(
                                  site['statusText'],
                                  style: TextStyle(fontSize: 9.sp, fontWeight: FontWeight.bold, color: accentColor),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            site['absorption'],
                            style: TextStyle(fontSize: 11.sp, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Radio<String>(
                      value: site['id'],
                      groupValue: _selectedSiteId,
                      activeColor: accentColor,
                      onChanged: (v) {
                        setState(() {
                          _selectedSiteId = v;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildActionButtons() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: _selectedSiteId == null ? null : _saveSite,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          elevation: 0,
        ),
        child: Text(
          "حفظ الموضع وتأكيد الحقن",
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
