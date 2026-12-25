import 'dart:convert';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/plants_data.dart';
import '../models/plant_model.dart';

class AppState extends ChangeNotifier {
  static const _kOnboardingDone = 'onboarding_done';
  static const _kDarkMode = 'dark_mode';
  static const _kRemindersEnabled = 'reminders_enabled';
  static const _kReminderHour = 'reminder_hour';
  static const _kReminderMinute = 'reminder_minute';
  static const _kUseOz = 'use_oz';
  static const _kUseFahrenheit = 'use_fahrenheit';
  static const _kUserPlants = 'user_plants';
  static const _kCheckedSupplies = 'checked_supplies';
  static const _kGrowthLogs = 'growth_logs';
  static const _kTotalTasksDone = 'total_tasks_done';

  bool _loaded = false;
  bool _onboardingDone = false;
  bool _darkMode = false;
  bool _remindersEnabled = true;
  int _reminderHour = 8;
  int _reminderMinute = 0;
  bool _useOz = false;
  bool _useFahrenheit = false;
  int _totalTasksDone = 14;

  List<UserPlant> _userPlants = [];
  Set<String> _checkedSupplies = {};
  List<GrowthLogEntry> _growthLogs = [];

  bool get loaded => _loaded;
  bool get onboardingDone => _onboardingDone;
  bool get darkMode => _darkMode;
  bool get remindersEnabled => _remindersEnabled;
  TimeOfDay get reminderTime =>
      TimeOfDay(hour: _reminderHour, minute: _reminderMinute);
  bool get useOz => _useOz;
  bool get useFahrenheit => _useFahrenheit;
  int get totalTasksDone => _totalTasksDone;
  List<UserPlant> get userPlants => List.unmodifiable(_userPlants);
  List<GrowthLogEntry> get growthLogs => List.unmodifiable(_growthLogs);

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _onboardingDone = prefs.getBool(_kOnboardingDone) ?? false;
    _darkMode = prefs.getBool(_kDarkMode) ?? false;
    _remindersEnabled = prefs.getBool(_kRemindersEnabled) ?? true;
    _reminderHour = prefs.getInt(_kReminderHour) ?? 8;
    _reminderMinute = prefs.getInt(_kReminderMinute) ?? 0;
    _useOz = prefs.getBool(_kUseOz) ?? false;
    _useFahrenheit = prefs.getBool(_kUseFahrenheit) ?? false;
    _totalTasksDone = prefs.getInt(_kTotalTasksDone) ?? 12;

    final rawSupplies = prefs.getStringList(_kCheckedSupplies);
    if (rawSupplies != null) {
      _checkedSupplies = rawSupplies.toSet();
    } else {
      _checkedSupplies = {
        'monstera::Long-Spout Watering Can',
        'monstera::Soft Microfiber Cloth',
        'snake::Drainage Pot',
        'pothos::Narrow-Spout Watering Can',
      };
    }

    final rawPlants = prefs.getString(_kUserPlants);
    if (rawPlants != null && rawPlants.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawPlants) as List<dynamic>;
        _userPlants = decoded
            .map((e) => UserPlant.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {
        _userPlants = _defaultUserPlants();
      }
    } else {
      _userPlants = _defaultUserPlants();
    }

    final rawLogs = prefs.getString(_kGrowthLogs);
    if (rawLogs != null && rawLogs.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawLogs) as List<dynamic>;
        _growthLogs = decoded
            .map((e) => GrowthLogEntry.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {
        _growthLogs = _defaultLogs();
      }
    } else {
      _growthLogs = _defaultLogs();
    }

