import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'screens/care_screen.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/plants_screen.dart';
import 'screens/profile_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const LeaforaApp());
}

class LeaforaApp extends StatefulWidget {
  const LeaforaApp({super.key});

  @override
  State<LeaforaApp> createState() => _LeaforaAppState();
}

class _LeaforaAppState extends State<LeaforaApp> {
  final AppState _state = AppState();

  @override
  void initState() {
    super.initState();
    _state.init();
  }

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _state,
      builder: (context, _) {
        final isDark = _state.darkMode;
        SystemChrome.setSystemUIOverlayStyle(
          SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness:
                !_state.onboardingDone || isDark ? Brightness.light : Brightness.dark,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness:
                !_state.onboardingDone || isDark ? Brightness.light : Brightness.dark,
          ),
        );

        return MaterialApp(
          title: 'Leafora',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: !_state.loaded
              ? const _SplashView()
              : !_state.onboardingDone
                  ? OnboardingScreen(onGetStarted: _state.completeOnboarding)
                  : MainShell(state: _state),
        );
      },
    );
  }
}

class _SplashView extends StatelessWidget {
  const _SplashView();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF0E1B14),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LeafLogoMark(size: 56, color: Color(0xFFDCECD5)),
            SizedBox(height: 14),
            Text(
              'Leafora',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 30,
                fontWeight: FontWeight.w500,
                color: Color(0xFFF3F8F0),
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final AppState state;
  const MainShell({super.key, required this.state});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  String _selectedCategory = 'All';

  void _openPlantsWithCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _index = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final pages = [
      HomeScreen(
        state: widget.state,
        onSeeAllPlants: () => _openPlantsWithCategory('All'),
        onOpenCareTab: () => setState(() => _index = 2),
        onSelectCategory: _openPlantsWithCategory,
      ),
      PlantsScreen(
        state: widget.state,
        initialCategory: _selectedCategory,
      ),
      CareScreen(state: widget.state),
      ProfileScreen(state: widget.state),
    ];

    final dueCount = widget.state.plantsNeedingWaterCount;

    return Scaffold(
      backgroundColor: c.scaffoldBg,
      extendBody: true,
      body: BotanicalBackground(
        child: IndexedStack(
          index: _index,
          children: pages,
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
              child: Container(
                height: 68,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: c.navBg,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: c.glassBorder, width: 1.0),
                  boxShadow: [
                    BoxShadow(
                      color: c.shadow,
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _NavItem(
                      icon: Icons.home_outlined,
                      activeIcon: Icons.home_rounded,
                      label: 'Home',
                      active: _index == 0,
                      onTap: () => setState(() => _index = 0),
                    ),
                    _NavItem(
                      icon: Icons.spa_outlined,
                      activeIcon: Icons.spa_rounded,
                      label: 'Plants',
                      active: _index == 1,
                      onTap: () => setState(() => _index = 1),
                    ),
                    _NavItem(
                      icon: Icons.water_drop_outlined,
                      activeIcon: Icons.water_drop_rounded,
                      label: 'Care',
                      active: _index == 2,
                      badge: dueCount > 0 ? dueCount : null,
                      onTap: () => setState(() => _index = 2),
                    ),
                    _NavItem(
                      icon: Icons.person_outline_rounded,
                      activeIcon: Icons.person_rounded,
                      label: 'Profile',
                      active: _index == 3,
                      onTap: () => setState(() => _index = 3),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool active;
  final int? badge;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.active,
    this.badge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(
          horizontal: active ? 16 : 12,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: active ? c.primarySoft : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  active ? activeIcon : icon,
                  size: 22,
                  color: active ? c.primary : c.textMuted,
                ),
                if (badge != null)
                  Positioned(
                    right: -5,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4.5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: c.warning,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '$badge',
                        style: const TextStyle(
                          fontSize: 9.2,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (active) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.6,
                  fontWeight: FontWeight.w700,
                  color: c.primary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
