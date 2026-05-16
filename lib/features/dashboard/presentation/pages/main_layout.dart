import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:inwady/core/theme/app_colors.dart';
import 'package:inwady/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:inwady/features/progress/presentation/pages/progress_page.dart';
import 'package:inwady/features/reminders/presentation/pages/reminders_page.dart';
import 'package:inwady/features/profile/presentation/pages/profile_page.dart';
import 'package:inwady/features/orders/presentation/pages/orders_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const DashboardPage(),
    const ProgressPage(),
    const OrdersPage(),
    const RemindersPage(),
    const ProfilePage(),
  ];

  Future<void> _launchWhatsApp() async {
    const phoneNumber = "+966555555555"; // Pharmacy WhatsApp number
    const message = "مرحباً، أحتاج إلى مساعدة من الصيدلي بخصوص برنامجي العلاجي.";
    final url = Uri.parse("whatsapp://send?phone=$phoneNumber&text=${Uri.encodeComponent(message)}");
    
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      // Fallback to web link if app not installed
      final webUrl = Uri.parse("https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}");
      if (await canLaunchUrl(webUrl)) {
        await launchUrl(webUrl);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary.withValues(alpha: 0.5),
          showSelectedLabels: true,
          showUnselectedLabels: true,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(icon: Icon(LucideIcons.home), label: "الرئيسية"),
            BottomNavigationBarItem(icon: Icon(LucideIcons.trendingUp), label: "التقدم"),
            BottomNavigationBarItem(icon: Icon(LucideIcons.shoppingBag), label: "الطلبات"),
            BottomNavigationBarItem(icon: Icon(LucideIcons.bell), label: "التذكيرات"),
            BottomNavigationBarItem(icon: Icon(LucideIcons.user), label: "حسابي"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _launchWhatsApp,
        backgroundColor: const Color(0xFF25D366),
        child: const Icon(LucideIcons.messageCircle, color: Colors.white),
      ),
    );
  }
}