    _loaded = true;
    notifyListeners();
  }

  List<UserPlant> _defaultUserPlants() {
    final now = DateTime.now();
    return [
      UserPlant(
        plantId: 'monstera',
        nickname: 'Monstera',
        room: 'Living Room',
        addedAt: now.subtract(const Duration(days: 42)),
        lastWatered: now.subtract(const Duration(days: 6)),
        lastFertilized: now.subtract(const Duration(days: 22)),
        lastMisted: now.subtract(const Duration(days: 3)),
      ),
      UserPlant(
        plantId: 'peace_lily',
        nickname: 'Peace Lily',
        room: 'Bedroom',
        addedAt: now.subtract(const Duration(days: 30)),
        lastWatered: now.subtract(const Duration(days: 4)),
        lastFertilized: now.subtract(const Duration(days: 28)),
        lastMisted: now.subtract(const Duration(days: 2)),
      ),
      UserPlant(
        plantId: 'snake',
        nickname: 'Snake Plant',
        room: 'Study / Office',
        addedAt: now.subtract(const Duration(days: 65)),
        lastWatered: now.subtract(const Duration(days: 8)),
        lastFertilized: now.subtract(const Duration(days: 42)),
        lastMisted: now,
      ),
      UserPlant(
        plantId: 'pothos',
        nickname: 'Money Plant',
        room: 'Window Sill',
        addedAt: now.subtract(const Duration(days: 28)),
        lastWatered: now.subtract(const Duration(days: 4)),
        lastFertilized: now.subtract(const Duration(days: 15)),
        lastMisted: now.subtract(const Duration(days: 4)),
      ),
      UserPlant(
        plantId: 'calathea',
        nickname: 'Calathea',
        room: 'Bedroom',
        addedAt: now.subtract(const Duration(days: 19)),
        lastWatered: now.subtract(const Duration(days: 2)),
        lastFertilized: now.subtract(const Duration(days: 18)),
        lastMisted: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  List<GrowthLogEntry> _defaultLogs() {
    final now = DateTime.now();
    return [
      GrowthLogEntry(
        id: 'log-1',
        plantId: 'monstera',
        date: now.subtract(const Duration(days: 2)),
        action: 'Note',
        note: 'A fresh bright green leaf started unfurling near the window.',
        heightCm: 58,
      ),
      GrowthLogEntry(
        id: 'log-2',
        plantId: 'peace_lily',
        date: now.subtract(const Duration(days: 4)),
        action: 'Watered',
        note: 'Soaked with rested water and misted foliage lightly.',
      ),
      GrowthLogEntry(
        id: 'log-3',
        plantId: 'pothos',
        date: now.subtract(const Duration(days: 6)),
        action: 'Pruned',
        note: 'Trimmed two leggy vine tips to keep the shelf canopy fuller.',
      ),
    ];
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kOnboardingDone, _onboardingDone);
    await prefs.setBool(_kDarkMode, _darkMode);
    await prefs.setBool(_kRemindersEnabled, _remindersEnabled);
    await prefs.setInt(_kReminderHour, _reminderHour);
    await prefs.setInt(_kReminderMinute, _reminderMinute);
    await prefs.setBool(_kUseOz, _useOz);
    await prefs.setBool(_kUseFahrenheit, _useFahrenheit);
    await prefs.setInt(_kTotalTasksDone, _totalTasksDone);
    await prefs.setStringList(_kCheckedSupplies, _checkedSupplies.toList());
    await prefs.setString(
      _kUserPlants,
      jsonEncode(_userPlants.map((e) => e.toJson()).toList()),
    );
    await prefs.setString(
      _kGrowthLogs,
      jsonEncode(_growthLogs.map((e) => e.toJson()).toList()),
    );
  }

  void completeOnboarding() {
    _onboardingDone = true;
    notifyListeners();
    _save();
  }

  void reopenOnboarding() {
    _onboardingDone = false;
    notifyListeners();
    _save();
  }

  void toggleDarkMode() {
    _darkMode = !_darkMode;
    notifyListeners();
    _save();
  }

  void setDarkMode(bool value) {
    _darkMode = value;
    notifyListeners();
    _save();
  }

  void setRemindersEnabled(bool value) {
    _remindersEnabled = value;
    notifyListeners();
    _save();
  }

  void setReminderTime(TimeOfDay time) {
    _reminderHour = time.hour;
    _reminderMinute = time.minute;
    notifyListeners();
    _save();
  }

  void setUseOz(bool value) {
    _useOz = value;
    notifyListeners();
    _save();
  }

  void setUseFahrenheit(bool value) {
    _useFahrenheit = value;
    notifyListeners();
    _save();
  }

  bool isInGarden(String plantId) =>
      _userPlants.any((u) => u.plantId == plantId);

  UserPlant? userPlantFor(String plantId) {
    for (final u in _userPlants) {
      if (u.plantId == plantId) return u;
    }
    return null;
  }

  void addToGarden(String plantId, {String? room, String? nickname}) {
    if (isInGarden(plantId)) return;
    final plant = findPlantById(plantId);
    final now = DateTime.now();
    _userPlants.add(UserPlant(
      plantId: plantId,
      nickname: (nickname != null && nickname.trim().isNotEmpty)
          ? nickname.trim()
          : plant.name,
      room: room ?? 'Living Room',
      addedAt: now,
      lastWatered: now.subtract(Duration(days: plant.waterIntervalDays)),
      lastFertilized: now.subtract(const Duration(days: 10)),
      lastMisted: now.subtract(const Duration(days: 1)),
    ));
    _growthLogs.insert(
      0,
      GrowthLogEntry(
        id: 'add-${now.millisecondsSinceEpoch}',
        plantId: plantId,
        date: now,
        action: 'Note',
        note: 'Added ${plant.name} to ${room ?? 'Living Room'}.',
      ),
    );
    notifyListeners();
    _save();
  }

  void removeFromGarden(String plantId) {
    _userPlants.removeWhere((u) => u.plantId == plantId);
    notifyListeners();
    _save();
  }

  void updateUserPlantRoom(String plantId, String room) {
    final idx = _userPlants.indexWhere((u) => u.plantId == plantId);
    if (idx == -1) return;
    _userPlants[idx] = _userPlants[idx].copyWith(room: room);
    notifyListeners();
    _save();
  }

  void logWatering(String plantId) {
    final now = DateTime.now();
    final idx = _userPlants.indexWhere((u) => u.plantId == plantId);
    final plant = findPlantById(plantId);
    if (idx != -1) {
      _userPlants[idx] = _userPlants[idx].copyWith(lastWatered: now);
    } else {
      addToGarden(plantId);
      final newIdx = _userPlants.indexWhere((u) => u.plantId == plantId);
      if (newIdx != -1) {
        _userPlants[newIdx] = _userPlants[newIdx].copyWith(lastWatered: now);
      }
    }
    _totalTasksDone++;
    _growthLogs.insert(
      0,
      GrowthLogEntry(
        id: 'w-${now.millisecondsSinceEpoch}',
        plantId: plantId,
        date: now,
        action: 'Watered',
        note: 'Gave ${plant.formatWaterVolume(_useOz)} of fresh water.',
      ),
    );
    notifyListeners();
    _save();
  }

  void logMisting(String plantId) {
    final now = DateTime.now();
    final idx = _userPlants.indexWhere((u) => u.plantId == plantId);
    if (idx != -1) {
      _userPlants[idx] = _userPlants[idx].copyWith(lastMisted: now);
    }
    _totalTasksDone++;
    _growthLogs.insert(
      0,
      GrowthLogEntry(
        id: 'm-${now.millisecondsSinceEpoch}',
        plantId: plantId,
        date: now,
        action: 'Misted',
        note: 'Refreshed foliage with a gentle morning mist.',
      ),
    );
    notifyListeners();
    _save();
  }

  void logFertilizing(String plantId) {
    final now = DateTime.now();
    final idx = _userPlants.indexWhere((u) => u.plantId == plantId);
    if (idx != -1) {
      _userPlants[idx] = _userPlants[idx].copyWith(lastFertilized: now);
    }
    _totalTasksDone++;
    _growthLogs.insert(
      0,
      GrowthLogEntry(
        id: 'f-${now.millisecondsSinceEpoch}',
        plantId: plantId,
        date: now,
        action: 'Fertilized',
        note: 'Applied diluted balanced nutrients to damp soil.',
      ),
    );
    notifyListeners();
    _save();
  }

  void addGrowthLog({
    required String plantId,
    required String action,
    required String note,
    double? heightCm,
  }) {
    final now = DateTime.now();
    _growthLogs.insert(
      0,
      GrowthLogEntry(
        id: 'g-${now.millisecondsSinceEpoch}',
        plantId: plantId,
        date: now,
        action: action,
        note: note.trim(),
        heightCm: heightCm,
      ),
    );
    notifyListeners();
    _save();
  }

  void deleteGrowthLog(String id) {
    _growthLogs.removeWhere((e) => e.id == id);
    notifyListeners();
    _save();
  }

  List<GrowthLogEntry> logsForPlant(String plantId) =>
      _growthLogs.where((e) => e.plantId == plantId).toList();

  bool isSupplyChecked(String plantId, String supplyName) =>
      _checkedSupplies.contains('$plantId::$supplyName');

  void toggleSupply(String plantId, String supplyName) {
    final key = '$plantId::$supplyName';
    if (_checkedSupplies.contains(key)) {
      _checkedSupplies.remove(key);
    } else {
      _checkedSupplies.add(key);
    }
    notifyListeners();
    _save();
  }

  void waterAllDueToday() {
    for (final up in List<UserPlant>.from(_userPlants)) {
      final plant = findPlantById(up.plantId);
      if (up.needsWater(plant)) {
        logWatering(up.plantId);
      }
    }
  }

  List<CareTaskItem> buildCareTasks() {
    final tasks = <CareTaskItem>[];
    for (final up in _userPlants) {
      final plant = findPlantById(up.plantId);
      final wd = up.daysUntilWater(plant);
      final wateredToday = up.daysSinceWatered() == 0;
      tasks.add(CareTaskItem(
        id: 'water-${up.plantId}',
        plantId: up.plantId,
        type: 'water',
        title: 'Water ${plant.name}',
        subtitle:
            'Every ${plant.waterIntervalDays} days • ${plant.formatWaterVolume(_useOz)}',
        daysFromToday: wateredToday ? 0 : wd,
        completed: wateredToday,
      ));

      if (plant.mistIntervalDays > 0) {
        final md = up.daysUntilMist(plant);
        final now = DateTime.now();
        final mistedToday = up.lastMisted.year == now.year &&
            up.lastMisted.month == now.month &&
            up.lastMisted.day == now.day;
        tasks.add(CareTaskItem(
          id: 'mist-${up.plantId}',
          plantId: up.plantId,
          type: 'mist',
          title: 'Mist ${plant.name}',
          subtitle: 'Every ${plant.mistIntervalDays} days • Humidity boost',
          daysFromToday: mistedToday ? 0 : md,
          completed: mistedToday,
        ));
      }

      final fd = up.daysUntilFertilize(plant);
      final now = DateTime.now();
      final fertToday = up.lastFertilized.year == now.year &&
          up.lastFertilized.month == now.month &&
          up.lastFertilized.day == now.day;
      if (fd <= 7 || fertToday) {
        tasks.add(CareTaskItem(
          id: 'fert-${up.plantId}',
          plantId: up.plantId,
          type: 'fertilize',
          title: 'Fertilize ${plant.name}',
          subtitle: plant.fertilizerSchedule,
          daysFromToday: fertToday ? 0 : fd,
          completed: fertToday,
        ));
      }
    }
    tasks.sort((a, b) => a.daysFromToday.compareTo(b.daysFromToday));
    return tasks;
  }

  int get plantsNeedingWaterCount {
    var count = 0;
    for (final up in _userPlants) {
      if (up.needsWater(findPlantById(up.plantId))) count++;
    }
    return count;
  }

  int get careStreakDays => (_totalTasksDone ~/ 2).clamp(1, 99);
}
