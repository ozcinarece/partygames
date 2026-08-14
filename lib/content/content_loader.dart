import 'dart:convert';
import 'package:flutter/services.dart';
import '../core/models.dart';

/// Bir kelime havuzu (kategori). Birden çok oyun aynı havuzu kullanabilir
/// (ör. "locations" hem Ajan'da hem Bomba'da).
class WordPool {
  final String id;
  final LocalizedText name;
  final List<String> games;
  final List<LocalizedText> items;

  const WordPool({
    required this.id,
    required this.name,
    required this.games,
    required this.items,
  });

  factory WordPool.fromJson(Map<String, dynamic> json) => WordPool(
        id: json['id'] as String,
        name: LocalizedText.fromJson(json['name'] as Map<String, dynamic>),
        games: (json['games'] as List).cast<String>(),
        items: (json['items'] as List)
            .map((e) => LocalizedText.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

class ContentLoader {
  static List<WordPool>? _cache;

  /// Havuzları yükler; [gameId] verilirse o oyuna uygun olanları döner.
  static Future<List<WordPool>> loadPools({String? gameId}) async {
    if (_cache == null) {
      final raw = await rootBundle.loadString('assets/content/spy_pools.json');
      final json = jsonDecode(raw) as Map<String, dynamic>;
      _cache = (json['pools'] as List)
          .map((e) => WordPool.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    if (gameId == null) return _cache!;
    return _cache!.where((p) => p.games.contains(gameId)).toList();
  }
}
