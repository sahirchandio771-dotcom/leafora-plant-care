class CareSupply {
  final String name;
  final String category; // Soil, Tool, Pot, Nutrient, Protection
  final String purpose;
  final String iconKey; // water, soil, pot, shears, mist, fertilizer, neem, cloth, meter, tray, moss, gloves

  const CareSupply({
    required this.name,
    required this.category,
    required this.purpose,
    required this.iconKey,
  });
}

class PlantIssue {
  final String symptom;
  final String cause;
  final String fix;

  const PlantIssue({
    required this.symptom,
    required this.cause,
    required this.fix,
  });
}

class Plant {
  final String id;
  final String name;
  final String scientificName;
  final String commonAlias;
  final String imageAsset;
  final List<String> categories;
  final String difficulty; // Easy, Moderate, Attentive
  final String origin;
  final String maxHeight;
  final String growthRate;
  final int waterIntervalDays;
  final int waterAmountMl;
  final String waterShort;
  final String waterGuide;
  final String lightShort;
  final String lightGuide;
  final String tempRangeC;
  final int minTempC;
  final int maxTempC;
  final String humidityRange;
  final String humidityGuide;
  final int mistIntervalDays; // 0 means do not mist
  final int fertilizeIntervalDays;
  final String soilRecipe;
  final String soilGuide;
  final String fertilizerSchedule;
  final String fertilizerGuide;
  final String pruningGuide;
  final String repottingGuide;
  final String propagationGuide;
  final bool petFriendly;
  final String petNote;
  final bool airPurifying;
  final String description;
  final List<String> careTips;
  final List<CareSupply> supplies;
  final List<PlantIssue> problems;
  final Map<String, String> seasonalCare;

  const Plant({
    required this.id,
    required this.name,
    required this.scientificName,
    required this.commonAlias,
    required this.imageAsset,
    required this.categories,
    required this.difficulty,
    required this.origin,
    required this.maxHeight,
    required this.growthRate,
    required this.waterIntervalDays,
    required this.waterAmountMl,
    required this.waterShort,
    required this.waterGuide,
    required this.lightShort,
    required this.lightGuide,
    required this.tempRangeC,
    required this.minTempC,
    required this.maxTempC,
    required this.humidityRange,
    required this.humidityGuide,
    required this.mistIntervalDays,
    required this.fertilizeIntervalDays,
    required this.soilRecipe,
    required this.soilGuide,
    required this.fertilizerSchedule,
    required this.fertilizerGuide,
    required this.pruningGuide,
    required this.repottingGuide,
    required this.propagationGuide,
    required this.petFriendly,
    required this.petNote,
    required this.airPurifying,
    required this.description,
    required this.careTips,
    required this.supplies,
    required this.problems,
    required this.seasonalCare,
  });

  String formatWaterVolume(bool useOz) {
    if (!useOz) return '$waterAmountMl ml';
    final oz = (waterAmountMl / 29.5735).round();
    return '${oz < 1 ? 1 : oz} oz';
  }

  String formatTemp(bool useFahrenheit) {
    if (!useFahrenheit) return tempRangeC;
    final lo = ((minTempC * 9 / 5) + 32).round();
    final hi = ((maxTempC * 9 / 5) + 32).round();
    return '$lo–$hi°F';
  }
}

class UserPlant {
  final String plantId;
  final String nickname;
  final String room;
  final DateTime addedAt;
  final DateTime lastWatered;
  final DateTime lastFertilized;
  final DateTime lastMisted;

  const UserPlant({
    required this.plantId,
    required this.nickname,
    required this.room,
    required this.addedAt,
    required this.lastWatered,
    required this.lastFertilized,
    required this.lastMisted,
  });

  int daysUntilWater(Plant plant) {
    final next = DateTime(lastWatered.year, lastWatered.month, lastWatered.day)
        .add(Duration(days: plant.waterIntervalDays));
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return next.difference(today).inDays;
  }

