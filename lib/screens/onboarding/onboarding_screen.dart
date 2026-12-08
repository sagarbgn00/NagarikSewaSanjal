import 'package:material_ui/material_ui.dart';

import 'package:nagarik_sewa_sanjal/core/constants/app_colors.dart';
import 'package:nagarik_sewa_sanjal/screens/auth/login_screen.dart';
import 'package:nagarik_sewa_sanjal/widgets/onboarding_page.dart';
import 'package:nagarik_sewa_sanjal/widgets/primary_button.dart';
import 'package:nagarik_sewa_sanjal/widgets/secondary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const List<OnboardingPage> _pages = [
    OnboardingPage(
      icons: [Icons.person_search_rounded],
      title: 'Find Trusted Professionals',
      description: 'Discover reliable professionals near you and get access to the services you need.',
    ),
    OnboardingPage(
      icons: [Icons.gavel_rounded, Icons.medical_services_rounded],
      title: 'Professional Services in One Place',
      description: 'Find lawyers and doctors with professional profiles and verified credentials.',
    ),
    OnboardingPage(
      icons: [Icons.calendar_month_rounded],
      title: 'Connect and Request Appointments',
      description: 'Connect with professionals and conveniently request appointments through one platform.',
    ),
  ];

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  void _onNextPressed() {
    if (_isLastPage) {
      _goToLogin();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 12, top: 8),
                child: SecondaryButton(text: 'Skip', onPressed: _goToLogin),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                children: _pages,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, _buildDot),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: PrimaryButton(
                text: _isLastPage ? 'Get Started' : 'Next',
                onPressed: _onNextPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    final bool isActive = index == _currentPage;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.primaryGreen : AppColors.borderGrey,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
