import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import '../../../../core/theme/app_colors.dart';

class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  late DateTime _selectedDate;
  final List<DateTime> _days = [];
  bool _isLocaleInitialized = false;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _generateDays();
    _initLocale();
  }

  Future<void> _initLocale() async {
    await initializeDateFormatting('ar', null);
    if (mounted) {
      setState(() {
        _isLocaleInitialized = true;
      });
    }
  }

  void _generateDays() {
    final now = DateTime.now();
    for (int i = 0; i < 7; i++) {
      _days.add(now.add(Duration(days: i)));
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
            child: !_isLocaleInitialized
                ? const Center(child: CircularProgressIndicator())
                : SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20.h),
                        _buildHeader(context),
                        SizedBox(height: 24.h),
                        _buildCalendarStrip(),
                        SizedBox(height: 32.h),
                        _buildRemindersList(),
                      ],
                    ),
                  ),
          ),
        ],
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
              "التذكيرات",
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
            Text(
              "مركز التحكم في علاجك",
              style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: _showAddReminderSheet,
          icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 32),
        ),
      ],
    );
  }

  void _showAddReminderSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              "إضافة تذكير جديد",
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
            SizedBox(height: 8.h),
            Text(
              "قم بإدخال تفاصيل المهمة الصحية القادمة",
              style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
            ),
            SizedBox(height: 32.h),
            _buildTextField("اسم التذكير", "مثلاً: فحص السكر"),
            SizedBox(height: 20.h),
            Row(
              children: [
                Expanded(child: _buildTextField("الوقت", "١٠:٠٠ صباحاً")),
                SizedBox(width: 16.w),
                Expanded(child: _buildTextField("التكرار", "يومياً")),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 56.h,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text(
                  "حفظ التذكير",
                  style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600, color: AppColors.primary)),
        SizedBox(height: 8.h),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
            filled: true,
            fillColor: Colors.grey[50],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          ),
        ),
      ],
    );
  }

  Widget _buildCalendarStrip() {
    return SizedBox(
      height: 100.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _days.length,
        itemBuilder: (context, index) {
          final day = _days[index];
          final isSelected = DateUtils.isSameDay(day, _selectedDate);
          final dayName = DateFormat('EEEE', 'ar').format(day);
          final dayNumber = DateFormat('d').format(day);

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = day;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 70.w,
              margin: EdgeInsets.only(left: 12.w),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  if (isSelected)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    )
                  else
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                    ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    dayName,
                    style: TextStyle(
                      color: isSelected ? Colors.white.withValues(alpha: 0.8) : AppColors.textSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    dayNumber,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRemindersList() {
    final isToday = DateUtils.isSameDay(_selectedDate, DateTime.now());
    final isTomorrow = DateUtils.isSameDay(_selectedDate, DateTime.now().add(const Duration(days: 1)));

    List<_ReminderItem> reminders = [];

    if (isToday) {
      reminders = [
        _ReminderItem(
          title: "جرعة المونجارو الأسبوعية",
          time: "08:00 مساءً",
          type: ReminderType.dose,
          isCompleted: false,
        ),
        _ReminderItem(
          title: "تسجيل الوزن الأسبوعي",
          time: "09:00 صباحاً",
          type: ReminderType.weight,
          isCompleted: true,
        ),
      ];
    } else if (isTomorrow) {
      reminders = [
        _ReminderItem(
          title: "تذكير شرب الماء",
          time: "10:00 صباحاً",
          type: ReminderType.hydration,
          isCompleted: false,
        ),
      ];
    } else {
      // Mock data for other days
      reminders = [
        _ReminderItem(
          title: "فحص مستوى السكر",
          time: "07:00 صباحاً",
          type: ReminderType.dose,
          isCompleted: false,
        ),
      ];
    }

    String sectionTitle = DateFormat('EEEE, d MMMM', 'ar').format(_selectedDate);
    if (isToday) sectionTitle = "اليوم";
    if (isTomorrow) sectionTitle = "غداً";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(sectionTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp)),
        SizedBox(height: 16.h),
        if (reminders.isEmpty)
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40.h),
              child: Text("لا توجد تذكيرات لهذا اليوم", style: TextStyle(color: AppColors.textSecondary)),
            ),
          )
        else
          ...reminders.map((item) => _buildReminderCard(item)),
      ],
    );
  }

  Widget _buildReminderCard(_ReminderItem item) {
    Color typeColor;
    IconData icon;
    switch (item.type) {
      case ReminderType.dose:
        typeColor = Colors.green;
        icon = Icons.medical_services;
        break;
      case ReminderType.weight:
        typeColor = Colors.blue;
        icon = Icons.monitor_weight;
        break;
      case ReminderType.hydration:
        typeColor = Colors.cyan;
        icon = Icons.water_drop;
        break;
    }

    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: item.isCompleted ? Colors.green.withValues(alpha: 0.2) : AppColors.primary.withValues(alpha: 0.05),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: typeColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(icon, color: typeColor, size: 24.sp),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                    decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
                Text(item.time, style: TextStyle(color: AppColors.textSecondary, fontSize: 14.sp)),
              ],
            ),
          ),
          if (item.isCompleted)
            const Icon(Icons.check_circle, color: Colors.green)
          else
            IconButton(
              onPressed: () {
                // Simulate marking as complete
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("تم تحديث الحالة")),
                );
              },
              icon: const Icon(Icons.notifications_active_outlined, color: AppColors.primary),
            ),
        ],
      ),
    );
  }
}

enum ReminderType { dose, weight, hydration }

class _ReminderItem {
  final String title;
  final String time;
  final ReminderType type;
  final bool isCompleted;

  _ReminderItem({
    required this.title,
    required this.time,
    required this.type,
    required this.isCompleted,
  });
}