  int daysSinceWatered() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lw = DateTime(lastWatered.year, lastWatered.month, lastWatered.day);
    final diff = today.difference(lw).inDays;
    return diff < 0 ? 0 : diff;
  }

  int daysUntilFertilize(Plant plant) {
    final next = DateTime(lastFertilized.year, lastFertilized.month, lastFertilized.day)
        .add(Duration(days: plant.fertilizeIntervalDays));
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return next.difference(today).inDays;
  }

  int daysUntilMist(Plant plant) {
    if (plant.mistIntervalDays <= 0) return 999;
    final next = DateTime(lastMisted.year, lastMisted.month, lastMisted.day)
        .add(Duration(days: plant.mistIntervalDays));
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return next.difference(today).inDays;
  }

  bool needsWater(Plant plant) => daysUntilWater(plant) <= 0;

  String statusLabel(Plant plant) {
    final d = daysUntilWater(plant);
    if (d < 0) return 'Needs water';
    if (d == 0) return 'Water today';
    return 'Healthy';
  }

  UserPlant copyWith({
    String? nickname,
    String? room,
    DateTime? lastWatered,
    DateTime? lastFertilized,
    DateTime? lastMisted,
  }) {
    return UserPlant(
      plantId: plantId,
      nickname: nickname ?? this.nickname,
      room: room ?? this.room,
      addedAt: addedAt,
      lastWatered: lastWatered ?? this.lastWatered,
      lastFertilized: lastFertilized ?? this.lastFertilized,
      lastMisted: lastMisted ?? this.lastMisted,
    );
  }

  Map<String, dynamic> toJson() => {
        'plantId': plantId,
        'nickname': nickname,
        'room': room,
        'addedAt': addedAt.toIso8601String(),
        'lastWatered': lastWatered.toIso8601String(),
        'lastFertilized': lastFertilized.toIso8601String(),
        'lastMisted': lastMisted.toIso8601String(),
      };

  factory UserPlant.fromJson(Map<String, dynamic> json) => UserPlant(
        plantId: json['plantId'] as String,
        nickname: (json['nickname'] as String?) ?? '',
        room: (json['room'] as String?) ?? 'Living Room',
        addedAt: DateTime.tryParse((json['addedAt'] as String?) ?? '') ?? DateTime.now(),
        lastWatered:
            DateTime.tryParse((json['lastWatered'] as String?) ?? '') ?? DateTime.now(),
        lastFertilized:
            DateTime.tryParse((json['lastFertilized'] as String?) ?? '') ?? DateTime.now(),
        lastMisted:
            DateTime.tryParse((json['lastMisted'] as String?) ?? '') ?? DateTime.now(),
      );
}

class CareTaskItem {
  final String id;
  final String plantId;
  final String type; // water, mist, fertilize, clean
  final String title;
  final String subtitle;
  final int daysFromToday; // <= 0 today, > 0 upcoming
  final bool completed;

  const CareTaskItem({
    required this.id,
    required this.plantId,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.daysFromToday,
    required this.completed,
  });
}

class GrowthLogEntry {
  final String id;
  final String plantId;
  final DateTime date;
  final String action; // Watered, Fertilized, Misted, Pruned, Repotted, Note
  final String note;
  final double? heightCm;

  const GrowthLogEntry({
    required this.id,
    required this.plantId,
    required this.date,
    required this.action,
    required this.note,
    this.heightCm,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'plantId': plantId,
        'date': date.toIso8601String(),
        'action': action,
        'note': note,
        'heightCm': heightCm,
      };

  factory GrowthLogEntry.fromJson(Map<String, dynamic> json) => GrowthLogEntry(
        id: json['id'] as String,
        plantId: json['plantId'] as String,
        date: DateTime.tryParse((json['date'] as String?) ?? '') ?? DateTime.now(),
        action: json['action'] as String,
        note: json['note'] as String,
        heightCm: (json['heightCm'] as num?)?.toDouble(),
      );
}

class CareGuideArticle {
  final String title;
  final String subtitle;
  final String iconKey;
  final List<String> points;

  const CareGuideArticle({
    required this.title,
    required this.subtitle,
    required this.iconKey,
    required this.points,
  });
}
