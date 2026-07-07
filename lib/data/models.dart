import 'package:latlong2/latlong.dart';

/// Доменные модели Jadiger (Алтын Орда тарихы).
///
/// Данные моковые — иллюстрируют структуру, которая в проде будет
/// загружаться из графовой БД (см. README «Graph-based Operations»).
/// Исторические факты — общеизвестные, нейтральные.

/// Категория микро-learning контента.
enum LearnCategory {
  /// Кезеңдер (исторические периоды).
  period,
  /// Хандар (правители).
  khan,
  /// Шайқастар (сражения).
  battle,
  /// Мәдениет (культура).
  culture,
}

/// Расширение для казахских подписей категорий.
extension LearnCategoryX on LearnCategory {
  /// Подпись на казахском для фильтра/чипа.
  String get kkLabel => switch (this) {
        LearnCategory.period => 'Кезеңдер',
        LearnCategory.khan => 'Хандар',
        LearnCategory.battle => 'Шайқастар',
        LearnCategory.culture => 'Мәдениет',
      };

  /// Иконка категории (Material Symbols).
  String get outlineIcon => switch (this) {
        LearnCategory.period => 'schedule',
        LearnCategory.khan => 'workspace_premium',
        LearnCategory.battle => 'shield',
        LearnCategory.culture => 'auto_stories',
      };
}

/// Географическая точка исторического события для карты Leaflet.
///
/// Из README: координаты из графовой БД → динамикалық карта.
class GeoPoint {
  const GeoPoint({
    required this.name,
    required this.position,
    required this.description,
  });

  final String name;
  final LatLng position;
  final String description;
}

/// Базовый интерфейс единицы микро-learning контента.
abstract class LearnItem {
  String get id;
  String get title;
  String get subtitle;
  String get summary;
  List<String> get body;
  LearnCategory get category;
  GeoPoint? get geo;
}

/// Исторический период (Кезең).
class Period implements LearnItem {
  const Period({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.years,
    required this.summary,
    required this.body,
    this.geo,
  });

  final String years;

  @override
  final String id;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String summary;
  @override
  final List<String> body;
  @override
  final GeoPoint? geo;

  @override
  LearnCategory get category => LearnCategory.period;
}

/// Хан (правитель).
class Khan implements LearnItem {
  const Khan({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.reign,
    required this.summary,
    required this.body,
    this.geo,
  });

  final String reign;

  @override
  final String id;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String summary;
  @override
  final List<String> body;
  @override
  final GeoPoint? geo;

  @override
  LearnCategory get category => LearnCategory.khan;
}

/// Шайқас (сражение).
class Battle implements LearnItem {
  const Battle({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.year,
    required this.summary,
    required this.body,
    this.geo,
  });

  final String year;

  @override
  final String id;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String summary;
  @override
  final List<String> body;
  @override
  final GeoPoint? geo;

  @override
  LearnCategory get category => LearnCategory.battle;
}

/// Мәдениет (культурный объект / явление).
class CultureItem implements LearnItem {
  const CultureItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.summary,
    required this.body,
    this.geo,
  });

  @override
  final String id;
  @override
  final String title;
  @override
  final String subtitle;
  @override
  final String summary;
  @override
  final List<String> body;
  @override
  final GeoPoint? geo;

  @override
  LearnCategory get category => LearnCategory.culture;
}

/// Вопрос для Jadiger Battle.
///
/// Из README: ЖИ генерирует вопрос по теме Алтын Орды → два игрока отвечают
/// голосом → Alem STT → LLM-оценка.
class BattleQuestion {
  const BattleQuestion({
    required this.id,
    required this.category,
    required this.question,
    required this.hint,
    required this.keyFacts,
    this.geo,
  });

  final String id;
  final LearnCategory category;
  final String question;
  final String hint;

  /// Ключевые факты, которые LLM ищет в ответе (мок-критерии оценки).
  final List<String> keyFacts;
  final GeoPoint? geo;
}

/// Строка лидерборда.
class LeaderboardEntry {
  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.score,
    required this.battles,
    required this.accuracy,
    this.category,
  });

  final int rank;
  final String name;
  final int score;
  final int battles;
  /// 0.0..1.0.
  final double accuracy;
  final LearnCategory? category;
}
