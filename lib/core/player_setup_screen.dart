import 'package:flutter/material.dart';
import 'models.dart';
import 'strings.dart';
import 'theme.dart';

/// Ortak oyuncu giriş ekranı. Her oyun bunu kendi min/max limitleriyle çağırır.
class PlayerSetupScreen extends StatefulWidget {
  final GameLang lang;
  final int minPlayers;
  final int maxPlayers;
  final void Function(List<Player>) onDone;

  const PlayerSetupScreen({
    super.key,
    required this.lang,
    required this.minPlayers,
    required this.maxPlayers,
    required this.onDone,
  });

  @override
  State<PlayerSetupScreen> createState() => _PlayerSetupScreenState();
}

class _PlayerSetupScreenState extends State<PlayerSetupScreen> {
  final List<String> _names = [];
  final _controller = TextEditingController();

  void _add() {
    final name = _controller.text.trim();
    if (name.isEmpty || _names.length >= widget.maxPlayers) return;
    setState(() {
      _names.add(name);
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lang = widget.lang;
    final canStart = _names.length >= widget.minPlayers;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${L.t('players', lang)} (${_names.length}/${widget.maxPlayers})',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onSubmitted: (_) => _add(),
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: L.t('player_name_hint', lang),
                    filled: true,
                    fillColor: AppTheme.card,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: _add,
                icon: const Icon(Icons.add),
                style: IconButton.styleFrom(backgroundColor: AppTheme.accent),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              itemCount: _names.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) => Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.accent.withOpacity(0.25),
                    child: Text('${i + 1}'),
                  ),
                  title: Text(_names[i]),
                  trailing: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white38),
                    onPressed: () => setState(() => _names.removeAt(i)),
                  ),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: canStart
                ? () => widget.onDone(_names.map((n) => Player(n)).toList())
                : null,
            child: Text(canStart
                ? L.t('continue_', lang)
                : '${widget.minPlayers}+ ${L.t('min_players', lang)}'),
          ),
        ],
      ),
    );
  }
}
