import 'package:flutter/material.dart';
import 'package:help_plus/generated/l10n.dart';
import 'package:help_plus/utils/lang_services_controller.dart';
import 'package:help_plus/views/auth/screens/login_screen.dart';
import 'package:help_plus/views/on_boarding/widgets/language_pill.dart';
import 'package:help_plus/utils/onboarding_prefs.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;
  static const double _bottomControlsHeight = 92;

  final List<String> _imagePaths = const [
    'assets/images/onb1.jpg',
    'assets/images/onb2.jpg',
  ];

  int get _pageCount => _imagePaths.length;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _goNext() async {
    if (_pageIndex < _pageCount - 1) {
      await _pageController.animateToPage(
        _pageIndex + 1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    await OnboardingPrefs.setSeen(value: true);
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  Future<void> _skip() async {
    await OnboardingPrefs.setSeen(value: true);
    if (!mounted) return;
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const LoginScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LangServicesController>(
      builder: (context, lang, _) {
        final s = S.of(context);
        final pages = <_OnboardingPageData>[
          _OnboardingPageData(
            imagePath: _imagePaths[0],
            title: s.onb_page1_title,
            description: s.onb_page1_desc,
            primaryButtonText: s.onb_next,
          ),
          _OnboardingPageData(
            imagePath: _imagePaths[1],
            title: s.onb_page2_title,
            description: s.onb_page2_desc,
            primaryButtonText: s.onb_start,
          ),
        ];

        return Directionality(
          textDirection: lang.isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            body: Stack(
              fit: StackFit.expand,
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: pages.length,
                  onPageChanged: (idx) => setState(() => _pageIndex = idx),
                  itemBuilder: (context, index) {
                    final page = pages[index];

                    return Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(page.imagePath, fit: BoxFit.cover),
                        Container(color: Colors.black.withValues(alpha: 0.55)),
                        SafeArea(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
                            child: Column(
                              children: [
                                const SizedBox(height: 44),
                                const Spacer(),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: _bottomControlsHeight,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        page.title,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          fontWeight: FontWeight.w700,
                                          height: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        page.description,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w400,
                                          height: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const LanguagePill(),
                            const Spacer(),
                            if (_pageIndex != pages.length - 1)
                              TextButton(
                                onPressed: _skip,
                                child: Text(
                                  s.onb_skip,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const Spacer(),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(
                              height: 52,
                              child: ElevatedButton(
                                onPressed: _goNext,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 200),
                                  child: Text(
                                    pages[_pageIndex].primaryButtonText,
                                    key: ValueKey(
                                      '${lang.currentLocale.languageCode}-$_pageIndex',
                                    ),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _PageDots(
                              count: pages.length,
                              activeIndex: _pageIndex,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OnboardingPageData {
  final String imagePath;
  final String title;
  final String description;
  final String primaryButtonText;

  const _OnboardingPageData({
    required this.imagePath,
    required this.title,
    required this.description,
    required this.primaryButtonText,
  });
}

class _PageDots extends StatelessWidget {
  final int count;
  final int activeIndex;

  const _PageDots({required this.count, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          height: 6,
          width: isActive ? 22 : 8,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: isActive ? 1.0 : 0.55),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}
