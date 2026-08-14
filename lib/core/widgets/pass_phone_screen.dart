import 'package:flutter/material.dart';
import '../models.dart';
import '../strings.dart';
import '../theme.dart';

/// "Telefonu X'e ver" ara ekranı.
/// Sıradaki oyuncu "Benim, göster" diyene kadar gizli içerik açılmaz.
class PassPhoneScreen extends StatelessWidget {
  final Player player;
  final GameLang lang;
  final VoidCallback onConfirm;

  const PassPhoneScreen({
    super.key,
    required this.player,
    required this.lang,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            L.t('pass_phone_to', lang),
            style: const TextStyle(fontSize: 20, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Text(
            player.name,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w800,
              color: AppTheme.accent2,
            ),
          ),
          const SizedBox(height: 48),
          ElevatedButton(
            onPressed: onConfirm,
            child: Text(L.t('i_am', lang)),
          ),
        ],
      ),
    );
  }
}
