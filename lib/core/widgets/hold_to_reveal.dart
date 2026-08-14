import 'package:flutter/material.dart';
import '../theme.dart';

/// Basılı tutunca [secret] görünür, bırakınca gizlenir.
/// Tüm gizli rol/kelime ekranlarının ortak parçası.
class HoldToReveal extends StatefulWidget {
  final Widget secret;
  final String holdLabel;
  const HoldToReveal({super.key, required this.secret, required this.holdLabel});

  @override
  State<HoldToReveal> createState() => _HoldToRevealState();
}

class _HoldToRevealState extends State<HoldToReveal> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _revealed = true),
      onTapUp: (_) => setState(() => _revealed = false),
      onTapCancel: () => setState(() => _revealed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 260,
        width: double.infinity,
        decoration: BoxDecoration(
          color: _revealed ? AppTheme.card : AppTheme.accent.withOpacity(0.15),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _revealed ? AppTheme.accent2 : AppTheme.accent,
            width: 2,
          ),
        ),
        child: Center(
          child: _revealed
              ? widget.secret
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.fingerprint,
                        size: 64, color: AppTheme.accent),
                    const SizedBox(height: 12),
                    Text(
                      widget.holdLabel,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
