import 'package:flutter/material.dart';
import '../core/models.dart';
import '../core/theme.dart';
import '../games/spy/spy_game.dart';

/// Oyun kataloğu. Yeni oyun eklemek için buraya bir GameDefinition
/// ve _openGame'e bir route eklemek yeterli.
const List<GameDefinition> kGames = [
  GameDefinition(
    id: 'spy',
    name: {'tr': 'Ajan', 'en': 'Spy'},
    tagline: {
      'tr': 'Aranızda kelimeyi bilmeyen biri var...',
      'en': "Someone among you doesn't know the word..."
    },
    minPlayers: 3,
    maxPlayers: 12,
    available: true,
  ),
  GameDefinition(
    id: 'taboo',
    name: {'tr': 'Tabu', 'en': 'Taboo'},
    tagline: {
      'tr': 'Yasaklı kelimeleri kullanmadan anlat!',
      'en': 'Describe without the forbidden words!'
    },
    minPlayers: 4,
    maxPlayers: 12,
  ),
  GameDefinition(
    id: 'werewolf',
    name: {'tr': 'Vampir Köylü', 'en': 'Werewolf'},
    tagline: {
      'tr': 'Roller dağıtılsın, gece başlasın.',
      'en': 'Deal the roles, let the night begin.'
    },
    minPlayers: 5,
    maxPlayers: 16,
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openGame(BuildContext context, GameDefinition game) {
    if (!game.available) return;
    switch (game.id) {
      case 'spy':
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const SpyGameScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('🎉 Party Games',
                  style:
                      TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              const Text('Parti Oyunları',
                  style: TextStyle(fontSize: 16, color: Colors.white54)),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: kGames.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, i) {
                    final game = kGames[i];
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        title: Row(
                          children: [
                            Text(game.name['tr']!,
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w800)),
                            const SizedBox(width: 8),
                            if (!game.available)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color:
                                      AppTheme.accent2.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text('Yakında',
                                    style: TextStyle(
                                        fontSize: 12,
                                        color: AppTheme.accent2)),
                              ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            '${game.tagline['tr']!}\n${game.minPlayers}–${game.maxPlayers} kişi',
                            style:
                                const TextStyle(color: Colors.white54),
                          ),
                        ),
                        trailing: game.available
                            ? const Icon(Icons.play_circle_fill,
                                color: AppTheme.accent, size: 36)
                            : null,
                        onTap: () => _openGame(context, game),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
