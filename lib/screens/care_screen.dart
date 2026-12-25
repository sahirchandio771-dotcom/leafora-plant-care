import 'package:material_ui/material_ui.dart';
import '../data/plants_data.dart';
import '../models/plant_model.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import 'plant_detail_screen.dart';

class CareScreen extends StatefulWidget {
  final AppState state;
  const CareScreen({super.key, required this.state});

  @override
  State<CareScreen> createState() => _CareScreenState();
}

class _CareScreenState extends State<CareScreen> {
  int _tab = 0; // 0 Today, 1 Upcoming, 2 Completed
  int _selectedDayOffset = 0;

  void _completeTask(CareTaskItem task) {
    if (task.type == 'water') {
      widget.state.logWatering(task.plantId);
    } else if (task.type == 'mist') {
      widget.state.logMisting(task.plantId);
    } else if (task.type == 'fertilize') {
      widget.state.logFertilizing(task.plantId);
    }
  }

  String _actionLabel(String type) {
    switch (type) {
      case 'water':
        return 'Water now';
      case 'mist':
        return 'Mist';
      case 'fertilize':
        return 'Feed';
      default:
        return 'Done';
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final allTasks = widget.state.buildCareTasks();

    final todayTasks =
        allTasks.where((t) => t.daysFromToday <= 0 && !t.completed).toList();
    final upcomingTasks =
        allTasks.where((t) => t.daysFromToday > 0 && !t.completed).toList();
    final completedTasks = allTasks.where((t) => t.completed).toList();

    final shown = _tab == 0
        ? todayTasks
        : _tab == 1
            ? upcomingTasks
            : completedTasks;

    final now = DateTime.now();
    const weekdays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 118),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Care Schedule',
                      style: TextStyle(
                        fontFamily: 'serif',
                        fontSize: 29,
                        fontWeight: FontWeight.w700,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      'Stay consistent for healthy thriving leaves',
                      style: TextStyle(fontSize: 13, color: c.textMuted),
                    ),
                  ],
                ),
              ),
              if (todayTasks.any((t) => t.type == 'water'))
                TextButton.icon(
                  onPressed: widget.state.waterAllDueToday,
                  style: TextButton.styleFrom(
                    backgroundColor: c.primarySoft,
                    foregroundColor: c.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.water_drop_rounded, size: 16),
                  label: const Text(
                    'Water all',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),

          // Compact 7-day calendar strip (blending Image 3 Calendar)
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(7, (i) {
                final d = now.add(Duration(days: i));
                final selected = _selectedDayOffset == i;
                final hasTask = allTasks.any((t) =>
                    !t.completed &&
                    (i == 0 ? t.daysFromToday <= 0 : t.daysFromToday == i));
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDayOffset = i;
                      _tab = i == 0 ? 0 : 1;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 42,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: selected ? c.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          weekdays[d.weekday - 1],
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? (c.isDark
                                    ? const Color(0xFF0E1B14)
                                    : const Color(0xFFDCECD5))
                                : c.textMuted,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${d.day}',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: selected
                                ? (c.isDark
                                    ? const Color(0xFF0E1B14)
                                    : Colors.white)
                                : c.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: hasTask
                                ? (selected
                                    ? (c.isDark
                                        ? const Color(0xFF0E1B14)
                                        : Colors.white)
                                    : c.primaryBright)
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 14),

          // Today / Upcoming / Completed Pill Tabs (Image 1 style)
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: c.glassFill,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: c.glassBorder),
            ),
            child: Row(
              children: [
                _CareTabChip(
                  label: 'Today (${todayTasks.length})',
                  selected: _tab == 0,
                  onTap: () => setState(() {
                    _tab = 0;
                    _selectedDayOffset = 0;
                  }),
                ),
                _CareTabChip(
                  label: 'Upcoming (${upcomingTasks.length})',
                  selected: _tab == 1,
                  onTap: () => setState(() => _tab = 1),
                ),
                _CareTabChip(
                  label: 'Done (${completedTasks.length})',
                  selected: _tab == 2,
                  onTap: () => setState(() => _tab = 2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Watering Reminders Summary Banner (Image 3 style)
          if (_tab == 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: c.primarySoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: c.primary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.water_drop_rounded,
                        color: c.primary,
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Watering Reminders • Today',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                          Text(
                            todayTasks.isEmpty
                                ? 'Every plant is freshly cared for today'
                                : '${todayTasks.length} care ${todayTasks.length == 1 ? 'task' : 'tasks'} waiting',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: c.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

          if (shown.isEmpty)
            GlassCard(
              borderRadius: 22,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                children: [
                  Icon(
                    _tab == 0
                        ? Icons.verified_rounded
                        : _tab == 1
                            ? Icons.event_available_rounded
                            : Icons.spa_outlined,
                    size: 40,
                    color: c.primaryBright,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _tab == 0
                        ? 'All caught up for today!'
                        : _tab == 1
                            ? 'No upcoming tasks scheduled yet.'
                            : 'Complete a care task to see it here.',
                    style: TextStyle(
                      fontSize: 14.8,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                ],
              ),
            )
          else
            ...shown.map((task) {
              final plant = findPlantById(task.plantId);
              return Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: GlassCard(
                  borderRadius: 22,
                  padding: const EdgeInsets.all(11),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlantDetailScreen(
                        state: widget.state,
                        plant: plant,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          plant.imageAsset,
                          width: 60,
                          height: 60,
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
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14.6,
                                fontWeight: FontWeight.w700,
                                color: c.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Icon(
                                  iconForKey(task.type),
                                  size: 13,
                                  color: c.primaryBright,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  task.completed
                                      ? 'Completed today'
                                      : formatDueLabel(task.daysFromToday),
                                  style: TextStyle(
                                    fontSize: 11.8,
                                    fontWeight: FontWeight.w600,
                                    color: task.completed
                                        ? c.primaryBright
                                        : task.daysFromToday < 0
                                            ? c.warning
                                            : c.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              task.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11.6,
                                color: c.textMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (task.completed)
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: c.primaryBright,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check_rounded,
                            size: 20,
                            color: Colors.white,
                          ),
                        )
                      else if (task.daysFromToday <= 0)
                        GestureDetector(
                          onTap: () => _completeTask(task),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: c.primaryBright,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              _actionLabel(task.type),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 11,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: c.primarySoft,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            'Scheduled',
                            style: TextStyle(
                              fontSize: 11.4,
                              fontWeight: FontWeight.w600,
                              color: c.primary,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),

          const SizedBox(height: 16),

          // Plant Care Guide Banner (Image 1 bottom card)
          GlassCard(
            borderRadius: 24,
            padding: const EdgeInsets.all(18),
            onTap: () => showCareHandbookSheet(context),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Plant Care Guide',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          color: c.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Learn watering, soil mixes, light placement & gentle pest remedies.',
                        style: TextStyle(
                          fontSize: 12.6,
                          height: 1.4,
                          color: c.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: c.primary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Text(
                          'Explore',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: c.isDark
                                ? const Color(0xFF0E1B14)
                                : Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Container(
                  width: 78,
                  height: 78,
                  decoration: BoxDecoration(
                    color: c.primarySoft,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    Icons.menu_book_rounded,
                    size: 38,
                    color: c.primary,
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

class _CareTabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _CareTabChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Expanded(
      child: GestureDetector(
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
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.2,
              fontWeight: FontWeight.w700,
              color: selected
                  ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                  : c.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
