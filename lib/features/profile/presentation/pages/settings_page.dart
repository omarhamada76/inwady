import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _faceIdEnabled = true;
  bool _darkMode = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: AppColors.primary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "الإعدادات",
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 18.sp),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("العامة"),
            _buildSwitchTile("الإشعارات", "تلقي تنبيهات عن مواعيد الجرعات", _notificationsEnabled, (v) => setState(() => _notificationsEnabled = v)),
            _buildSwitchTile("الوضع الليلي", "تغيير مظهر التطبيق", _darkMode, (v) => setState(() => _darkMode = v)),
            SizedBox(height: 32.h),
            _buildSectionHeader("الأمان"),
            _buildSwitchTile("Face ID / البصمة", "تأمين التطبيق ببياناتك الحيوية", _faceIdEnabled, (v) => setState(() => _faceIdEnabled = v)),
            _buildNavigationTile("تغيير كلمة المرور", () {}),
            SizedBox(height: 32.h),
            _buildSectionHeader("عن التطبيق"),
            _buildNavigationTile("سياسة الخصوصية", () {}),
            _buildNavigationTile("شروط الاستخدام", () {}),
            _buildNavigationTile("الإصدار", null, trailingText: "1.0.0"),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Text(
        title,
        style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.05)),
      ),
      child: SwitchListTile(
        title: Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary)),
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildNavigationTile(String title, VoidCallback? onTap, {String? trailingText}) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.05)),
      ),
      child: ListTile(
        title: Text(title, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
        trailing: trailingText != null 
          ? Text(trailingText, style: TextStyle(color: AppColors.textSecondary))
          : Icon(Icons.chevron_left, color: Colors.grey[400]),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      ),
    );
  }
}
