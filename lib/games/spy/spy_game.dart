import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../../content/content_loader.dart';
import '../../core/models.dart';
import '../../core/player_setup_screen.dart';
import '../../core/strings.dart';
import '../../core/theme.dart';
import '../../core/widgets/hold_to_reveal.dart';
import '../../core/widgets/pass_phone_screen.dart';

/// ─────────────────────────────────────────────────────────────
/// AJAN (Spy) — pass & play akışı
/// Fazlar: setup → reveal (elden ele) → discussion (timer) → vote → result
/// ─────────────────────────────────────────────────────────────

enum _Phase { setup, players, reveal, discussion, vote, result }

class SpyGameScreen extends StatefulWidget {
  const SpyGameScreen({super.key});

  @override
  State<SpyGameScreen> createState() => _SpyGameScreenState();
}

class _SpyGameScreenState extends State<SpyGameScreen> {
  _Phase _phase = _Phase.setup;

  // Ayarlar
  GameLang _lang = GameLang.tr;
  List<WordPool> _pools = [];
  WordPool? _selectedPool;
  int _minutes = 5;

  // Oturum durumu
  List<Player> _players = [];
  int _spyIndex = -1;
  String _word = '';
  int _revealIndex = 0;
  bool _showingSecret = false;
  int? _votedIndex;

  // Timer
  Timer? _timer;
  int _secondsLeft = 0;

  @override
  void initState() {
    super.initState();
    ContentLoader.loadPools(gameId: 'spy').then((pools) {
      setState(() {
        _pools = pools;
        _selectedPool = pools.firstOrNull;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startGame(List<Player> players) {
    final rng = Random();
    final pool = _selectedPool!;
    setState(() {
      _players = players;
      _spyIndex = rng.nextInt(players.length);
      _word = pool.items[rng.nextInt(pool.items.length)].get(_lang);
      _revealIndex = 0;
      _showingSecret = false;
      _votedIndex = null;
      _phase = _Phase.reveal;
    });
  }

  void _startDiscussion() {
    _secondsLeft = _minutes * 60;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() {
          _secondsLeft = 0;
          _phase = _Phase.vote;
        });
      } else {
        setState(() => _secondsLeft--);
      }
    });
    setState(() => _phase = _Phase.discussion);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_lang == GameLang.tr ? 'Ajan' : 'Spy'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(child: _body()),
    );
  }

  Widget _body() {
    switch (_phase) {
      case _Phase.setup:
        return _setupView();
      case _Phase.players:
        return PlayerSetupScreen(
          lang: _lang,
          minPlayers: 3,
          maxPlayers: 12,
          onDone: _startGame,
        );
      case _Phase.reveal:
        return _revealView();
      case _Phase.discussion:
        return _discussionView();
      case _Phase.vote:
        return _voteView();
      case _Phase.result:
        return _resultView();
    }
  }

