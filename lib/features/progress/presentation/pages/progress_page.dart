import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../../bloc/progress_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/glass_card.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'titration_schedule_page.dart';
import 'side_effects_log_page.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProgressBloc()..add(LoadProgressEvent()),
      child: Scaffold(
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
              child: BlocBuilder<ProgressBloc, ProgressState>(
                builder: (context, state) {
                  if (state is ProgressLoaded) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20.h),
                          _buildHeader(context),
                          SizedBox(height: 24.h),
                          _buildWeightChart(state.weights),
                          SizedBox(height: 24.h),
                          _buildQuickActions(context),
                          SizedBox(height: 24.h),
                          _buildMilestones(),
                          SizedBox(height: 24.h),
                          _buildDoseTimeline(),
                          SizedBox(height: 40.h),
                        ],
                      ),
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        if (Navigator.canPop(context)) ...[
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.chevron_left_rounded, color: AppColors.primary, size: 28.sp),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          SizedBox(width: 12.w),
        ],
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "تتبع التقدم",
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
            Text(
              "شاهد نتائج التزامك الرائعة",
              style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildWeightChart(List<WeightData> weights) {
    return GlassCard(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("تطور الوزن", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text("آخر 30 يوم", style: TextStyle(color: AppColors.primary, fontSize: 12.sp)),
              ),
            ],
          ),
          SizedBox(height: 24.h),
          SizedBox(
            height: 240.h,
            child: Directionality(
              textDirection: ui.TextDirection.ltr,
              child: LineChart(
                LineChartData(
                  lineTouchData: LineTouchData(
                    handleBuiltInTouches: true,
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (touchedSpot) => AppColors.primary,
                      getTooltipItems: (List<LineBarSpot> touchedBarSpots) {
                        return touchedBarSpots.map((barSpot) {
                          return LineTooltipItem(
                            '${barSpot.y} كجم',
                            const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          );
                        }).toList();
                      },
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 2,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: AppColors.primary.withValues(alpha: 0.05),
                      strokeWidth: 1,
                      dashArray: [5, 5],
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 0 && value.toInt() < weights.length) {
                            final date = weights[value.toInt()].date;
                            return Padding(
                              padding: EdgeInsets.only(top: 8.h),
                              child: Text(
                                DateFormat('d/M').format(date),
                                style: TextStyle(color: AppColors.textSecondary, fontSize: 10.sp),
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 5,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(color: AppColors.textSecondary, fontSize: 10.sp),
                          );
                        },
                        reservedSize: 28,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minY: (weights.map((e) => e.weight).reduce((a, b) => a < b ? a : b) - 5).floorToDouble(),
                  maxY: (weights.map((e) => e.weight).reduce((a, b) => a > b ? a : b) + 5).ceilToDouble(),
                  lineBarsData: [
                    LineChartBarData(
                      spots: weights.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value.weight)).toList(),
                      isCurved: true,
                      preventCurveOverShooting: true,
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.accent],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                          radius: 4,
                          color: Colors.white,
                          strokeWidth: 2,
                          strokeColor: AppColors.primary,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primary.withValues(alpha: 0.15),
                            AppColors.primary.withValues(alpha: 0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMilestones() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("الإنجازات", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
        SizedBox(height: 16.h),
        SizedBox(
          height: 120.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildMilestoneCard("أول 5 كجم", "تم بنجاح", Icons.emoji_events, Colors.orange),
              SizedBox(width: 16.w),
              _buildMilestoneCard("30 يوم التزام", "قريباً", Icons.stars, Colors.blue),
              SizedBox(width: 16.w),
              _buildMilestoneCard("الهدف النهائي", "في الطريق", Icons.flag, Colors.green),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMilestoneCard(String title, String status, IconData icon, Color color) {
    return Container(
      width: 140.w,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24.sp),
          SizedBox(height: 8.h),
          Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
          Text(status, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp)),
        ],
      ),
    );
  }

  Widget _buildDoseTimeline() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("سجل الجرعات", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
        SizedBox(height: 16.h),
        _buildDoseItem("الجرعة الرابعة", "منذ يومين", "مكتملة", Colors.green),
        _buildDoseItem("الجرعة الثالثة", "منذ 9 أيام", "مكتملة", Colors.green),
        _buildDoseItem("الجرعة الثانية", "منذ 16 يوم", "متأخرة", Colors.orange),
        _buildDoseItem("الجرعة الأولى", "منذ 23 يوم", "مكتملة", Colors.green),
      ],
    );
  }

  Widget _buildDoseItem(String title, String date, String status, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(shape: BoxShape.circle, color: color),
              ),
              Container(width: 2, height: 40, color: AppColors.primary.withValues(alpha: 0.1)),
            ],
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: AppColors.primary.withValues(alpha: 0.05)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                      Text(date, style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp)),
                    ],
                  ),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(status, style: TextStyle(color: color, fontSize: 12.sp, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "أدوات المتابعة السريرية",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp, color: AppColors.primary),
        ),
        SizedBox(height: 16.h),
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TitrationSchedulePage()),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.08)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(LucideIcons.trendingUp, color: AppColors.primary, size: 20.sp),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "جدول التدرج للجرعات",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: AppColors.textPrimary),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "خطة رفع وتركيز الجرعات",
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 11.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SideEffectsLogPage()),
                  );
                },
                child: Container(
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(color: AppColors.primary.withValues(alpha: 0.08)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.w),
                        decoration: BoxDecoration(
                          color: AppColors.clinicalEmerald.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(LucideIcons.frown, color: AppColors.clinicalEmerald, size: 20.sp),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "مراقب الأعراض الجانبية",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: AppColors.textPrimary),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "تسجيل الغثيان والأعراض فوراً",
                        style: TextStyle(color: AppColors.textSecondary, fontSize: 11.sp),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
