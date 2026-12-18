import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../domain/ascent_rate.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import '../../../core/theme/app_gradients.dart';

enum _Tab { temperature, ndl }

/// Depth on top, temperature or NDL / deco below; dragging over either one reads both at the same moment.
class DiveProfileChart extends StatefulWidget {
  const DiveProfileChart({super.key, required this.samples, this.maxDepthM});

  final List<DiveProfileSample> samples;

  /// The computer's own maximum, which can lie between two samples.
  final double? maxDepthM;

  @override
  State<DiveProfileChart> createState() => _DiveProfileChartState();
}

class _DiveProfileChartState extends State<DiveProfileChart> {
  _Tab _tab = _Tab.temperature;
  int? _touched;

  static const _cardPadding = EdgeInsets.fromLTRB(8, 14, 12, 14);

  List<DiveProfileSample> get _samples => widget.samples;

  void _touch(double x, double width) {
    final plot = width - _axisWidth;
    if (plot <= 0) return;
    final target = ((x - _axisWidth) / plot).clamp(0.0, 1.0) * _samples.last.offsetSeconds;
    var nearest = 0;
    for (var i = 1; i < _samples.length; i++) {
      if ((_samples[i].offsetSeconds - target).abs() < (_samples[nearest].offsetSeconds - target).abs()) nearest = i;
    }
    if (nearest != _touched) setState(() => _touched = nearest);
  }

  @override
  Widget build(BuildContext context) {
    if (_samples.length < 2 || _samples.last.offsetSeconds <= 0) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final colors = _ChartColors.of(theme);
    final labelStyle = theme.textTheme.labelSmall!.copyWith(color: theme.colorScheme.onSurfaceVariant, letterSpacing: 0);
    final tabs = [
      if (_samples.any((s) => s.temperatureC != null)) _Tab.temperature,
      if (_samples.any((s) => s.ndlSeconds != null || s.inDeco)) _Tab.ndl,
    ];
    final tab = tabs.contains(_tab) ? _tab : tabs.firstOrNull;
    String title(_Tab t) => t == _Tab.temperature ? l10n.temperatureLabel : l10n.ndlDecoTab;

    return Container(
      padding: _cardPadding,
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          Widget plot(double height, CustomPainter painter) => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapDown: (d) => _touch(d.localPosition.dx, constraints.maxWidth),
            onTapUp: (_) => setState(() => _touched = null),
            onHorizontalDragStart: (d) => _touch(d.localPosition.dx, constraints.maxWidth),
            onHorizontalDragUpdate: (d) => _touch(d.localPosition.dx, constraints.maxWidth),
            onHorizontalDragEnd: (_) => setState(() => _touched = null),
            onHorizontalDragCancel: () => setState(() => _touched = null),
            child: CustomPaint(size: Size(constraints.maxWidth, height), painter: painter),
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 8, bottom: 4),
                child: SizedBox(height: 22, child: _readout(theme, l10n, tab)),
              ),
              plot(
                180,
                _DepthPainter(
                  samples: _samples,
                  maxDepth: widget.maxDepthM,
                  touched: _touched,
                  showStops: tab == _Tab.ndl,
                  colors: colors,
                  labelStyle: labelStyle,
                  l10n: l10n,
                ),
              ),
              if (tabs.length > 1)
                _TabSwitch(tabs: tabs, selected: tab!, title: title, onSelected: (t) => setState(() => _tab = t))
              else if (tab != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 14, 0, 8),
                  child: Text(title(tab), style: theme.textTheme.titleSmall),
                ),
              if (tab != null)
                plot(
                  96,
                  _LowerPainter(
                    samples: _samples,
                    tab: tab,
                    touched: _touched,
                    colors: colors,
                    labelStyle: labelStyle,
                    decoLabel: l10n.decoLabel,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _readout(ThemeData theme, AppLocalizations l10n, _Tab? tab) {
    final style = theme.textTheme.labelLarge;
    final i = _touched;
    final List<Text> parts;
    if (i == null) {
      parts = [
        Text(l10n.depthLabel, style: style),
        Text(
          l10n.dragToInspectHint,
          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
      ];
    } else {
      final s = _samples[i];
      final rate = (ascentRate(_samples, i) ?? 0).round();
      final arrow = rate > 0 ? '↑ ' : rate < 0 ? '↓ ' : '';
      parts = [
        Text(_clock(s.offsetSeconds), style: style),
        Text(l10n.metersShort(formatDecimal(s.depthM, l10n.localeName)), style: style),
        Text(l10n.metersPerMinute('$arrow${rate.abs()}'), style: style),
        if (tab != null) Text(_lowerValue(s, tab, l10n), style: style),
      ];
    }
    // Scales down as a whole: a long language or large text must not break the row.
    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, spacing: 12, children: parts),
        ),
      ),
    );
  }

  String _lowerValue(DiveProfileSample s, _Tab tab, AppLocalizations l10n) {
    if (tab == _Tab.temperature) {
      return s.temperatureC == null ? '' : '${formatDecimal(s.temperatureC!, l10n.localeName)}°C';
    }
    if (s.inDeco) return l10n.decoReadout(l10n.metersShort('${s.stopDepthM!.round()}'));
    return s.ndlSeconds == null ? '' : l10n.ndlReadout(s.ndlSeconds! ~/ 60);
  }
}

