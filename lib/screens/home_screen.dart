import 'package:material_ui/material_ui.dart';
import '../data/plants_data.dart';
import '../models/plant_model.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'plant_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final AppState state;
  final VoidCallback onSeeAllPlants;
  final VoidCallback onOpenCareTab;
  final ValueChanged<String> onSelectCategory;

  const HomeScreen({
    super.key,
    required this.state,
    required this.onSeeAllPlants,
    required this.onOpenCareTab,
    required this.onSelectCategory,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }

  void _openDetail(Plant plant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlantDetailScreen(state: widget.state, plant: plant),
      ),
    );
  }

  void _openRemindersSheet() {
    final c = AppColors.of(context);
    final dueTasks = widget.state
        .buildCareTasks()
        .where((t) => t.daysFromToday <= 0 && !t.completed)
        .toList();

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 26),
          decoration: BoxDecoration(
            color: c.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(color: c.glassBorder),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Today's Reminders",
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              if (dueTasks.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle_rounded, color: c.primaryBright),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'All plants are happy and freshly cared for today!',
                          style: TextStyle(color: c.textSecondary, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...dueTasks.take(5).map((task) {
                  final plant = findPlantById(task.plantId);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: c.chipBg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(11),
                            child: Image.asset(
                              plant.imageAsset,
                              width: 44,
                              height: 44,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  task.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: c.textPrimary,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  task.subtitle,
                                  style: TextStyle(
                                    color: c.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            iconForKey(task.type),
                            color: c.primaryBright,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onOpenCareTab();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: c.primary,
                    foregroundColor:
                        c.isDark ? const Color(0xFF0E1B14) : Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Open Care Schedule',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final garden = widget.state.userPlants;
    final dueCount = widget.state.plantsNeedingWaterCount;
    final tipIndex = DateTime.now().day % dailyCareTips.length;

    final searchResults = _query.trim().isEmpty
        ? <Plant>[]
        : allPlants.where((p) {
            final q = _query.toLowerCase();
            return p.name.toLowerCase().contains(q) ||
                p.commonAlias.toLowerCase().contains(q) ||
                p.scientificName.toLowerCase().contains(q) ||
                p.categories.any((cat) => cat.toLowerCase().contains(q));
          }).toList();

    final dueNames = garden
        .map((up) => findPlantById(up.plantId))
        .where((p) => widget.state.userPlantFor(p.id)?.needsWater(p) ?? false)
        .map((p) => p.name.split(' ').first)
        .toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 118),
        children: [
          // Top header bar
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.primarySoft,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(color: c.glassBorder),
                ),
                alignment: Alignment.center,
                child: LeafLogoMark(size: 24, color: c.primary),
              ),
              const SizedBox(width: 10),
              Text(
                'Leafora',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              const Spacer(),
              GlassCard(
                padding: const EdgeInsets.all(9),
                borderRadius: 14,
                onTap: widget.state.toggleDarkMode,
                child: Icon(
                  c.isDark ? Icons.wb_sunny_outlined : Icons.dark_mode_outlined,
                  size: 20,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(width: 8),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  GlassCard(
                    padding: const EdgeInsets.all(9),
                    borderRadius: 14,
                    onTap: _openRemindersSheet,
                    child: Icon(
                      Icons.notifications_none_rounded,
                      size: 20,
                      color: c.textPrimary,
                    ),
                  ),
                  if (dueCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        width: 8.5,
                        height: 8.5,
                        decoration: BoxDecoration(
                          color: c.warning,
                          shape: BoxShape.circle,
                          border: Border.all(color: c.surface, width: 1.4),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 18),

          // Editorial greeting (mixing Image 1 & 2)
          Text(
            _greeting(),
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: c.textSecondary,
              height: 1.15,
            ),
          ),
          Row(
            children: [
              Text(
                'Plant Parent',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 31,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.spa_rounded, color: c.primaryBright, size: 26),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Care for your plants and they will thrive.',
            style: TextStyle(fontSize: 13.5, color: c.textMuted),
          ),
          const SizedBox(height: 16),

          // Glass Search Bar
          GlassCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
            borderRadius: 20,
            child: TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              style: TextStyle(color: c.textPrimary, fontSize: 14.5),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search plants, light or care needs...',
                hintStyle: TextStyle(color: c.textMuted, fontSize: 14),
                icon: Icon(Icons.search_rounded, color: c.textMuted, size: 22),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.close_rounded, color: c.textMuted, size: 19),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),

          if (_query.trim().isNotEmpty) ...[
            const SizedBox(height: 14),
            if (searchResults.isEmpty)
              GlassCard(
                child: Row(
                  children: [
                    Icon(Icons.search_off_rounded, color: c.textMuted),
                    const SizedBox(width: 10),
                    Text(
                      'No plants found for "$_query"',
                      style: TextStyle(color: c.textSecondary),
                    ),
                  ],
                ),
              )
            else
              ...searchResults.map(
                (plant) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GlassCard(
                    padding: const EdgeInsets.all(10),
                    borderRadius: 18,
                    onTap: () => _openDetail(plant),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(13),
                          child: Image.asset(
                            plant.imageAsset,
                            width: 54,
                            height: 54,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                plant.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: c.textPrimary,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                '${plant.lightShort} • ${plant.waterShort}',
                                style: TextStyle(
                                  color: c.textMuted,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, color: c.textMuted),
                      ],
                    ),
                  ),
                ),
              ),
          ] else ...[
            const SizedBox(height: 18),

            // Hero Botanical Banner (inspired by Image 4 — pure care, zero selling!)
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Container(
                height: 152,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: c.isDark
                        ? const [Color(0xFF1F3829), Color(0xFF122319)]
                        : const [Color(0xFF284F34), Color(0xFF426D44)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -12,
                      top: -10,
                      bottom: -10,
                      width: 156,
                      child: Opacity(
                        opacity: 0.92,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(26),
                          child: Image.asset(
                            'assets/images/monstera.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: c.isDark
                                ? [
                                    const Color(0xFF162A1E),
                                    const Color(0xEA162A1E),
                                    const Color(0x20162A1E),
                                  ]
                                : [
                                    const Color(0xFF23472E),
                                    const Color(0xE823472E),
                                    const Color(0x1823472E),
                                  ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 18, 130, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Bring Greenery\nto Life',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 21,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFF3F8F0),
                              height: 1.12,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Real care guides & daily watering tips for every leaf.',
                            maxLines: 2,
                            style: TextStyle(
                              fontSize: 11.8,
                              color: Color(0xCCDAE8D5),
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 12),
                          GestureDetector(
                            onTap: () => showCareHandbookSheet(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD5E6CC),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'Care Guide',
                                style: TextStyle(
                                  fontSize: 12.2,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF1A3522),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Category Icon Chips Row (inspired by Image 4)
            SizedBox(
              height: 76,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 6,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) {
                  final cat = plantCategories[i];
                  return GestureDetector(
                    onTap: () => widget.onSelectCategory(cat),
                    child: Column(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: i == 0 ? c.primary : c.glassFill,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: i == 0 ? c.primary : c.glassBorder,
                            ),
                          ),
                          child: Icon(
                            iconForCategory(cat),
                            size: 21,
                            color: i == 0
                                ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                                : c.primary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          cat == 'All' ? 'All Plants' : cat,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: i == 0 ? FontWeight.w700 : FontWeight.w500,
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),

            // My Plants Horizontal Carousel (inspired by Image 1)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'My Plants',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
                TextButton(
                  onPressed: widget.onSeeAllPlants,
                  child: Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: c.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 212,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: garden.isEmpty ? 4 : garden.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (_, i) {
                  final plant = garden.isEmpty
                      ? allPlants[i]
                      : findPlantById(garden[i].plantId);
                  final up = widget.state.userPlantFor(plant.id);
                  final needsWater = up?.needsWater(plant) ?? false;
                  final status = up?.statusLabel(plant) ?? plant.difficulty;

                  return SizedBox(
                    width: 142,
                    child: GlassCard(
                      padding: const EdgeInsets.all(8),
                      borderRadius: 22,
                      onTap: () => _openDetail(plant),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: AspectRatio(
                              aspectRatio: 1.08,
                              child: Image.asset(
                                plant.imageAsset,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              plant.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.6,
                                fontWeight: FontWeight.w700,
                                color: c.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Row(
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: BoxDecoration(
                                    color: needsWater ? c.warning : c.primaryBright,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Expanded(
                                  child: Text(
                                    status,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.4,
                                      fontWeight: FontWeight.w500,
                                      color: c.textMuted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),

            // Plant Care Today Banner (inspired by Images 1 & 3)
            Text(
              'Plant Care Today',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: c.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            GlassCard(
              padding: const EdgeInsets.all(14),
              borderRadius: 22,
              onTap: widget.onOpenCareTab,
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: dueCount > 0 ? c.primaryBright : c.primarySoft,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      dueCount > 0
                          ? Icons.water_drop_rounded
                          : Icons.check_rounded,
                      color: dueCount > 0 ? Colors.white : c.primary,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dueCount > 0
                              ? 'Water $dueCount ${dueCount == 1 ? 'plant' : 'plants'} today'
                              : 'All plants watered!',
                          style: TextStyle(
                            fontSize: 15.2,
                            fontWeight: FontWeight.w700,
                            color: c.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          dueCount > 0
                              ? dueNames.take(3).join(', ')
                              : 'Your garden is calm and thriving.',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: c.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: c.primarySoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: c.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Daily Care Tip card
            GlassCard(
              padding: const EdgeInsets.all(16),
              borderRadius: 22,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: c.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.lightbulb_outline_rounded,
                      color: c.primary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Daily Care Tip',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: c.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dailyCareTips[tipIndex],
                          style: TextStyle(
                            fontSize: 12.8,
                            height: 1.45,
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
