/// Ortak modeller — tüm oyunlar bu yapıları kullanır.

enum GameLang { tr, en }

extension GameLangX on GameLang {
  String get code => this == GameLang.tr ? 'tr' : 'en';
  String get label => this == GameLang.tr ? 'Türkçe' : 'English';
}

class Player {
  final String name;
  const Player(this.name);
}

/// Ana menüde listelenen oyun tanımı.
/// Yeni oyun eklemek = yeni bir GameDefinition + oyun akışı widget'ı.
class GameDefinition {
  final String id;
  final Map<String, String> name; // {"tr": ..., "en": ...}
  final Map<String, String> tagline;
  final int minPlayers;
  final int maxPlayers;
  final bool available; // false => "Yakında"

  const GameDefinition({
    required this.id,
    required this.name,
    required this.tagline,
    required this.minPlayers,
    required this.maxPlayers,
    this.available = false,
  });
}

/// Çift dilli metin: {"tr": "...", "en": "..."}
/// Bir dilde içerik yoksa diğerine düşer (onlyLang senaryosu).
class LocalizedText {
  final Map<String, String> values;
  const LocalizedText(this.values);

  factory LocalizedText.fromJson(Map<String, dynamic> json) =>
      LocalizedText(json.map((k, v) => MapEntry(k, v.toString())));

  String get(GameLang lang) =>
      values[lang.code] ?? values.values.firstOrNull ?? '';
}
