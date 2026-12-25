import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onGetStarted;
  const OnboardingScreen({super.key, required this.onGetStarted});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const _pages = [
    (
      title: 'Leafora',
      subtitle: 'Bring Nature Home',
      body: 'Beautiful plants.\nHealthy routines.\nCalmer living.',
    ),
    (
      title: 'Real Care',
      subtitle: 'Know Every Leaf',
      body: 'Watering amounts, ideal light,\nsoil mixes, supplies, and\nsimple fixes in one place.',
    ),
    (
      title: 'Stay Consistent',
      subtitle: 'Thriving Every Season',
      body: 'Track daily watering, misting,\nand growth milestones with\ngentle care schedules.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 360),
        curve: Curves.easeOutCubic,
      );
    } else {
      widget.onGetStarted();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1610),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/onboarding_botanical.jpg',
            fit: BoxFit.cover,
          ),
          // Soft dark vignette for readable luxury glass look
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x550A1811),
                  Color(0x4509140E),
                  Color(0xB807110C),
                ],
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: widget.onGetStarted,
                        style: TextButton.styleFrom(
                          foregroundColor: const Color(0xFFDDEBD6),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(26, 36, 26, 30),
                        decoration: BoxDecoration(
                          color: const Color(0x2E182B20),
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: const Color(0x4ADAEAD3),
                            width: 1.1,
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0x24DCECD5),
                                border: Border.all(
                                  color: const Color(0x48DCECD5),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const LeafLogoMark(
                                size: 42,
                                color: Color(0xFFEAF4E5),
                              ),
                            ),
                            const SizedBox(height: 18),
                            SizedBox(
                              height: 158,
                              child: PageView.builder(
                                controller: _controller,
                                itemCount: _pages.length,
                                onPageChanged: (i) => setState(() => _page = i),
                                itemBuilder: (_, i) {
                                  final item = _pages[i];
                                  return Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        item.title,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontFamily: 'serif',
                                          fontSize: 38,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFFF3F8F0),
                                          letterSpacing: 0.4,
                                          height: 1.05,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        item.subtitle,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFCFE2C6),
                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        item.body,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 13.8,
                                          height: 1.48,
                                          color: Color(0xCCE3EEE0),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(_pages.length, (i) {
                                final active = i == _page;
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 240),
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  width: active ? 22 : 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: active
                                        ? const Color(0xFFCFE3C5)
                                        : const Color(0x66DCECD5),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                );
                              }),
                            ),
                            const SizedBox(height: 26),
                            SizedBox(
                              width: double.infinity,
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: _next,
                                  borderRadius: BorderRadius.circular(30),
                                  child: Ink(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 16,
                                      horizontal: 24,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFFD6E7CD),
                                          Color(0xFFA7C69C),
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Color(0x33000000),
                                          blurRadius: 16,
                                          offset: Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          _page == _pages.length - 1
                                              ? 'Get Started'
                                              : 'Continue',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF15291C),
                                            letterSpacing: 0.2,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        const Icon(
                                          Icons.arrow_forward_rounded,
                                          size: 20,
                                          color: Color(0xFF15291C),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
