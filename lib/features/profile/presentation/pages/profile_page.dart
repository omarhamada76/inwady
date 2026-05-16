import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import '../../../auth/presentation/pages/login_page.dart';
import './transformation_gallery_page.dart';
import './edit_profile_page.dart';
import './payment_methods_page.dart';
import './settings_page.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:inwady/features/progress/presentation/pages/progress_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('onboarding_completed');
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  Future<void> _launchWhatsApp() async {
    final whatsappUrl = Uri.parse("https://wa.me/966500000000"); // Placeholder number
    if (await canLaunchUrl(whatsappUrl)) {
      await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
    }
  }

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
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  _buildProfileHeader(),
                  SizedBox(height: 32.h),
                  _buildStatsGrid(context),
                  SizedBox(height: 32.h),
                  _buildMenuSection(context),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Column(
      children: [
            GestureDetector(
              onTap: () {
                // Placeholder for image picker
              },
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 120.w,
                    height: 120.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          blurRadius: 20,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(60.r),
                      child: Image.network(
                        "https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=400&auto=format&fit=crop&q=60",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(LucideIcons.camera, color: Colors.white, size: 16.sp),
                  ),
                ],
              ),
            ),
        SizedBox(height: 16.h),
        Text(
          "عمر محمود",
          style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
        ),
        Text(
          "عضو نشط منذ 3 أشهر",
          style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildStatItem(context, "الوزن الحالي", "82.5", "كجم")),
        SizedBox(width: 16.w),
        Expanded(child: _buildStatItem(context, "الهدف", "75.0", "كجم")),
        SizedBox(width: 16.w),
        Expanded(child: _buildStatItem(context, "BMI", "24.1", "")),
      ],
    );
  }

  Widget _buildStatItem(BuildContext context, String label, String value, String unit) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressPage())),
      child: GlassCard(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Text(label, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp)),
            SizedBox(height: 4.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(value, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
                if (unit.isNotEmpty) ...[
                  SizedBox(width: 2.w),
                  Text(unit, style: TextStyle(fontSize: 10.sp, color: AppColors.textSecondary)),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    return Column(
      children: [
        _buildMenuItem(LucideIcons.user, "تعديل الملف الشخصي", () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const EditProfilePage()));
        }),
        _buildMenuItem(LucideIcons.image, "معرض التحولات", () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const TransformationGalleryPage()));
        }),
        _buildMenuItem(LucideIcons.creditCard, "طرق الدفع", () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentMethodsPage()));
        }),
        _buildMenuItem(LucideIcons.settings, "الإعدادات", () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage()));
        }),
        _buildMenuItem(LucideIcons.helpCircle, "مركز المساعدة", _launchWhatsApp),
        SizedBox(height: 24.h),
        _buildMenuItem(LucideIcons.logOut, "تسجيل الخروج", () => _logout(context), isDestructive: true),
      ],
    );
  }

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.05)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: (isDestructive ? Colors.red : AppColors.primary).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(icon, color: isDestructive ? Colors.red : AppColors.primary, size: 20.sp),
              ),
              SizedBox(width: 16.w),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: isDestructive ? Colors.red : AppColors.textPrimary,
                ),
              ),
              const Spacer(),
              Icon(LucideIcons.chevronLeft, size: 18.sp, color: Colors.grey.withValues(alpha: 0.5)),
            ],
          ),
        ),
      ),
    );
  }
}