String _clock(int seconds) => '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

const _axisWidth = 36.0;

class _ChartColors {
  const _ChartColors({
    required this.line,
    required this.grid,
    required this.cursor,
    required this.surface,
    required this.ink,
    required this.deco,
    required this.decoZone,
  });

  factory _ChartColors.of(ThemeData theme) {
    final dark = theme.brightness == Brightness.dark;
    final scheme = theme.colorScheme;
    return _ChartColors(
      line: scheme.tertiary,
      grid: scheme.outlineVariant,
      cursor: scheme.onSurfaceVariant,
      surface: scheme.surface,
      ink: scheme.onSurface,
      deco: dark ? decoOnWater : const Color(0xFFD92D20),
      decoZone: dark ? const Color(0xFF6E4F28) : const Color(0xFFF7DEBD),
    );
  }

  /// Light red that stays readable on the dark water in both themes.
  static const decoOnWater = Color(0xFFFF6B61);

  final Color line;
  final Color grid;
  final Color cursor;
  final Color surface;
  final Color ink;
  final Color deco;
  final Color decoZone;
}

class _TabSwitch extends StatelessWidget {
  const _TabSwitch({required this.tabs, required this.selected, required this.title, required this.onSelected});

  final List<_Tab> tabs;
  final _Tab selected;
  final String Function(_Tab) title;
  final ValueChanged<_Tab> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.fromLTRB(8, 10, 4, 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: dark ? theme.scaffoldBackgroundColor : scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        spacing: 4,
        children: [
          for (final tab in tabs)
            Expanded(
              child: Semantics(
                button: true,
                selected: tab == selected,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelected(tab),
                  child: Container(
                    height: 44,
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: tab != selected ? null : dark ? scheme.primaryContainer : scheme.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        title(tab),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: tab == selected ? scheme.primary : scheme.onSurfaceVariant,
                        ),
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

/// Shared geometry of the two plots, so one moment sits at the same x in both.
abstract class _PlotPainter extends CustomPainter {
  _PlotPainter({required this.samples, required this.touched, required this.colors, required this.labelStyle});

  final List<DiveProfileSample> samples;
  final int? touched;
  final _ChartColors colors;
  final TextStyle labelStyle;

  static const top = 8.0;

  double xOf(DiveProfileSample s, Size size) =>
      _axisWidth + s.offsetSeconds / samples.last.offsetSeconds * (size.width - _axisWidth);

  /// [anchor] is the share of the label's width left of [at]: 0 starts there, 1 ends there.
  void label(Canvas canvas, String text, Offset at, {double anchor = 0, TextStyle? style}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style ?? labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, at - Offset(painter.width * anchor, painter.height / 2));
  }

  /// Breaks the line where [yOf] has no value instead of drawing through the gap.
  Path linePath(Size size, double? Function(DiveProfileSample) yOf) {
    final path = Path();
    var drawing = false;
    for (final s in samples) {
      final y = yOf(s);
      if (y == null) {
        drawing = false;
        continue;
      }
      drawing ? path.lineTo(xOf(s, size), y) : path.moveTo(xOf(s, size), y);
      drawing = true;
    }
    return path;
  }

  /// Runs of samples in deco, each as its start and end x.
  Iterable<(double, double)> decoRuns(Size size) sync* {
    int? from;
    for (var i = 0; i < samples.length; i++) {
      if (samples[i].inDeco) from ??= i;
      final last = i == samples.length - 1;
      if (from != null && (!samples[i].inDeco || last)) {
        yield (xOf(samples[from], size), xOf(samples[i], size));
        from = null;
      }
    }
  }

  void dot(Canvas canvas, Offset at, Color fill, Color ring) {
    canvas.drawCircle(at, 6, Paint()..color = ring);
    canvas.drawCircle(at, 4, Paint()..color = fill);
  }

  Paint stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeJoin = StrokeJoin.round
    ..strokeWidth = width;
}

class _DepthPainter extends _PlotPainter {
  _DepthPainter({
    required super.samples,
    required super.touched,
    required super.colors,
    required super.labelStyle,
    required this.maxDepth,
    required this.showStops,
    required this.l10n,
  });

  final double? maxDepth;
  final bool showStops;
  final AppLocalizations l10n;

  @override
  void paint(Canvas canvas, Size size) {
    final deepest = samples.fold(maxDepth ?? 0.0, (d, s) => math.max(d, s.depthM));
    // Next multiple of 5 that leaves a little water under the deepest point.
    final scale = math.max(5, ((deepest + 0.5) / 5).ceil() * 5);
    final bottom = size.height - 22;
    final plot = Rect.fromLTRB(_axisWidth, _PlotPainter.top, size.width, bottom);
    double yOf(double depth) => plot.top + depth / scale * plot.height;

    canvas.drawRRect(
      RRect.fromRectAndRadius(plot, const Radius.circular(6)),
      Paint()..shader = AppGradients.water.createShader(plot),
    );

    final step = scale > 20 ? 10 : 5;
    final middle = (scale * 0.6 / step).round() * step;
    label(canvas, l10n.metersShort('0'), Offset(4, plot.top + 2));
    if (middle > 0 && middle < scale) {
      canvas.drawLine(
        Offset(plot.left, yOf(middle.toDouble())),
        Offset(plot.right, yOf(middle.toDouble())),
        Paint()..color = Colors.white.withValues(alpha: 0.25),
      );
      label(canvas, '$middle', Offset(4, yOf(middle.toDouble())));
    }
    label(canvas, '$scale', Offset(4, plot.bottom - 2));

    final minutes = (samples.last.offsetSeconds / 60).round();
    final timeY = plot.bottom + 14;
    label(canvas, '0', Offset(plot.left, timeY));
    if (minutes >= 4) {
      final half = minutes ~/ 2;
      final x = plot.left + half * 60 / samples.last.offsetSeconds * plot.width;
      label(canvas, l10n.minutesShort(half), Offset(x, timeY), anchor: 0.5);
    }
    label(canvas, l10n.minutesShort(minutes), Offset(plot.right, timeY), anchor: 1);

    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius(plot, const Radius.circular(6)));
    if (showStops) canvas.drawPath(_stopsPath(size, plot.top, yOf), stroke(_ChartColors.decoOnWater, 2.5));
    canvas.drawPath(linePath(size, (s) => yOf(s.depthM)), stroke(Colors.white, 2));
    canvas.restore();

    if (touched case final i? when i < samples.length) {
      final at = Offset(xOf(samples[i], size), yOf(samples[i].depthM));
      canvas.drawLine(
        Offset(at.dx, plot.top),
        Offset(at.dx, plot.bottom),
        Paint()..color = Colors.white.withValues(alpha: 0.7),
      );
      dot(canvas, at, Colors.white, const Color(0xFF0B3D91));
    }
  }

  /// The ceiling as steps: each stop holds until the next sample changes it.
  Path _stopsPath(Size size, double surface, double Function(double) yOf) {
    final path = Path();
    var depth = 0.0;
    for (final s in samples) {
      final next = s.inDeco ? s.stopDepthM! : 0.0;
      final x = xOf(s, size);
      if (depth == 0 && next > 0) path.moveTo(x, surface);
      if (depth > 0) path.lineTo(x, yOf(depth));
      if (depth > 0 || next > 0) path.lineTo(x, next > 0 ? yOf(next) : surface);
      depth = next;
    }
    return path;
  }

  @override
  bool shouldRepaint(_DepthPainter old) =>
      old.samples != samples ||
      old.touched != touched ||
      old.showStops != showStops ||
      old.colors.line != colors.line ||
      old.l10n != l10n;
}

class _LowerPainter extends _PlotPainter {
  _LowerPainter({
    required super.samples,
    required super.touched,
    required super.colors,
    required super.labelStyle,
    required this.tab,
    required this.decoLabel,
  });

  final _Tab tab;
  final String decoLabel;

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(_axisWidth, _PlotPainter.top, size.width, size.height - 10);
    final ndl = tab == _Tab.ndl;

    double? valueOf(DiveProfileSample s) =>
        !ndl ? s.temperatureC : s.inDeco ? 0 : s.ndlSeconds == null ? null : s.ndlSeconds! / 60;

    final values = samples.map(valueOf).nonNulls.toList();
    if (values.isEmpty) return;
    final low = ndl ? 0.0 : values.reduce(math.min).floorToDouble() - 1;
    final high = ndl ? math.max(10.0, values.reduce(math.max).ceilToDouble()) : values.reduce(math.max).ceilToDouble() + 1;
    double yOf(double v) => plot.bottom - (v - low) / (high - low) * plot.height;

    if (ndl) {
      for (final (from, to) in decoRuns(size)) {
        canvas.drawRect(Rect.fromLTRB(from, plot.top, to, plot.bottom), Paint()..color = colors.decoZone);
        if (to - from > 48) {
          label(
            canvas,
            decoLabel,
            Offset((from + to) / 2, plot.center.dy),
            anchor: 0.5,
            style: labelStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w600, color: colors.ink),
          );
        }
      }
    }

    final unit = ndl ? '' : '°';
    for (final v in [high, low]) {
      canvas.drawLine(Offset(plot.left, yOf(v)), Offset(plot.right, yOf(v)), Paint()..color = colors.grid);
      label(canvas, '${v.round()}$unit', Offset(4, yOf(v)));
    }

    canvas.drawPath(
      linePath(size, (s) => valueOf(s) == null ? null : yOf(valueOf(s)!)),
      stroke(colors.line, 2),
    );
    if (ndl) {
      for (final (from, to) in decoRuns(size)) {
        canvas.drawLine(Offset(from, plot.bottom), Offset(to, plot.bottom), stroke(colors.deco, 3));
      }
    }

    if (touched case final i? when i < samples.length) {
      final x = xOf(samples[i], size);
      canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), Paint()..color = colors.cursor);
      if (valueOf(samples[i]) case final v?) {
        dot(canvas, Offset(x, yOf(v)), ndl && samples[i].inDeco ? colors.deco : colors.line, colors.surface);
      }
    }
  }

  @override
  bool shouldRepaint(_LowerPainter old) =>
      old.samples != samples || old.touched != touched || old.tab != tab || old.colors.line != colors.line;
}
