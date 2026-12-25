import 'package:material_ui/material_ui.dart';
import '../data/plants_data.dart';
import '../models/plant_model.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'plant_detail_screen.dart';

class PlantsScreen extends StatefulWidget {
  final AppState state;
  final String initialCategory;

  const PlantsScreen({
    super.key,
    required this.state,
    this.initialCategory = 'All',
  });

  @override
  State<PlantsScreen> createState() => _PlantsScreenState();
}

class _PlantsScreenState extends State<PlantsScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  bool _showMyGardenOnly = false;
  late String _selectedCategory;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  @override
  void didUpdateWidget(covariant PlantsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != oldWidget.initialCategory) {
      _selectedCategory = widget.initialCategory;
      _showMyGardenOnly = false;
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openDetail(Plant plant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlantDetailScreen(state: widget.state, plant: plant),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final source = _showMyGardenOnly
        ? widget.state.userPlants.map((u) => findPlantById(u.plantId)).toList()
        : allPlants;

    final filtered = source.where((p) {
      final matchesCat =
          _selectedCategory == 'All' || p.categories.contains(_selectedCategory);
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.commonAlias.toLowerCase().contains(q) ||
          p.scientificName.toLowerCase().contains(q);
      return matchesCat && matchesQuery;
    }).toList();

    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Let's Make Life",
                        style: TextStyle(
                          fontSize: 16,
                          color: c.textSecondary,
                        ),
                      ),
                      Text(
                        'Greener',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: c.textPrimary,
                          height: 1.05,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: c.primarySoft,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.spa_rounded, size: 16, color: c.primary),
                      const SizedBox(width: 5),
                      Text(
                        '${widget.state.userPlants.length} Saved',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: c.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Search input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
              borderRadius: 18,
              child: TextField(
                controller: _searchCtrl,
                onChanged: (v) => setState(() => _query = v),
                style: TextStyle(color: c.textPrimary, fontSize: 14),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Filter by plant name...',
                  hintStyle: TextStyle(color: c.textMuted, fontSize: 13.5),
                  icon: Icon(Icons.search_rounded, color: c.textMuted, size: 20),
                  suffixIcon: _query.isNotEmpty
                      ? IconButton(
                          icon: Icon(Icons.close_rounded, color: c.textMuted, size: 18),
                          onPressed: () {
                            _searchCtrl.clear();
                            setState(() => _query = '');
                          },
                        )
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // All Plants / My Garden Toggle
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: c.glassFill,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: c.glassBorder),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _SegmentButton(
                      label: 'All Plants (${allPlants.length})',
                      selected: !_showMyGardenOnly,
                      onTap: () => setState(() => _showMyGardenOnly = false),
                    ),
                  ),
                  Expanded(
                    child: _SegmentButton(
                      label: 'My Garden (${widget.state.userPlants.length})',
                      selected: _showMyGardenOnly,
                      onTap: () => setState(() => _showMyGardenOnly = true),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Olive/Forest Category Chips (Image 2 style)
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: plantCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = plantCategories[i];
                final active = _selectedCategory == cat;
                return GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: active ? c.olive : c.glassFill,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: active ? c.olive : c.glassBorder,
                      ),
                    ),
                    child: Text(
                      cat,
                      style: TextStyle(
                        fontSize: 12.6,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? Colors.white : c.textSecondary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 14),

          // 2-column botanical grid
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 36),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.local_florist_outlined,
                            size: 52,
                            color: c.textMuted,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _showMyGardenOnly
                                ? 'No matching plants in your garden yet.'
                                : 'No plants match your current filter.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: c.textSecondary,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (_showMyGardenOnly) ...[
                            const SizedBox(height: 12),
                            FilledButton(
                              onPressed: () => setState(() {
                                _showMyGardenOnly = false;
                                _selectedCategory = 'All';
                              }),
                              style: FilledButton.styleFrom(
                                backgroundColor: c.primary,
                                foregroundColor: c.isDark
                                    ? const Color(0xFF0E1B14)
                                    : Colors.white,
                              ),
                              child: const Text('Explore All Plants'),
                            ),
                          ],
                        ],
                      ),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 2, 20, 118),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final plant = filtered[i];
                      final saved = widget.state.isInGarden(plant.id);
                      final up = widget.state.userPlantFor(plant.id);
                      final needsWater = up?.needsWater(plant) ?? false;

                      return GlassCard(
                        padding: const EdgeInsets.all(9),
                        borderRadius: 24,
                        onTap: () => _openDetail(plant),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(18),
                                      child: Image.asset(
                                        plant.imageAsset,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 7,
                                    left: 7,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3.5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: c.isDark
                                            ? const Color(0xC612241A)
                                            : const Color(0xDFFFFFFF),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (plant.petFriendly) ...[
                                            Icon(
                                              Icons.pets_outlined,
                                              size: 11,
                                              color: c.primaryBright,
                                            ),
                                            const SizedBox(width: 3),
                                          ],
                                          Text(
                                            needsWater ? 'Water' : plant.difficulty,
                                            style: TextStyle(
                                              fontSize: 10.2,
                                              fontWeight: FontWeight.w700,
                                              color: needsWater
                                                  ? c.warning
                                                  : c.primary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 6,
                                    right: 6,
                                    child: GestureDetector(
                                      onTap: () {
                                        if (saved) {
                                          widget.state.removeFromGarden(plant.id);
                                        } else {
                                          showAddToGardenSheet(
                                            context,
                                            widget.state,
                                            plant,
                                          );
                                        }
                                      },
                                      child: Container(
                                        width: 30,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: saved
                                              ? c.primary
                                              : (c.isDark
                                                  ? const Color(0xC612241A)
                                                  : const Color(0xE0FFFFFF)),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          saved
                                              ? Icons.check_rounded
                                              : Icons.add_rounded,
                                          size: 17,
                                          color: saved
                                              ? (c.isDark
                                                  ? const Color(0xFF0E1B14)
                                                  : Colors.white)
                                              : c.primary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 9),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: Text(
                                plant.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14.2,
                                  fontWeight: FontWeight.w700,
                                  color: c.textPrimary,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 1, 4, 5),
                              child: Text(
                                plant.scientificName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(4, 0, 4, 2),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.water_drop_outlined,
                                    size: 12.5,
                                    color: c.primaryBright,
                                  ),
                                  const SizedBox(width: 3),
                                  Expanded(
                                    child: Text(
                                      '${plant.waterIntervalDays}d',
                                      style: TextStyle(
                                        fontSize: 11.2,
                                        fontWeight: FontWeight.w600,
                                        color: c.textSecondary,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    Icons.wb_sunny_outlined,
                                    size: 12.5,
                                    color: c.accent,
                                  ),
                                  const SizedBox(width: 3),
                                  Flexible(
                                    child: Text(
                                      plant.lightShort.split(' ').first,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 11.2,
                                        fontWeight: FontWeight.w600,
                                        color: c.textSecondary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? c.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: selected
                ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                : c.textSecondary,
          ),
        ),
      ),
    );
  }
}
