import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../profile/view_models/profile_view_model.dart';
import '../../profile/views/buddy_chip.dart';
import '../../profile/views/dive_photo.dart';
import 'buddy_actions.dart';
import 'qr_widgets.dart';

/// "Dived together": shows a dive's QR to the group, or scans a buddy's.
class DiveQrPage extends StatefulWidget {
  const DiveQrPage({super.key, required this.viewModel, this.entryId, this.startScanning = false});

  final ProfileViewModel viewModel;

  /// The dive to show; the latest one when null.
  final String? entryId;
  final bool startScanning;

  @override
  State<DiveQrPage> createState() => _DiveQrPageState();
}

class _DiveQrPageState extends State<DiveQrPage> {
  late bool _scanning = widget.startScanning;
  late String? _entryId = widget.entryId ?? widget.viewModel.diveLog.firstOrNull?.id;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dark = _scanning;
    final foreground = dark ? Colors.white : null;
    return Scaffold(
      backgroundColor: dark ? const Color(0xFF061F4A) : null,
      appBar: AppBar(
        backgroundColor: dark ? Colors.transparent : null,
        foregroundColor: foreground,
        title: Text(l10n.qrPageTitle, style: dark ? const TextStyle(color: Colors.white) : null),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
            child: PillSwitch(
              labels: [l10n.qrShowTab, l10n.qrScanTab],
              index: _scanning ? 1 : 0,
              onDark: dark,
              onChanged: (i) => setState(() => _scanning = i == 1),
            ),
          ),
          Expanded(
            child: _scanning
                ? _Scanner(viewModel: widget.viewModel)
                : ListenableBuilder(
                    listenable: widget.viewModel,
                    builder: (context, _) => _show(context, l10n),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _show(BuildContext context, AppLocalizations l10n) {
    final entry = widget.viewModel.diveLog.where((e) => e.id == _entryId).firstOrNull;
    if (entry == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Text(l10n.qrNoDivesYet, textAlign: TextAlign.center),
        ),
      );
    }
    return _ShowDive(
      key: ValueKey(entry.id),
      viewModel: widget.viewModel,
      entry: entry,
      onPickOther: () => _pickOther(context, l10n),
    );
  }

  Future<void> _pickOther(BuildContext context, AppLocalizations l10n) async {
    final dives = widget.viewModel.diveLog.take(50).toList();
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.6,
        builder: (context, controller) => ListView(
          controller: controller,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(l10n.chooseDiveTitle, style: Theme.of(context).textTheme.titleMedium),
            ),
            for (final e in dives)
              ListTile(
                selected: e.id == _entryId,
                title: Text(e.locationText ?? formatDiveDate(e.localTime, l10n.localeName)),
                subtitle: Text(_summary(e, l10n)),
                onTap: () => Navigator.of(context).pop(e.id),
              ),
          ],
        ),
      ),
    );
    if (picked != null) setState(() => _entryId = picked);
  }
}

String _summary(DiveLogEntry e, AppLocalizations l10n) => [
  formatDiveDate(e.localTime, l10n.localeName),
  if (e.maxDepthM != null) l10n.metersShort(formatDecimal(e.maxDepthM!, l10n.localeName)),
  if (e.durationMinutes != null) l10n.minutesShort(e.durationMinutes!),
].join(' · ');

class _ShowDive extends StatefulWidget {
  const _ShowDive({super.key, required this.viewModel, required this.entry, required this.onPickOther});

  final ProfileViewModel viewModel;
  final DiveLogEntry entry;
  final VoidCallback onPickOther;

  @override
  State<_ShowDive> createState() => _ShowDiveState();
}

