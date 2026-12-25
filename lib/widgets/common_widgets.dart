import 'package:material_ui/material_ui.dart';
import '../data/plants_data.dart';
import '../models/plant_model.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';

IconData iconForKey(String key) {
  switch (key) {
    case 'water':
      return Icons.water_drop_outlined;
    case 'light':
      return Icons.wb_sunny_outlined;
    case 'soil':
      return Icons.grass_outlined;
    case 'pot':
      return Icons.inventory_2_outlined;
    case 'shears':
      return Icons.content_cut_outlined;
    case 'mist':
      return Icons.blur_on_outlined;
    case 'fertilizer':
      return Icons.eco_outlined;
    case 'neem':
      return Icons.shield_outlined;
    case 'cloth':
      return Icons.cleaning_services_outlined;
    case 'meter':
      return Icons.speed_outlined;
    case 'tray':
      return Icons.layers_outlined;
    case 'moss':
      return Icons.park_outlined;
    case 'gloves':
      return Icons.back_hand_outlined;
    default:
      return Icons.spa_outlined;
  }
}

IconData iconForCategory(String category) {
  switch (category) {
    case 'All':
      return Icons.grid_view_rounded;
    case 'Indoor':
      return Icons.home_outlined;
    case 'Low Light':
      return Icons.bedtime_outlined;
    case 'Air Purifying':
      return Icons.air_rounded;
    case 'Pet Friendly':
      return Icons.pets_outlined;
    case 'Succulents':
      return Icons.wb_sunny_outlined;
    case 'Trailing':
      return Icons.waves_rounded;
    case 'Tropical':
      return Icons.eco_outlined;
    default:
      return Icons.spa_outlined;
  }
}

String formatRelativeDay(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final d = DateTime(date.year, date.month, date.day);
  final diff = today.difference(d).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  if (diff > 1 && diff < 30) return '$diff days ago';
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return '${d.day} ${months[d.month - 1]}';
}

String formatDueLabel(int daysFromToday) {
  if (daysFromToday < 0) {
    final overdue = -daysFromToday;
    return overdue == 1 ? '1 day overdue' : '$overdue days overdue';
  }
  if (daysFromToday == 0) return 'Today';
  if (daysFromToday == 1) return 'Tomorrow';
  return 'In $daysFromToday days';
}

Future<void> showCareHandbookSheet(BuildContext context) {
  final c = AppColors.of(context);
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.55,
        maxChildSize: 0.94,
        builder: (_, controller) {
          return Container(
            decoration: BoxDecoration(
              color: c.surface,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              border: Border.all(color: c.glassBorder),
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  width: 44,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: c.divider,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 10),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: c.primarySoft,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(Icons.menu_book_rounded, color: c.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Plant Care Guide',
                              style: TextStyle(
                                fontFamily: 'serif',
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: c.textPrimary,
                              ),
                            ),
                            Text(
                              'Essential tips for thriving greenery',
                              style: TextStyle(fontSize: 12.5, color: c.textMuted),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(ctx),
                        icon: Icon(Icons.close_rounded, color: c.textSecondary),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    controller: controller,
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
                    itemCount: careGuideArticles.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final article = careGuideArticles[i];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: c.chipBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: c.divider.withValues(alpha: 0.7)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color: c.primary.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(11),
                                  ),
                                  child: Icon(
                                    iconForKey(article.iconKey),
                                    size: 19,
                                    color: c.primary,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        article.title,
                                        style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          color: c.textPrimary,
                                        ),
                                      ),
                                      Text(
                                        article.subtitle,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: c.textMuted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            ...article.points.map(
                              (pt) => Padding(
                                padding: const EdgeInsets.only(bottom: 7),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Container(
                                        width: 5.5,
                                        height: 5.5,
                                        decoration: BoxDecoration(
                                          color: c.accent,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        pt,
                                        style: TextStyle(
                                          fontSize: 13.2,
                                          height: 1.45,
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
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

Future<void> showAddToGardenSheet(
  BuildContext context,
  AppState state,
  Plant plant,
) {
  final c = AppColors.of(context);
  String selectedRoom = roomOptions.first;
  return showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setModalState) {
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
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.asset(
                        plant.imageAsset,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add to My Garden',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                          Text(
                            plant.name,
                            style: TextStyle(fontSize: 13.5, color: c.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Choose a spot',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: c.textSecondary,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: roomOptions.map((room) {
                    final selected = selectedRoom == room;
                    return GestureDetector(
                      onTap: () => setModalState(() => selectedRoom = room),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: selected ? c.primary : c.chipBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: selected ? c.primary : c.divider,
                          ),
                        ),
                        child: Text(
                          room,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                                : c.textSecondary,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      state.addToGarden(plant.id, room: selectedRoom);
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          behavior: SnackBarBehavior.floating,
                          backgroundColor: c.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          content: Text(
                            '${plant.name} added to $selectedRoom',
                            style: TextStyle(
                              color: c.isDark ? const Color(0xFF0E1B14) : Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: c.primary,
                      foregroundColor:
                          c.isDark ? const Color(0xFF0E1B14) : Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    icon: const Icon(Icons.add_circle_outline_rounded, size: 20),
                    label: const Text(
                      'Add Plant',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
