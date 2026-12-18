import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Always dark on white, in both themes, so every camera reads it.
class WhiteQr extends StatelessWidget {
  const WhiteQr({super.key, required this.data, this.size = 264});

  final String data;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: QrImageView(
      data: data,
      size: size - 24,
      padding: EdgeInsets.zero,
      backgroundColor: Colors.white,
      eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Color(0xFF0C1F3F)),
      dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Color(0xFF0C1F3F)),
      semanticsLabel: 'QR',
    ),
  );
}

/// Two options side by side, the chosen one on a white pill.
class PillSwitch extends StatelessWidget {
  const PillSwitch({super.key, required this.labels, required this.index, required this.onChanged, this.onDark = false});

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final track = onDark ? Colors.white.withValues(alpha: 0.16) : scheme.surfaceContainerHighest;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: track, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: Semantics(
                selected: i == index,
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: i == index ? (onDark ? Colors.white : scheme.surface) : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: i == index
                            ? (onDark ? const Color(0xFF0B3D91) : scheme.primary)
                            : (onDark ? Colors.white : scheme.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