  // ── Kurulum: dil, kategori, süre ──────────────────────────
  Widget _setupView() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(L.t('language', _lang),
              style: const TextStyle(fontSize: 16, color: Colors.white70)),
          const SizedBox(height: 8),
          SegmentedButton<GameLang>(
            segments: GameLang.values
                .map((l) =>
                    ButtonSegment(value: l, label: Text(l.label)))
                .toList(),
            selected: {_lang},
            onSelectionChanged: (s) => setState(() => _lang = s.first),
          ),
          const SizedBox(height: 24),
          Text(L.t('category', _lang),
              style: const TextStyle(fontSize: 16, color: Colors.white70)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: _pools
                .map((p) => ChoiceChip(
                      label: Text(p.name.get(_lang)),
                      selected: _selectedPool?.id == p.id,
                      onSelected: (_) => setState(() => _selectedPool = p),
                    ))
                .toList(),
          ),
          const SizedBox(height: 24),
          Text('${L.t('duration', _lang)}: $_minutes ${L.t('minutes_short', _lang)}',
              style: const TextStyle(fontSize: 16, color: Colors.white70)),
          Slider(
            value: _minutes.toDouble(),
            min: 2,
            max: 10,
            divisions: 8,
            activeColor: AppTheme.accent,
            onChanged: (v) => setState(() => _minutes = v.round()),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: _selectedPool == null
                ? null
                : () => setState(() => _phase = _Phase.players),
            child: Text(L.t('continue_', _lang)),
          ),
        ],
      ),
    );
  }

  // ── Rol dağıtımı: elden ele ───────────────────────────────
  Widget _revealView() {
    final player = _players[_revealIndex];

    if (!_showingSecret) {
      return PassPhoneScreen(
        player: player,
        lang: _lang,
        onConfirm: () => setState(() => _showingSecret = true),
      );
    }

    final isSpy = _revealIndex == _spyIndex;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(player.name,
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 24),
          HoldToReveal(
            holdLabel: L.t('hold_to_see', _lang),
            secret: isSpy
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(L.t('you_are_spy', _lang),
                          style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.accent)),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(L.t('spy_hint', _lang),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white70)),
                      ),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(L.t('secret_word', _lang),
                          style: const TextStyle(color: Colors.white54)),
                      const SizedBox(height: 8),
                      Text(_word,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: AppTheme.accent2)),
                    ],
                  ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              if (_revealIndex == _players.length - 1) {
                setState(() => _phase = _Phase.discussion);
                _startDiscussion();
              } else {
                setState(() {
                  _revealIndex++;
                  _showingSecret = false;
                });
              }
            },
            child: Text(L.t('got_it', _lang)),
          ),
        ],
      ),
    );
  }

  // ── Tartışma: geri sayım ──────────────────────────────────
  Widget _discussionView() {
    final m = (_secondsLeft ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsLeft % 60).toString().padLeft(2, '0');
    final urgent = _secondsLeft <= 30;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('$m:$s',
            style: TextStyle(
                fontSize: 88,
                fontWeight: FontWeight.w900,
                color: urgent ? AppTheme.accent : Colors.white)),
        const SizedBox(height: 40),
        TextButton(
          onPressed: () {
            _timer?.cancel();
            setState(() => _phase = _Phase.vote);
          },
          child: Text(L.t('vote_title', _lang),
              style: const TextStyle(color: AppTheme.accent2, fontSize: 16)),
        ),
      ],
    );
  }

  // ── Oylama ────────────────────────────────────────────────
  Widget _voteView() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(L.t('vote_title', _lang),
              textAlign: TextAlign.center,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(L.t('vote_hint', _lang),
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white54)),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: _players.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (_, i) => Card(
                color: _votedIndex == i
                    ? AppTheme.accent.withOpacity(0.3)
                    : AppTheme.card,
                child: ListTile(
                  title: Text(_players[i].name),
                  trailing: _votedIndex == i
                      ? const Icon(Icons.how_to_vote, color: AppTheme.accent2)
                      : null,
                  onTap: () => setState(() => _votedIndex = i),
                ),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: _votedIndex == null
                ? null
                : () => setState(() => _phase = _Phase.result),
            child: Text(L.t('reveal_result', _lang)),
          ),
        ],
      ),
    );
  }

  // ── Sonuç ─────────────────────────────────────────────────
  Widget _resultView() {
    final crewWins = _votedIndex == _spyIndex;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            crewWins ? L.t('crew_wins', _lang) : L.t('spy_wins', _lang),
            textAlign: TextAlign.center,
            style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w900,
                color: crewWins ? AppTheme.good : AppTheme.accent),
          ),
          if (!crewWins) ...[
            const SizedBox(height: 8),
            Text(L.t('spy_escaped', _lang),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70)),
          ],
          const SizedBox(height: 32),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                      '${L.t('spy_was', _lang)}: ${_players[_spyIndex].name}',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text('${L.t('word_was', _lang)}: $_word',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.accent2)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => setState(() {
              _phase = _Phase.setup;
            }),
            child: Text(L.t('play_again', _lang)),
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(L.t('back_home', _lang),
                style: const TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
