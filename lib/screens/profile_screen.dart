import 'package:material_ui/material_ui.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProfileScreen extends StatelessWidget {
  final AppState state;
  const ProfileScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    final timeStr = state.reminderTime.format(context);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 118),
        children: [
          Text(
            'Profile',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 29,
              fontWeight: FontWeight.w700,
              color: c.textPrimary,
            ),
          ),
          const SizedBox(height: 14),

          // Garden Overview Header Card
          GlassCard(
            borderRadius: 26,
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: c.isDark
                              ? const [Color(0xFF2B4F37), Color(0xFF1A3222)]
                              : const [Color(0xFF285436), Color(0xFF538658)],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      alignment: Alignment.center,
                      child: const LeafLogoMark(
                        size: 34,
                        color: Color(0xFFEAF4E5),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Leafora',
                            style: TextStyle(
                              fontFamily: 'serif',
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: c.textPrimary,
                            ),
                          ),
                          Text(
                            'Your calm plant care companion',
                            style: TextStyle(
                              fontSize: 13,
                              color: c.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: _StatTile(
                        value: '${state.userPlants.length}',
                        label: 'Plants',
                      ),
                    ),
                    Container(width: 1, height: 34, color: c.divider),
                    Expanded(
                      child: _StatTile(
                        value: '${state.totalTasksDone}',
                        label: 'Cared',
                      ),
                    ),
                    Container(width: 1, height: 34, color: c.divider),
                    Expanded(
                      child: _StatTile(
                        value: '${state.careStreakDays}d',
                        label: 'Streak',
                      ),
                    ),
                    Container(width: 1, height: 34, color: c.divider),
                    Expanded(
                      child: _StatTile(
                        value: '${state.growthLogs.length}',
                        label: 'Notes',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          _SectionLabel(text: 'Appearance'),
          const SizedBox(height: 8),
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Row(
              children: [
                _PrefIcon(
                  icon: c.isDark
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deep Forest Theme',
                        style: TextStyle(
                          fontSize: 14.6,
                          fontWeight: FontWeight.w600,
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        c.isDark ? 'Dark emerald glass' : 'Light sage glass',
                        style: TextStyle(fontSize: 12, color: c.textMuted),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: state.darkMode,
                  onChanged: state.setDarkMode,
                  activeThumbColor: c.primary,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          _SectionLabel(text: 'Care Preferences'),
          const SizedBox(height: 8),
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    const _PrefIcon(icon: Icons.notifications_active_outlined),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Daily Care Reminders',
                            style: TextStyle(
                              fontSize: 14.6,
                              fontWeight: FontWeight.w600,
                              color: c.textPrimary,
                            ),
                          ),
                          Text(
                            state.remindersEnabled
                                ? 'Gentle check-in at $timeStr'
                                : 'Reminders paused',
                            style: TextStyle(fontSize: 12, color: c.textMuted),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: state.remindersEnabled,
                      onChanged: state.setRemindersEnabled,
                      activeThumbColor: c.primary,
                    ),
                  ],
                ),
                if (state.remindersEnabled) ...[
                  Divider(color: c.divider, height: 10),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const _PrefIcon(icon: Icons.schedule_rounded),
                    title: Text(
                      'Preferred Time',
                      style: TextStyle(
                        fontSize: 14.4,
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                    ),
                    trailing: Text(
                      timeStr,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                        color: c.primary,
                      ),
                    ),
                    onTap: () async {
                      final picked = await showTimePicker(
                        context: context,
                        initialTime: state.reminderTime,
                      );
                      if (picked != null) {
                        state.setReminderTime(picked);
                      }
                    },
                  ),
                ],
                Divider(color: c.divider, height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const _PrefIcon(icon: Icons.water_drop_outlined),
                  title: Text(
                    'Water Volume Unit',
                    style: TextStyle(
                      fontSize: 14.4,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  trailing: _UnitSwitch(
                    left: 'ml',
                    right: 'oz',
                    rightSelected: state.useOz,
                    onChanged: state.setUseOz,
                  ),
                ),
                Divider(color: c.divider, height: 10),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const _PrefIcon(icon: Icons.thermostat_outlined),
                  title: Text(
                    'Temperature Unit',
                    style: TextStyle(
                      fontSize: 14.4,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  trailing: _UnitSwitch(
                    left: '°C',
                    right: '°F',
                    rightSelected: state.useFahrenheit,
                    onChanged: state.setUseFahrenheit,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          _SectionLabel(text: 'Explore'),
          const SizedBox(height: 8),
          GlassCard(
            borderRadius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const _PrefIcon(icon: Icons.menu_book_outlined),
                  title: Text(
                    'Plant Care Handbook',
                    style: TextStyle(
                      fontSize: 14.4,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textMuted,
                  ),
                  onTap: () => showCareHandbookSheet(context),
                ),
                Divider(color: c.divider, height: 6),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const _PrefIcon(icon: Icons.auto_awesome_outlined),
                  title: Text(
                    'Welcome Intro',
                    style: TextStyle(
                      fontSize: 14.4,
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: c.textMuted,
                  ),
                  onTap: state.reopenOnboarding,
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // Clean, classy Developer Card — strictly SAHIR, zero version numbers, zero tech jargon!
          _SectionLabel(text: 'Developer'),
          const SizedBox(height: 8),
          GlassCard(
            borderRadius: 26,
            padding: const EdgeInsets.all(20),
            color: c.isDark
                ? const Color(0xFF193024)
                : const Color(0xE8FFFFFF),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: c.isDark
                          ? const [Color(0xFFA7CDA0), Color(0xFF5D8958)]
                          : const [Color(0xFF234B32), Color(0xFF568857)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: c.primary.withValues(alpha: 0.25),
                        blurRadius: 14,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'S',
                    style: TextStyle(
                      fontFamily: 'serif',
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                      color: c.isDark
                          ? const Color(0xFF0E1B14)
                          : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Created by',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: c.textMuted,
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'SAHIR',
                        style: TextStyle(
                          fontFamily: 'serif',
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: c.textPrimary,
                          letterSpacing: 1.6,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Leafora • Plant Care',
                        style: TextStyle(
                          fontSize: 12.2,
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                LeafLogoMark(size: 28, color: c.primaryBright),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11.4,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: c.textMuted,
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String value;
  final String label;
  const _StatTile({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
            color: c.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(fontSize: 11.5, color: c.textMuted),
        ),
      ],
    );
  }
}

class _PrefIcon extends StatelessWidget {
  final IconData icon;
  const _PrefIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: c.primarySoft,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Icon(icon, size: 19, color: c.primary),
    );
  }
}

class _UnitSwitch extends StatelessWidget {
  final String left;
  final String right;
  final bool rightSelected;
  final ValueChanged<bool> onChanged;
  const _UnitSwitch({
    required this.left,
    required this.right,
    required this.rightSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColors.of(context);
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: c.chipBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => onChanged(false),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: !rightSelected ? c.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Text(
                left,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: !rightSelected
                      ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                      : c.textMuted,
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () => onChanged(true),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: rightSelected ? c.primary : Colors.transparent,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Text(
                right,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: rightSelected
                      ? (c.isDark ? const Color(0xFF0E1B14) : Colors.white)
                      : c.textMuted,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