class _ShowDiveState extends State<_ShowDive> {
  // Made on the phone the first time, so the code is there even offline.
  late final Future<String> _group = widget.viewModel.shareDive(widget.entry.id);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final entry = widget.entry;
    final secondary = theme.textTheme.bodySmall?.copyWith(fontSize: 13, color: theme.colorScheme.onSurfaceVariant);
    return FutureBuilder<String>(
      future: _group,
      builder: (context, snapshot) {
        final group = snapshot.data;
        final link = group == null ? null : diveLink(sharedDiveOf(widget.viewModel, entry, group));
        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            if (entry.hasPhoto) ...[
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: SizedBox.square(dimension: 52, child: DivePhoto(entry: entry, decodeWidth: 52)),
                              ),
                              const SizedBox(width: 12),
                            ],
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    entry.siteName ?? entry.country ?? l10n.diveLogTabTitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(fontSize: 16),
                                  ),
                                  Text(_summary(entry, l10n), style: secondary),
                                ],
                              ),
                            ),
                            TextButton(onPressed: widget.onPickOther, child: Text(l10n.qrOtherDive)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox.square(
                          dimension: 264,
                          child: link == null
                              ? const Center(child: CircularProgressIndicator())
                              : WhiteQr(data: link),
                        ),
                        const SizedBox(height: 16),
                        Text(l10n.qrHint, textAlign: TextAlign.center, style: secondary?.copyWith(fontSize: 14, height: 1.45)),
                      ],
                    ),
                  ),
                  if (entry.groupMembers.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(l10n.qrAlreadyInDive, style: theme.textTheme.titleSmall?.copyWith(fontSize: 15)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        for (final m in entry.groupMembers)
                          BuddyChip(
                            name: m.name,
                            avatarUrl: m.avatarUrl,
                            onTap: () => openBuddy(context, widget.viewModel, userId: m.userId, name: m.name),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Builder(
                builder: (context) => SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.ios_share),
                    label: Text(l10n.sendLinkAction),
                    onPressed: link == null ? null : () => shareText(context, l10n.diveShareText(link)),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Scanner extends StatefulWidget {
  const _Scanner({required this.viewModel});

  final ProfileViewModel viewModel;

  @override
  State<_Scanner> createState() => _ScannerState();
}

class _ScannerState extends State<_Scanner> {
  final _controller = MobileScannerController(formats: const [BarcodeFormat.qrCode]);
  bool _handled = false;
  String? _lastForeign;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    for (final barcode in capture.barcodes) {
      final text = barcode.rawValue;
      if (text == null) continue;
      final code = DiveBubbleCode.parse(text);
      if (code == null) {
        if (text != _lastForeign) {
          _lastForeign = text;
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context).qrNotOurs)));
        }
        continue;
      }
      _handled = true;
      _controller.stop();
      openCode(context, widget.viewModel, code, replace: true).whenComplete(() async {
        // Still here when nothing opened, e.g. one's own code: scan again after a moment.
        await Future<void>.delayed(const Duration(seconds: 2));
        if (!mounted) return;
        _handled = false;
        await _controller.start();
      });
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        const SizedBox(height: 48),
        Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox.square(
              dimension: 260,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  MobileScanner(
                    controller: _controller,
                    onDetect: _onDetect,
                    errorBuilder: (context, error) => ColoredBox(
                      color: Colors.black26,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Text(
                            l10n.qrCameraUnavailable,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const IgnorePointer(child: CustomPaint(painter: _CornersPainter())),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            l10n.qrScanPrompt,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            l10n.qrScanSubtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFFD8E5F7)),
          ),
        ),
      ],
    );
  }
}

/// White corner brackets around the viewfinder.
class _CornersPainter extends CustomPainter {
  const _CornersPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const arm = 38.0, r = 16.0, inset = 2.0;
    final w = size.width, h = size.height;
    for (final (x, y, dx, dy) in [(inset, inset, 1.0, 1.0), (w - inset, inset, -1.0, 1.0), (w - inset, h - inset, -1.0, -1.0), (inset, h - inset, 1.0, -1.0)]) {
      final path = Path()
        ..moveTo(x, y + dy * arm)
        ..lineTo(x, y + dy * r)
        ..arcToPoint(Offset(x + dx * r, y), radius: const Radius.circular(r), clockwise: dx * dy > 0)
        ..lineTo(x + dx * arm, y);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
