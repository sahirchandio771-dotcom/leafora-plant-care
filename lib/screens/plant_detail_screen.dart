import 'package:material_ui/material_ui.dart';
import '../models/plant_model.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PlantDetailScreen extends StatefulWidget {
  final AppState state;
  final Plant plant;

  const PlantDetailScreen({
    super.key,
    required this.state,
    required this.plant,
  });

  @override
  State<PlantDetailScreen> createState() => _PlantDetailScreenState();
}

class _PlantDetailScreenState extends State<PlantDetailScreen> {
  int _activeTab = 0; // 0 Care, 1 Supplies, 2 Problems, 3 Log

  void _openAddLogDialog() {
    final c = AppColors.of(context);
    final noteCtrl = TextEditingController();
    final heightCtrl = TextEditingController();
    String selectedAction = 'Note';
    const actions = ['Note', 'Watered', 'Misted', 'Fertilized', 'Pruned', 'Repotted'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              child: Container(
                padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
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
                      'Add Growth Log',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: actions.map((a) {
                        final active = a == selectedAction;
                        return GestureDetector(
                          onTap: () => setModalState(() => selectedAction = a),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: active ? c.primary : c.chipBg,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              a,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: active
                                    ? (c.isDark
                                        ? const Color(0xFF0E1B14)
                                        : Colors.white)
                                    : c.textSecondary,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: noteCtrl,
                      maxLines: 3,
                      style: TextStyle(color: c.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Write a quick note about leaves, soil, or new growth...',
                        hintStyle: TextStyle(color: c.textMuted, fontSize: 13.5),
                        filled: true,
                        fillColor: c.chipBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: heightCtrl,
                      keyboardType: TextInputType.number,
                      style: TextStyle(color: c.textPrimary),
                      decoration: InputDecoration(
                        hintText: 'Current height in cm (optional)',
                        hintStyle: TextStyle(color: c.textMuted, fontSize: 13.5),
                        prefixIcon: Icon(Icons.height_rounded, color: c.textMuted),
                        filled: true,
                        fillColor: c.chipBg,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          final note = noteCtrl.text.trim().isEmpty
                              ? '$selectedAction recorded for ${widget.plant.name}.'
                              : noteCtrl.text.trim();
                          final height = double.tryParse(heightCtrl.text.trim());
                          widget.state.addGrowthLog(
                            plantId: widget.plant.id,
                            action: selectedAction,
                            note: note,
                            heightCm: height,
                          );
                          Navigator.pop(ctx);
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
                          'Save Entry',
                          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.plant;
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final c = AppColors.of(context);
        final up = widget.state.userPlantFor(p.id);
        final isSaved = up != null;
        final wateredToday = up != null && up.daysSinceWatered() == 0;
        final dueText = up == null
            ? p.waterShort
            : wateredToday
                ? 'Watered today'
                : formatDueLabel(up.daysUntilWater(p));

        return Scaffold(
          backgroundColor: c.scaffoldBg,
          body: BotanicalBackground(
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    // Studio Hero Header (Image 1 & 4 hybrid)
                    SliverToBoxAdapter(
                      child: Stack(
                        children: [
                          Container(
                            height: 350,
                            width: double.infinity,
                            color: c.imageBg,
                            child: Image.asset(
                              p.imageAsset,
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Subtle gradient at bottom merging into glass sheet
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            height: 90,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    c.scaffoldBg.withValues(alpha: 0.72),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              child: Row(
                                children: [
                                  _CircleGlassIcon(
                                    icon: Icons.arrow_back_ios_new_rounded,
                                    onTap: () => Navigator.pop(context),
                                  ),
                                  const Spacer(),
                                  _CircleGlassIcon(
                                    icon: isSaved
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    iconColor: isSaved ? c.primary : null,
                                    onTap: () {
                                      if (isSaved) {
                                        widget.state.removeFromGarden(p.id);
                                      } else {
                                        showAddToGardenSheet(
                                          context,
                                          widget.state,
                                          p,
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Main Glass Details Content
                    SliverToBoxAdapter(
                      child: Transform.translate(
                        offset: const Offset(0, -28),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Identity Glass Card
                              GlassCard(
                                borderRadius: 28,
                                padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                p.name,
                                                style: TextStyle(
                                                  fontFamily: 'serif',
                                                  fontSize: 27,
                                                  fontWeight: FontWeight.w700,
                                                  color: c.textPrimary,
                                                  height: 1.1,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${p.scientificName} • ${p.commonAlias}',
                                                style: TextStyle(
                                                  fontSize: 12.6,
                                                  fontStyle: FontStyle.italic,
                                                  color: c.textMuted,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 11,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: c.primarySoft,
                                            borderRadius: BorderRadius.circular(14),
                                          ),
                                          child: Text(
                                            p.difficulty,
                                            style: TextStyle(
                                              fontSize: 11.8,
                                              fontWeight: FontWeight.w700,
                                              color: c.primary,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      p.description,
                                      style: TextStyle(
                                        fontSize: 13.8,
                                        height: 1.48,
                                        color: c.textSecondary,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 6,
                                      children: [
                                        _BadgePill(
                                          icon: Icons.public_rounded,
                                          label: p.origin,
                                        ),
                                        if (p.airPurifying)
                                          const _BadgePill(
                                            icon: Icons.air_rounded,
                                            label: 'Air Purifying',
                                          ),
                                        _BadgePill(
                                          icon: Icons.pets_outlined,
                                          label: p.petFriendly
                                              ? 'Pet Friendly'
                                              : 'Keep from Pets',
                                          warning: !p.petFriendly,
                                        ),
                                        if (isSaved)
                                          _BadgePill(
                                            icon: Icons.home_outlined,
                                            label: up.room,
                                          ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Signature 4-Column Care Overview Strip (Images 1 & 4)
                              GlassCard(
                                borderRadius: 24,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 16,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      child: Text(
                                        'Care Overview',
                                        style: TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w700,
                                          color: c.textPrimary,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _OverviewMetric(
                                            icon: Icons.water_drop_outlined,
                                            label: 'Water',
                                            value: dueText,
                                            sub: p.formatWaterVolume(
                                              widget.state.useOz,
                                            ),
                                          ),
                                        ),
                                        _MetricDivider(),
                                        Expanded(
                                          child: _OverviewMetric(
                                            icon: Icons.wb_sunny_outlined,
                                            label: 'Light',
                                            value: p.lightShort,
                                            sub: 'Ideal',
                                          ),
                                        ),
                                        _MetricDivider(),
                                        Expanded(
                                          child: _OverviewMetric(
                                            icon: Icons.thermostat_outlined,
                                            label: 'Temp',
                                            value: p.formatTemp(
                                              widget.state.useFahrenheit,
                                            ),
                                            sub: 'Range',
                                          ),
                                        ),
                                        _MetricDivider(),
                                        Expanded(
                                          child: _OverviewMetric(
                                            icon: Icons.grain_rounded,
                                            label: 'Humidity',
                                            value: p.humidityRange,
                                            sub: 'Comfort',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              // Inner Tabs: Care | Supplies | Problems | Log
                              SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    _TabPill(
                                      label: 'Care Guide',
                                      active: _activeTab == 0,
                                      onTap: () => setState(() => _activeTab = 0),
                                    ),
                                    const SizedBox(width: 8),
                                    _TabPill(
                                      label: 'Supplies (${p.supplies.length})',
                                      active: _activeTab == 1,
                                      onTap: () => setState(() => _activeTab = 1),
                                    ),
                                    const SizedBox(width: 8),
                                    _TabPill(
                                      label: 'Problems (${p.problems.length})',
                                      active: _activeTab == 2,
                                      onTap: () => setState(() => _activeTab = 2),
                                    ),
                                    const SizedBox(width: 8),
                                    _TabPill(
                                      label: 'Growth Log',
                                      active: _activeTab == 3,
                                      onTap: () => setState(() => _activeTab = 3),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),

                              if (_activeTab == 0) _buildCareTab(c, p),
                              if (_activeTab == 1) _buildSuppliesTab(c, p),
                              if (_activeTab == 2) _buildProblemsTab(c, p),
                              if (_activeTab == 3) _buildLogTab(c, p),

                              const SizedBox(height: 112),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // Pinned Bottom Action Bar (Image 1 style)
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 18,
                  child: SafeArea(
                    top: false,
                    child: GlassCard(
                      padding: const EdgeInsets.all(10),
                      borderRadius: 28,
                      blur: 20,
                      child: Row(
                        children: [
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: () {
                                widget.state.logWatering(p.id);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    backgroundColor: c.primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    content: Text(
                                      'Watered ${p.name} (${p.formatWaterVolume(widget.state.useOz)})',
                                      style: TextStyle(
                                        color: c.isDark
                                            ? const Color(0xFF0E1B14)
                                            : Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                );
                              },
                              style: FilledButton.styleFrom(
                                backgroundColor: wateredToday
                                    ? c.primarySoft
                                    : c.primaryBright,
                                foregroundColor: wateredToday
                                    ? c.primary
                                    : Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                ),
                              ),
                              icon: Icon(
                                wateredToday
                                    ? Icons.check_circle_rounded
                                    : Icons.water_drop_rounded,
                                size: 20,
                              ),
                              label: Text(
                                wateredToday ? 'Watered Today' : 'Log Watering',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Material(
                            color: c.primarySoft,
                            borderRadius: BorderRadius.circular(18),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: _openAddLogDialog,
                              child: SizedBox(
                                width: 52,
                                height: 52,
                                child: Icon(
                                  Icons.edit_calendar_rounded,
                                  color: c.primary,
                                ),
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
          ),
        );
      },
    );
  }

  Widget _buildCareTab(AppColors c, Plant p) {
    return Column(
      children: [
        _InfoBlock(
          icon: Icons.water_drop_outlined,
          title: 'Watering',
          subtitle: '${p.waterShort} • ${p.formatWaterVolume(widget.state.useOz)}',
          body: p.waterGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.wb_sunny_outlined,
          title: 'Sunlight',
          subtitle: p.lightShort,
          body: p.lightGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.grain_rounded,
          title: 'Humidity & Misting',
          subtitle: p.mistIntervalDays > 0
              ? 'Mist every ${p.mistIntervalDays} days • ${p.humidityRange}'
              : 'No misting needed • ${p.humidityRange}',
          body: p.humidityGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.grass_outlined,
          title: 'Soil Mix',
          subtitle: p.soilRecipe,
          body: p.soilGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.eco_outlined,
          title: 'Fertilizer',
          subtitle: p.fertilizerSchedule,
          body: p.fertilizerGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.content_cut_outlined,
          title: 'Pruning',
          subtitle: 'Keep growth shaped & vibrant',
          body: p.pruningGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.inventory_2_outlined,
          title: 'Repotting',
          subtitle: 'Max height: ${p.maxHeight}',
          body: p.repottingGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.alt_route_rounded,
          title: 'Propagation',
          subtitle: 'Growth rate: ${p.growthRate}',
          body: p.propagationGuide,
        ),
        const SizedBox(height: 10),
        _InfoBlock(
          icon: Icons.pets_outlined,
          title: 'Safety',
          subtitle: p.petFriendly ? 'Pet & home safe' : 'Keep out of pets’ reach',
          body: p.petNote,
        ),
        const SizedBox(height: 12),

        // Seasonal Care
        GlassCard(
          borderRadius: 22,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Seasonal Care',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w700,
                  color: c.textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              ...p.seasonalCare.entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 74,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: c.primarySoft,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          entry.key,
                          style: TextStyle(
                            fontSize: 11.4,
                            fontWeight: FontWeight.w700,
                            color: c.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          entry.value,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                            color: c.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Care Tips Card
        GlassCard(
          borderRadius: 22,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.tips_and_updates_outlined, color: c.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    'Helpful Care Tips',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w700,
                      color: c.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ...p.careTips.map(
                (tip) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: c.primaryBright,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          tip,
                          style: TextStyle(
                            fontSize: 13.2,
                            height: 1.42,
                            color: c.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSuppliesTab(AppColors c, Plant p) {
    final checkedCount = p.supplies
        .where((s) => widget.state.isSupplyChecked(p.id, s.name))
        .length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GlassCard(
          borderRadius: 22,
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: c.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.checklist_rounded, color: c.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Care Essentials Checklist',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      '$checkedCount of ${p.supplies.length} items ready at home',
                      style: TextStyle(fontSize: 12.5, color: c.textMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ...p.supplies.map((supply) {
          final done = widget.state.isSupplyChecked(p.id, supply.name);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassCard(
              borderRadius: 20,
              padding: const EdgeInsets.all(13),
              onTap: () => widget.state.toggleSupply(p.id, supply.name),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: done ? c.primarySoft : c.chipBg,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      iconForKey(supply.iconKey),
                      size: 20,
                      color: done ? c.primary : c.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                supply.name,
                                style: TextStyle(
                                  fontSize: 14.2,
                                  fontWeight: FontWeight.w700,
                                  color: c.textPrimary,
                                  decoration:
                                      done ? TextDecoration.lineThrough : null,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color: c.chipBg,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                supply.category,
                                style: TextStyle(
                                  fontSize: 10.2,
                                  fontWeight: FontWeight.w600,
                                  color: c.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          supply.purpose,
                          style: TextStyle(
                            fontSize: 12.2,
                            color: c.textMuted,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: done ? c.primaryBright : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: done ? c.primaryBright : c.textMuted,
                        width: 1.6,
                      ),
                    ),
                    child: done
                        ? const Icon(
                            Icons.check_rounded,
                            size: 15,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildProblemsTab(AppColors c, Plant p) {
    return Column(
      children: p.problems
          .map(
            (issue) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                borderRadius: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: c.warning.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Icon(
                            Icons.healing_outlined,
                            size: 19,
                            color: c.warning,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            issue.symptom,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Likely cause',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: c.textMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      issue.cause,
                      style: TextStyle(
                        fontSize: 13.3,
                        color: c.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: c.primarySoft.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 17,
                            color: c.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              issue.fix,
                              style: TextStyle(
                                fontSize: 12.8,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                                color: c.textPrimary,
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
          )
          .toList(),
    );
  }

  Widget _buildLogTab(AppColors c, Plant p) {
    final logs = widget.state.logsForPlant(p.id);
    return Column(
      children: [
        GlassCard(
          borderRadius: 20,
          padding: const EdgeInsets.all(14),
          onTap: _openAddLogDialog,
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.primary,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  Icons.add_rounded,
                  color: c.isDark ? const Color(0xFF0E1B14) : Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Record Growth Note',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      'Track new leaves, height & care milestones',
                      style: TextStyle(fontSize: 12, color: c.textMuted),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: c.textMuted),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (logs.isEmpty)
          GlassCard(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  'No notes recorded for this plant yet.',
                  style: TextStyle(color: c.textMuted),
                ),
              ),
            ),
          )
        else
          ...logs.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                borderRadius: 18,
                padding: const EdgeInsets.all(14),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: c.primarySoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        entry.action,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: c.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.note,
                            style: TextStyle(
                              fontSize: 13.3,
                              color: c.textPrimary,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            [
                              formatRelativeDay(entry.date),
                              if (entry.heightCm != null)
                                '${entry.heightCm!.toStringAsFixed(0)} cm tall',
                            ].join(' • '),
                            style: TextStyle(fontSize: 11.5, color: c.textMuted),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () => widget.state.deleteGrowthLog(entry.id),
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 18,
                        color: c.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CircleGlassIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  const _CircleGlassIcon({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GlassCard(
      padding: const EdgeInsets.all(10),
      borderRadius: 18,
      onTap: onTap,
      child: Icon(icon, size: 19, color: iconColor ?? c.textPrimary),
    );
  }
}

class _BadgePill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool warning;
  const _BadgePill({
    required this.icon,
    required this.label,
    this.warning = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final bg = warning
        ? c.warning.withValues(alpha: 0.14)
        : c.primarySoft.withValues(alpha: 0.72);
    final fg = warning ? c.warning : c.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13.5, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.4,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _OverviewMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String sub;

  const _OverviewMetric({
    required this.icon,
    required this.label,
    required this.value,
    required this.sub,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Column(
      children: [
        Icon(icon, size: 20, color: c.primaryBright),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.6,
            fontWeight: FontWeight.w600,
            color: c.textMuted,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11.8,
            fontWeight: FontWeight.w700,
            color: c.textPrimary,
          ),
        ),
        Text(
          sub,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 10.2, color: c.textMuted),
        ),
      ],
    );
  }
}

class _MetricDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(width: 1, height: 42, color: c.divider);
  }
}

class _TabPill extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _TabPill({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
        decoration: BoxDecoration(
          color: active ? c.primary : c.glassFill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? c.primary : c.glassBorder),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.8,
            fontWeight: FontWeight.w700,
            color: active
                ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                : c.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String body;
  const _InfoBlock({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return GlassCard(
      borderRadius: 22,
      padding: const EdgeInsets.all(15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: c.primarySoft,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, size: 20, color: c.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.8,
                    fontWeight: FontWeight.w700,
                    color: c.textPrimary,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.8,
                    fontWeight: FontWeight.w600,
                    color: c.primaryBright,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.44,
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
