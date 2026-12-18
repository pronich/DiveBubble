import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../domain/dive_links.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../buddies/views/buddy_actions.dart';
import '../../buddies/views/qr_widgets.dart';
import '../view_models/profile_view_model.dart';
import 'dive_photo.dart';

/// A 4:5 picture of a dive to post anywhere: over the photo, or over the depth chart.
class ShareDivePage extends StatefulWidget {
  const ShareDivePage({super.key, required this.viewModel, required this.entry, required this.number});

  final ProfileViewModel viewModel;
  final DiveLogEntry entry;
  final int number;

  @override
  State<ShareDivePage> createState() => _ShareDivePageState();
}

class _ShareDivePageState extends State<ShareDivePage> {
  final _card = GlobalKey();
  late bool _photo = widget.entry.hasPhoto;
  bool _names = false;
  bool _sharing = false;

  /// First names of everyone on the dive, linked or typed in, once each.
  List<String> get _buddyNames {
    final out = <String>[];
    void add(String name) {
      final first = firstNameOf(name);
      if (first.isNotEmpty && !out.contains(first)) out.add(first);
    }

    for (final m in widget.entry.groupMembers) {
      if (m.userId != widget.viewModel.userId) add(m.name);
    }
    for (final b in widget.entry.buddies) {
      add(b.name);
    }
    return out;
  }

  Future<void> _share(BuildContext buttonContext) async {
    final box = buttonContext.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize ? null : box.localToGlobal(Offset.zero) & box.size;
    setState(() => _sharing = true);
    try {
      final boundary = _card.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1080 / DiveShareCard.width);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/dive-${widget.number}.png');
      await file.writeAsBytes(bytes!.buffer.asUint8List(), flush: true);
      await SharePlus.instance.share(
        ShareParams(files: [XFile(file.path, mimeType: 'image/png')], sharePositionOrigin: origin),
      );
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final names = _buddyNames;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.shareDiveTitle)),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              children: [
                if (widget.entry.hasPhoto)
                  PillSwitch(
                    labels: [l10n.shareCardPhoto, l10n.shareCardChart],
                    index: _photo ? 0 : 1,
                    onChanged: (i) => setState(() => _photo = i == 0),
                  ),
                const SizedBox(height: 20),
                Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [BoxShadow(color: Color(0x38061F4A), blurRadius: 24, offset: Offset(0, 8))],
                    ),
                    child: RepaintBoundary(
                      key: _card,
                      child: DiveShareCard(
                        entry: widget.entry,
                        number: widget.number,
                        photo: _photo,
                        buddies: _names ? names : const [],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                if (names.isNotEmpty)
                  Material(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(14),
                    clipBehavior: Clip.antiAlias,
                    child: SwitchListTile.adaptive(
                      value: _names,
                      onChanged: (v) => setState(() => _names = v),
                      title: Text(l10n.buddyNamesOnCard, style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(l10n.hiddenByDefault),
                    ),
                  ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Builder(
                  builder: (buttonContext) => SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      icon: _sharing
                          ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.ios_share),
                      label: Text(l10n.shareImageAction),
                      onPressed: _sharing ? null : () => _share(buttonContext),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: TextButton(
                    onPressed: () => openDiveQr(context, widget.viewModel, entryId: widget.entry.id),
                    child: Text(l10n.divedTogetherShowQr),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The card itself. Same colours in light and dark: it leaves the app as a picture.
class DiveShareCard extends StatelessWidget {
  const DiveShareCard({super.key, required this.entry, required this.number, required this.photo, this.buddies = const []});

  static const width = 304.0;
  static const height = 380.0;
  static const _navy = Color(0xFF061F4A);

  final DiveLogEntry entry;
  final int number;
  final bool photo;
  final List<String> buddies;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final serif = theme.textTheme.headlineSmall?.fontFamily;
    const white = Colors.white;
    final small = TextStyle(color: white, fontSize: 13, fontWeight: FontWeight.w600, fontFamily: theme.textTheme.bodyMedium?.fontFamily);

    final top = Row(
      children: [
        Expanded(child: Text(l10n.diveNumberTitle(number), style: small)),
        Text('DiveBubble', style: TextStyle(color: white, fontSize: 14, fontFamily: serif)),
      ],
    );
    final place = [?entry.country, formatDiveDate(entry.localTime, l10n.localeName)].join(' · ');
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          entry.siteName ?? entry.country ?? l10n.diveNumberTitle(number),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: small.copyWith(fontSize: 26, fontWeight: FontWeight.w700, height: 1.15),
        ),
        const SizedBox(height: 4),
        Text(place, style: small.copyWith(fontWeight: FontWeight.w400)),
      ],
    );
    Widget stat(String value, String label) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          strutStyle: const StrutStyle(fontSize: 22, height: 1.2, forceStrutHeight: true),
          style: TextStyle(color: white, fontSize: 22, fontFamily: serif),
        ),
        Text(label, style: small.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: const Color(0xFFD8E5F7))),
      ],
    );
    final foot = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 22,
          children: [
            if (entry.maxDepthM != null)
              stat(l10n.metersShort(formatDecimal(entry.maxDepthM!, l10n.localeName)), l10n.cardDepthLabel),
            if (entry.durationMinutes != null) stat(l10n.minutesShort(entry.durationMinutes!), l10n.cardTimeLabel),
            if (entry.minTemperatureC != null) stat('${entry.minTemperatureC!.round()}°C', l10n.cardWaterLabel),
          ],
        ),
        if (buddies.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.cardTogether(buddies.join(', ')), style: small.copyWith(fontWeight: FontWeight.w400)),
        ],
      ],
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: width,
        height: height,
        child: photo && entry.hasPhoto
            ? Stack(
                fit: StackFit.expand,
                children: [
                  DivePhoto(entry: entry, decodeWidth: 1080),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0, .25, .45, .78],
                        colors: [Color(0x73061F4A), Color(0x00061F4A), Color(0x26061F4A), Color(0xEB061F4A)],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [top, const Spacer(), title, const SizedBox(height: 12), foot],
                    ),
                  ),
                ],
              )
            : ColoredBox(
                color: _navy,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: const EdgeInsets.fromLTRB(18, 16, 18, 0), child: top),
                    Padding(padding: const EdgeInsets.fromLTRB(18, 14, 18, 0), child: title),
                    Expanded(
                      child: entry.profileSamples.length >= 2
                          ? Center(
                              child: SizedBox(
                                height: 150,
                                width: double.infinity,
                                child: CustomPaint(painter: _DepthPainter(entry.profileSamples)),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                    Padding(padding: const EdgeInsets.fromLTRB(18, 0, 18, 18), child: foot),
                  ],
                ),
              ),
      ),
    );
  }
}

/// Water from blue to dark with the depth profile as a white line, as on the dive page.
class _DepthPainter extends CustomPainter {
  _DepthPainter(this.samples);

  final List<DiveProfileSample> samples;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1B74D0), Color(0xFF0B3D91), Color(0xFF061F4A)],
        ).createShader(rect),
    );
    final end = samples.last.offsetSeconds.toDouble();
    final deepest = samples.fold<double>(0, (m, s) => s.depthM > m ? s.depthM : m);
    if (end <= 0 || deepest <= 0) return;
    final path = Path();
    for (final (i, s) in samples.indexed) {
      final p = Offset(s.offsetSeconds / end * size.width, 3 + s.depthM / deepest * (size.height - 16));
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_DepthPainter old) => old.samples != samples;
}
