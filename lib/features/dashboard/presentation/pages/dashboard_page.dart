import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../bloc/dashboard_bloc.dart';
import 'package:inwady/features/progress/presentation/pages/progress_page.dart';
import 'package:inwady/features/reminders/presentation/pages/reminders_page.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/bento_card.dart';
import '../../../../core/widgets/animated_column.dart';
import '../widgets/modern_progress_card.dart';
import '../../../../features/pharmacy/presentation/pages/pharmacy_offers_page.dart';
import '../../../pharmacy/presentation/widgets/pharmacy_offers_drawer.dart';
import 'injection_site_page.dart';
import 'package:inwady/features/progress/presentation/pages/titration_schedule_page.dart';
import 'package:url_launcher/url_launcher.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with SingleTickerProviderStateMixin {
  late AnimationController _auroraController;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _auroraController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _auroraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DashboardBloc()..add(LoadDashboardEvent()),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xFFF8F9FB),
        endDrawer: const PharmacyOffersDrawer(),
        body: Stack(
          children: [
            _buildMorphingBackground(),
            SafeArea(
              child: BlocBuilder<DashboardBloc, DashboardState>(
                builder: (context, state) {
                  if (state is DashboardLoading) {
                    return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                  }
                  
                  if (state is DashboardLoaded) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(20.w, 10.h, 20.w, 100.h),
                      child: AnimatedColumn(
                        children: [
                          _buildHeader(state),
                          sPoint(height: 24.h),
                          _buildRefillBanner(context),
                          sPoint(height: 32.h),
                          ModernProgressCard(
                            progress: state.progressPercentage,
                            title: "خسارة الوزن",
                            subtitle: "أسبوع ${((100 - state.currentWeight) / 0.5).toInt()}",
                            badgeText: "خطة نشطة",
                            onAction: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const ProgressPage()),
                              );
                            },
                          ),
                          sPoint(height: 32.h),
                          _buildClinicalBento(context),
                          sPoint(height: 32.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "إحصائيات الأسبوع",
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => _showAllStats(context, state),
                                child: Text(
                                  "عرض الكل",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sPoint(height: 16.h),
                          _buildStatsHorizontalList(state),
                          sPoint(height: 32.h),
                          _buildFeaturedAction(context),
                          sPoint(height: 32.h),
                          _buildDailyTip(),
                        ],
                      ),
                    );
                  }
                  
                  return const SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sPoint({required double height}) => SizedBox(height: height);

  Widget _buildMorphingBackground() {
    return AnimatedBuilder(
      animation: _auroraController,
      builder: (context, child) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(
                0.8 * math.cos(_auroraController.value * 2 * math.pi),
                0.8 * math.sin(_auroraController.value * 2 * math.pi),
              ),
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFFF8F9FB),
                const Color(0xFFE8ECF5).withValues(alpha: 0.5),
                const Color(0xFFF8F9FB),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(DashboardLoaded state) {
    final now = DateTime.now();
    final formatter = DateFormat('EEEE، d MMMM', 'ar');
    final dateString = formatter.format(now);

    return Row(
      children: [
        Container(
          width: 54.w,
          height: 54.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.1), width: 2),
            image: const DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1633332755192-727a05c4013d?w=400&auto=format&fit=crop&q=60'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "أهلاً بك، ${state.userName}",
                style: TextStyle(color: AppColors.textPrimary, fontSize: 20.sp, fontWeight: FontWeight.w900, letterSpacing: -0.5),
              ),
              Text(
                dateString,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: () {
            _scaffoldKey.currentState?.openEndDrawer();
          },
          child: Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
            ),
            child: Stack(
              children: [
                Icon(LucideIcons.menu, color: AppColors.textPrimary, size: 24.sp),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  void _showAllStats(BuildContext context, DashboardLoaded state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.r)),
          ),
          child: Column(
            children: [
              SizedBox(height: 12.h),
              Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                "إحصائيات الأسبوع",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  children: [
                    _buildDetailStatCard(
                      context,
                      'الجرعة القادمة',
                      '${state.nextDoseDays} أيام متبقية',
                      LucideIcons.calendar,
                      const Color(0xFF6366F1),
                      () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const RemindersPage()),
                        );
                      },
                    ),
                    _buildDetailStatCard(
                      context,
                      'معدل نزول الوزن',
                      '-٠.٥ كجم أسبوعياً',
                      Icons.speed,
                      const Color(0xFF10B981),
                      () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const ProgressPage()),
                        );
                      },
                    ),
                    _buildDetailStatCard(
                      context,
                      'أيام الالتزام',
                      '${state.streakDays} يوم متواصل',
                      Icons.local_fire_department,
                      const Color(0xFFF59E0B),
                      () {
                        if (Navigator.of(context).canPop()) {
                          Navigator.of(context).pop();
                        }
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const ProgressPage()),
                        );
                      },
                    ),
                    _buildDetailStatCard(
                      context,
                      'مؤشر كتلة الجسم',
                      '٢٤.٥ (وزن مثالي)',
                      Icons.accessibility_new,
                      const Color(0xFFEC4899),
                      () {
                        Navigator.pop(context);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressPage()));
                      },
                    ),
                    _buildDetailStatCard(
                      context,
                      'الوزن الحالي',
                      '${state.currentWeight} كجم',
                      Icons.monitor_weight_outlined,
                      AppColors.primary,
                      () {
                        Navigator.pop(context);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressPage()));
                      },
                    ),
                    _buildDetailStatCard(
                      context,
                      'الهدف',
                      '${state.targetWeight} كجم',
                      Icons.flag_outlined,
                      Colors.blue,
                      () {
                        Navigator.pop(context);
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const ProgressPage()));
                      },
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailStatCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: Colors.grey[100]!),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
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
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, color: color, size: 22.sp),
            ),
            SizedBox(width: 16.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Icon(Icons.chevron_right_rounded, color: Colors.grey[300], size: 20.sp),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsHorizontalList(DashboardLoaded state) {
    final stats = [
      {
        'label': 'الجرعة',
        'value': '${state.nextDoseDays} أيام',
        'icon': LucideIcons.calendar,
        'color': const Color(0xFF6366F1),
      },
      {
        'label': 'المعدل',
        'value': '-٠.٥',
        'icon': Icons.speed,
        'color': const Color(0xFF10B981),
      },
      {
        'label': 'الالتزام',
        'value': '${state.streakDays}',
        'icon': Icons.local_fire_department,
        'color': const Color(0xFFF59E0B),
      },
      {
        'label': 'المؤشر',
        'value': '٢٤.٥',
        'icon': Icons.accessibility_new,
        'color': const Color(0xFFEC4899),
      },
      {
        'label': 'شرب الماء',
        'value': '١.٥ لتر',
        'icon': LucideIcons.droplets,
        'color': const Color(0xFF3B82F6),
      },
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: stats.map((stat) {
          final color = stat['color'] as Color;
          return Padding(
            padding: EdgeInsets.only(left: 20.w),
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ProgressPage()),
                );
              },
              behavior: HitTestBehavior.opaque,
              child: Column(
                children: [
                  Container(
                    width: 60.w,
                    height: 60.w,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(18.r),
                    ),
                    child: Icon(
                      stat['icon'] as IconData,
                      color: color,
                      size: 24.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    stat['value'] as String,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    stat['label'] as String,
                    style: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFeaturedAction(BuildContext context) {
    return BentoCard(
      onTap: _launchWhatsApp,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(28.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6366F1).withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "تحدث مع الصيدلي",
                    style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    "استفسارات الجرعات والأعراض الجانبية",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(LucideIcons.messageCircle, color: Colors.white, size: 24.sp),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTip() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary.withValues(alpha: 0.05), AppColors.secondary.withValues(alpha: 0.05)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.sparkles, color: AppColors.secondary, size: 20.sp),
              SizedBox(width: 8.w),
              Text(
                "نصيحة اليوم",
                style: TextStyle(color: AppColors.secondary, fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            "شرب كوب من الماء الدافئ مع الليمون صباحاً يساعد على تحسين عملية الهضم وزيادة معدل الحرق.",
            style: TextStyle(color: AppColors.textPrimary, fontSize: 15.sp, height: 1.5, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildRefillBanner(BuildContext context) {
    return BentoCard(
      padding: EdgeInsets.zero,
      color: AppColors.clinicalMint,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PharmacyOffersPage()),
        );
      },
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32.r),
          border: Border.all(color: AppColors.clinicalEmerald.withValues(alpha: 0.2), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: AppColors.clinicalEmerald.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    LucideIcons.alertTriangle,
                    color: AppColors.clinicalEmerald,
                    size: 20.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "تنبيه إعادة التعبئة (اليوم ٢١)",
                        style: TextStyle(
                          color: AppColors.clinicalEmerald,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        "متبقي لديك حقنة واحدة فقط في العلبة الحالية",
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Text(
                    "جرعة واحدة متبقية",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              "اطلب عبوتك القادمة الآن لتصلك مبردة ومحمية ومباشرة قبل موعد جرعتك القادمة لتجنب انقطاع العلاج.",
              style: TextStyle(
                color: AppColors.textPrimary.withValues(alpha: 0.8),
                fontSize: 12.sp,
                height: 1.45,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44.h,
                    decoration: BoxDecoration(
                      color: AppColors.clinicalEmerald,
                      borderRadius: BorderRadius.circular(14.r),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.clinicalEmerald.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(LucideIcons.shoppingCart, color: Colors.white, size: 16.sp),
                          SizedBox(width: 8.w),
                          Text(
                            "طلب إعادة التعبئة الآن",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClinicalBento(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "البرنامج الطبي الذكي",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18.sp,
            fontWeight: FontWeight.w900,
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: BentoCard(
                padding: EdgeInsets.all(16.w),
                color: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const InjectionSitePage()),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: AppColors.clinicalEmerald.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.activity,
                        color: AppColors.clinicalEmerald,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "تدوير الحقن",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "الموقع التالي: الفخذ الأيسر",
                      style: TextStyle(
                        color: AppColors.clinicalEmerald,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "امتصاص أبطأ ويقلل الغثيان",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: BentoCard(
                padding: EdgeInsets.all(16.w),
                color: Colors.white,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TitrationSchedulePage()),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        LucideIcons.trendingUp,
                        color: AppColors.primary,
                        size: 22.sp,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "خطة الجرعات",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "مونجارو ٥ ملجم",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      "الأسابيع ٥ - ٨ (نشط حالياً)",
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _launchWhatsApp() async {
    const phoneNumber = "+966555555555"; // Pharmacy WhatsApp number
    const message = "مرحباً، أحتاج إلى مساعدة من الصيدلي بخصوص برنامجي العلاجي للأعراض والجرعات.";
    final url = Uri.parse("whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent(message)}");
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      final webUrl = Uri.parse("https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}");
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl);
      }
    }
  }
}
