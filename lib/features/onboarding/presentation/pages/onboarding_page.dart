import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../bloc/onboarding_bloc.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/theme/app_colors.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OnboardingBloc(),
      child: Scaffold(
        body: Stack(
          children: [
            // Background Gradient
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF4F8FC),
                    Colors.white,
                  ],
                ),
              ),
            ),
            
            // Abstract Shapes for Premium Feel
            Positioned(
              top: -100.h,
              right: -100.w,
              child: Container(
                width: 300.w,
                height: 300.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: 0.05),
                ),
              ),
            ),

            BlocConsumer<OnboardingBloc, OnboardingState>(
              listener: (context, state) {
                if (state.isCompleted) {
                  SharedPreferences.getInstance().then((prefs) {
                    prefs.setBool('onboarding_completed', true);
                  });
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                }
                if (state.currentPage != _pageController.page?.toInt()) {
                  _pageController.animateToPage(
                    state.currentPage,
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  children: [
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (page) {
                          // Update bloc state if needed
                        },
                        physics: const NeverScrollableScrollPhysics(),
                        children: [
                          _buildStep1(),
                          _buildStep2(),
                          _buildStep3(),
                        ],
                      ),
                    ),
                    
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (index) => _buildIndicator(index, state.currentPage)),
                          ),
                          SizedBox(height: 32.h),
                          CustomButton(
                            text: state.currentPage == 2 ? "ابدأ الآن" : "التالي",
                            onPressed: () {
                              context.read<OnboardingBloc>().add(NextPageEvent());
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(int index, int currentPage) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      height: 8.h,
      width: currentPage == index ? 24.w : 8.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        color: currentPage == index ? AppColors.primary : AppColors.primary.withValues(alpha: 0.2),
      ),
    );
  }

  Widget _buildStep1() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 300.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(32.r),
              ),
              child: const Center(
                child: Icon(Icons.auto_awesome, size: 80, color: AppColors.primary), // Placeholder
              ),
            ),
            SizedBox(height: 48.h),
            Text(
              "ابدأ رحلتك الصحية معنا",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "تحويل حياتك يبدأ بخطوة واحدة. نحن هنا لندعمك في كل مرحلة من مراحل رحلتك نحو وزن مثالي وحياة أفضل.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textSecondary,
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep2() {
    return Padding(
      padding: EdgeInsets.all(24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildFeatureItem(Icons.notifications_active, "تذكيرات ذكية", "لا تفوت جرعة أبداً مع نظام التذكيرات المتطور."),
          SizedBox(height: 24.h),
          _buildFeatureItem(Icons.chat_bubble, "دعم الصيدلي", "تحدث مباشرة مع فريقنا من الصيادلة المختصين."),
          SizedBox(height: 24.h),
          _buildFeatureItem(Icons.insights, "تتبع التقدم", "شاهد نتائج التزامك من خلال رسوم بيانية تفصيلية."),
        ],
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String desc) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
                ),
                Text(
                  desc,
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep3() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(32.w),
              decoration: BoxDecoration(
                color: const Color(0xFFE7F3FF),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.verified_user_rounded, size: 64.sp, color: AppColors.primary),
            ),
            SizedBox(height: 32.h),
            Text(
              "الأذونات والدعم",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
            ),
            SizedBox(height: 16.h),
            Text(
              "للحصول على أفضل تجربة، نوصي بتفعيل التنبيهات والتواصل عبر واتساب لمتابعة الصيدلي.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 16.sp, height: 1.5),
            ),
            SizedBox(height: 48.h),
            _buildPermissionToggle("تفعيل التنبيهات", true),
            SizedBox(height: 16.h),
            _buildPermissionToggle("دعم واتساب المباشر", true),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionToggle(String title, bool value) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
          ),
          const Spacer(),
          Switch.adaptive(
            value: value,
            onChanged: (v) {},
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
