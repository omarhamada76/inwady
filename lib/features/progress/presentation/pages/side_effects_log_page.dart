import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';

class SideEffectsLogPage extends StatefulWidget {
  const SideEffectsLogPage({super.key});

  @override
  State<SideEffectsLogPage> createState() => _SideEffectsLogPageState();
}

class _SideEffectsLogPageState extends State<SideEffectsLogPage> {
  // Severity ratings for typical GLP-1 side effects (0 = None, 10 = Extreme)
  double _nausea = 3.0;
  double _fatigue = 2.0;
  double _acidReflux = 0.0;
  double _constipation = 4.0;
  double _headache = 1.0;

  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _saveLog() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(LucideIcons.checkCircle2, color: Colors.white),
            SizedBox(width: 12),
            Text("تم تسجيل الأعراض وتحديث ملف المتابعة الطبي"),
          ],
        ),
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
          // Premium Ambient background
          Positioned(
            top: -120.h,
            right: -100.w,
            child: Container(
              width: 320.w,
              height: 320.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.08),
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
                        _buildClinicalDisclaimer(),
                        SizedBox(height: 24.h),
                        _buildSymptomSliders(),
                        SizedBox(height: 24.h),
                        _buildNotesField(),
                        SizedBox(height: 32.h),
                        _buildSaveButton(),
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
                "تسجيل الأعراض الجانبية",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              Text(
                "رصد أسبوعي لتأثير الجرعة على جسمك",
                style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClinicalDisclaimer() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.coolingIce,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.coolingBlue.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          Icon(LucideIcons.shieldAlert, color: AppColors.coolingText, size: 24.sp),
          SizedBox(width: 16.w),
          Expanded(
            child: Text(
              "يساعد تسجيل أعراضك الصيدلي والعيادة المختصة على تعديل برنامجك الغذائي ومراجعة تطور تصعيد الجرعة لضمان سلامتك.",
              style: TextStyle(fontSize: 12.sp, color: AppColors.coolingText, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSymptomSliders() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "مؤشرات الأعراض الشائعة للحقن",
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          SizedBox(height: 20.h),
          
          _buildSymptomSliderItem("الغثيان (Nausea)", _nausea, (v) => setState(() => _nausea = v)),
          _buildSymptomSliderItem("الخمول العام (Fatigue)", _fatigue, (v) => setState(() => _fatigue = v)),
          _buildSymptomSliderItem("الحموضة / الارتجاع (Acid Reflux)", _acidReflux, (v) => setState(() => _acidReflux = v)),
          _buildSymptomSliderItem("الإمساك (Constipation)", _constipation, (v) => setState(() => _constipation = v)),
          _buildSymptomSliderItem("الصداع (Headache)", _headache, (v) => setState(() => _headache = v)),
        ],
      ),
    );
  }

  Widget _buildSymptomSliderItem(String title, double currentValue, ValueChanged<double> onChanged) {
    // Generate text description of severity
    String severityLabel = "لا يوجد";
    Color severityColor = Colors.grey;
    if (currentValue > 0 && currentValue <= 3) {
      severityLabel = "خفيف";
      severityColor = AppColors.success;
    } else if (currentValue > 3 && currentValue <= 7) {
      severityLabel = "متوسط";
      severityColor = AppColors.warning;
    } else if (currentValue > 7) {
      severityLabel = "شديد";
      severityColor = AppColors.error;
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: severityColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  "$severityLabel (${currentValue.toInt()}/١٠)",
                  style: TextStyle(color: severityColor, fontSize: 11.sp, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: severityColor,
              inactiveTrackColor: Colors.grey[200],
              thumbColor: severityColor,
              overlayColor: severityColor.withValues(alpha: 0.1),
              trackHeight: 6.h,
              thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.w),
            ),
            child: Slider(
              value: currentValue,
              min: 0,
              max: 10,
              divisions: 10,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotesField() {
    return GlassCard(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.fileText, color: AppColors.primary, size: 18.sp),
              SizedBox(width: 8.w),
              Text(
                "ملاحظات إضافية للصيدلي المختص",
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          TextField(
            controller: _notesController,
            maxLines: 3,
            textDirection: TextDirection.rtl,
            decoration: InputDecoration(
              hintText: "مثال: يزداد الغثيان خفة بعد شرب كميات كافية من الماء أو في اليوم التالي للحقن مباشرة...",
              hintStyle: TextStyle(fontSize: 12.sp, color: Colors.grey[400]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16.r),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
              filled: true,
              fillColor: Colors.grey[50]!.withValues(alpha: 0.5),
              contentPadding: EdgeInsets.all(16.w),
            ),
            style: TextStyle(fontSize: 13.sp, color: AppColors.textPrimary),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: _saveLog,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
          elevation: 0,
        ),
        child: Text(
          "حفظ وتحديث الملف الطبي",
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
