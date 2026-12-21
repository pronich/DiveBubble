import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

import '../../../../domain/ascent_rate.dart';
import '../../../../domain/entities/dive_log_entry.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../core/formatting/date_format.dart';
import 'dive_chart_analyze_page.dart';
import 'dive_chart_data.dart';

/// Depth and temperature on one chart, deco shaded; "Analyze" opens every line full screen.
class DiveProfileChart extends StatefulWidget {
  const DiveProfileChart({super.key, required this.samples, this.maxDepthM, this.gases = const []});

  final List<DiveProfileSample> samples;

  /// The computer's own maximum, which can lie between two samples.
  final double? maxDepthM;
  final List<DiveGas> gases;

  @override
  State<DiveProfileChart> createState() => _DiveProfileChartState();
}

class _DiveProfileChartState extends State<DiveProfileChart> {
  late DiveChartData _data;
  int? _touched;

  @override
  void initState() {
    super.initState();
    _data = _build();
  }

  @override
  void didUpdateWidget(DiveProfileChart old) {
    super.didUpdateWidget(old);
    if (old.samples != widget.samples || old.maxDepthM != widget.maxDepthM || old.gases != widget.gases) {
      _data = _build();
      _touched = null;
    }
  }

  DiveChartData _build() => DiveChartData(widget.samples, maxDepthM: widget.maxDepthM, gases: widget.gases);

  List<ChartLine> get _lines => [if (_data.series.containsKey(ChartLine.temperature)) ChartLine.temperature];

  void _touch(Offset at, Size size) {
    final plot = DiveChartPainter.plotOf(size, focus: _lines.firstOrNull);
    final t = ((at.dx - plot.left) / plot.width).clamp(0.0, 1.0) * _data.seconds;
    final nearest = _data.nearest(t);
    if (nearest != _touched) setState(() => _touched = nearest);
  }

  void _release() => setState(() => _touched = null);

  void _analyze() => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(fullscreenDialog: true, builder: (_) => DiveChartAnalyzePage(data: _data)));

  @override
  Widget build(BuildContext context) {
    if (_data.samples.length < 2 || _data.seconds <= 0) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final palette = ChartPalette.of(theme);
    final lines = _lines;
    final touched = _touched;
    final readoutLines = [...lines, if (_data.series.containsKey(ChartLine.ndl)) ChartLine.ndl];

    return Container(
      padding: const EdgeInsets.fromLTRB(4, 10, 8, 12),
      decoration: BoxDecoration(color: theme.colorScheme.surface, borderRadius: BorderRadius.circular(18)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SizedBox(width: 10),
              Expanded(
                child: Stack(
                  alignment: AlignmentDirectional.centerStart,
                  children: [
                    // Kept in the layout while hidden, so the hint and the values take the same room.
                    Visibility.maintain(
                      visible: touched != null,
                      child: ChartReadout(data: _data, index: touched ?? 0, lines: readoutLines, palette: palette),
                    ),
                    if (touched == null)
                      Text(
                        l10n.dragToInspectHint,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: _analyze,
                icon: const Icon(Icons.open_in_full, size: 16),
                label: Text(l10n.analyzeChartAction),
                style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  textStyle: theme.textTheme.labelLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LayoutBuilder(
            builder: (context, constraints) {
              final size = Size(constraints.maxWidth, 200);
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (d) => _touch(d.localPosition, size),
                onTapUp: (_) => _release(),
                onHorizontalDragStart: (d) => _touch(d.localPosition, size),
                onHorizontalDragUpdate: (d) => _touch(d.localPosition, size),
                onHorizontalDragEnd: (_) => _release(),
                onHorizontalDragCancel: _release,
                child: CustomPaint(
                  size: size,
                  painter: DiveChartPainter(
                    data: _data,
                    lines: lines,
                    focus: lines.firstOrNull,
                    touched: touched,
                    palette: palette,
                    labelStyle: theme.textTheme.labelSmall!.copyWith(color: palette.axis, letterSpacing: 0),
                  ),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(DiveChartPainter.left, 10, 0, 0),
            child: Wrap(
              spacing: 16,
              runSpacing: 6,
              children: [
                _Legend(color: palette.depth, label: l10n.depthAxisLegend),
                if (lines.contains(ChartLine.temperature))
                  _Legend(color: palette.colorOf(ChartLine.temperature), label: l10n.temperatureLabel),
                if (_data.hasDeco) _Legend(color: palette.deco, zone: palette.decoZone, label: l10n.decoStopLegend),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.label, this.zone});

  final Color color;
  final String label;

  /// Draws a shaded box instead of a line.
  final Color? zone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Container(
          width: 14,
          height: zone == null ? 2 : 8,
          decoration: BoxDecoration(
            color: zone ?? color,
            border: zone == null ? null : Border(bottom: BorderSide(color: color, width: 2)),
          ),
        ),
        Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
      ],
    );
  }
}

/// Time, depth and rate at a moment, then each line's value in its colour, each in a cell of fixed width.
class ChartReadout extends StatelessWidget {
  const ChartReadout({
    super.key,
    required this.data,
    required this.index,
    required this.lines,
    required this.palette,
    this.wrap = false,
  });

  final DiveChartData data;
  final int index;
  final List<ChartLine> lines;
  final ChartPalette palette;

  /// Goes on to a second row when the cells don't fit; otherwise the row scales down.
  final bool wrap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = l10n.localeName;
    // Same width for every digit, so a changing value doesn't shift its own cell.
    final style = theme.textTheme.labelLarge!.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
    final s = data.samples[index];
    final rate = (ascentRate(data.samples, index) ?? 0).round();
    String pressure(double v) => NumberFormat('0.00', locale).format(v);
    String widest(String text) => text.replaceAll(RegExp(r'\d'), '8');
    final deep = data.depthScale >= 100 ? 188.8 : 88.8;

    // Each cell: its text now, the widest text it can hold, and its colour.
    final cells = <(String, List<String>, Color?)>[
      (_clock(s.offsetSeconds), [widest(_clock(data.seconds)), '88:88'], null),
      (l10n.metersShort(formatDecimal(s.depthM, locale)), [l10n.metersShort(formatDecimal(deep, locale))], null),
      for (final line in lines)
        ...switch (line) {
          ChartLine.temperature => [
            (
              s.temperatureC == null ? '' : '${formatDecimal(s.temperatureC!, locale)}°C',
              ['${formatDecimal(-88.8, locale)}°C'],
              palette.colorOf(line),
            ),
          ],
          ChartLine.ndl => [
            (
              s.inDeco
                  ? l10n.decoReadout(l10n.metersShort('${s.stopDepthM!.round()}'))
                  : s.ndlSeconds == null
                  ? ''
                  : l10n.ndlReadout(s.ndlSeconds! ~/ 60),
              [l10n.ndlReadout(888), l10n.decoReadout(l10n.metersShort('88'))],
              s.inDeco ? palette.deco : palette.colorOf(line),
            ),
          ],
          ChartLine.gf99 => [
            ('GF99 ${s.gf99 ?? '-'}%', ['GF99 888%'], palette.colorOf(line)),
          ],
          ChartLine.cns => [
            ('CNS ${s.cnsPercent ?? '-'}%', ['CNS 888%'], palette.colorOf(line)),
          ],
          ChartLine.pressures => [
            for (final series in data.series[line]!)
              (
                '${_gasName(series.gas)} ${series.values[index] == null ? '-' : pressure(series.values[index]!)}',
                ['${_gasName(series.gas)} ${pressure(8.88)}'],
                palette.colorOf(line, series.gas),
              ),
          ],
        },
    ];

    final scaler = MediaQuery.textScalerOf(context);
    double widthOf(String text) => (TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
    )..layout()).width.ceilToDouble();
    final children = <Widget>[
      for (final (text, widestTexts, color) in cells)
        SizedBox(
          width: widestTexts.map(widthOf).reduce(math.max),
          child: Text(text, maxLines: 1, softWrap: false, style: style.copyWith(color: color)),
        ),
    ];
    // The rate's arrow, number and unit each keep their place: "- 0", "↑ 1", "↓ 12".
    final muted = style.copyWith(
      color: rate > fastAscentMetersPerMinute ? palette.deco : theme.colorScheme.onSurfaceVariant,
    );
    final [before, after] = l10n.metersPerMinute('\u0000').split('\u0000');
    children.insert(
      2,
      Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: ['↑', '↓', '-'].map(widthOf).reduce(math.max),
            child: Text(
              rate > 0
                  ? '↑'
                  : rate < 0
                  ? '↓'
                  : '-',
              textAlign: TextAlign.center,
              style: muted,
            ),
          ),
          const SizedBox(width: 4),
          if (before.isNotEmpty) Text(before, style: muted),
          SizedBox(
            width: widthOf('88'),
            child: Text('${rate.abs()}', maxLines: 1, softWrap: false, textAlign: TextAlign.right, style: muted),
          ),
          Text(after, style: muted),
        ],
      ),
    );
    if (wrap) return Wrap(spacing: 12, runSpacing: 2, children: children);
    // Scales down as a whole: a long language or large text must not break the row.
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(spacing: 12, children: children),
    );
  }
}

String _gasName(PressureGas gas) => switch (gas) {
  PressureGas.o2 => 'ppO2',
  PressureGas.n2 => 'ppN2',
  PressureGas.he => 'ppHe',
};

/// "ppO2 · ppN2", plus "ppHe" on trimix.
String pressuresLabel(DiveChartData data) =>
    [for (final s in data.series[ChartLine.pressures]!) _gasName(s.gas)].join(' · ');

String _clock(int seconds) => '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';

class ChartPalette {
  const ChartPalette._(
    this.dark,
    this.depth,
    this.water,
    this.grid,
    this.axis,
    this.cursor,
    this.surface,
    this.deco,
    this.decoZone,
  );

  factory ChartPalette.of(ThemeData theme) {
    final dark = theme.brightness == Brightness.dark;
    final scheme = theme.colorScheme;
    return ChartPalette._(
      dark,
      dark ? const Color(0xFFE8EFF9) : const Color(0xFF0B3D91),
      const Color(0xFF2F6FD6),
      scheme.outlineVariant,
      scheme.onSurfaceVariant,
      scheme.onSurfaceVariant,
      scheme.surface,
      dark ? const Color(0xFFFF6B61) : const Color(0xFFD92D20),
      dark ? const Color(0xFF6E4F28) : const Color(0xFFF7DEBD),
    );
  }

  final bool dark;
  final Color depth;
  final Color water;
  final Color grid;
  final Color axis;
  final Color cursor;
  final Color surface;
  final Color deco;
  final Color decoZone;

  Color colorOf(ChartLine line, [PressureGas gas = PressureGas.o2]) => switch (line) {
    ChartLine.temperature => dark ? const Color(0xFFF0A85C) : const Color(0xFFC2610C),
    ChartLine.ndl => dark ? const Color(0xFF5CC2A4) : const Color(0xFF178066),
    ChartLine.gf99 => dark ? const Color(0xFFFF8A93) : const Color(0xFFC93A50),
    ChartLine.cns => dark ? const Color(0xFFF2D16B) : const Color(0xFF9A7400),
    ChartLine.pressures => switch (gas) {
      PressureGas.o2 => dark ? const Color(0xFF5AA9F0) : const Color(0xFF1F6FC2),
      PressureGas.n2 => dark ? const Color(0xFFB79BFF) : const Color(0xFF6E4CCB),
      PressureGas.he => dark ? const Color(0xFF7FD8E6) : const Color(0xFF138596),
    },
  };
}

/// Depth with the water under it, the chosen [lines] on their own scales, and [focus]'s scale on the right.
class DiveChartPainter extends CustomPainter {
  DiveChartPainter({
    required this.data,
    required this.lines,
    required this.focus,
    required this.palette,
    required this.labelStyle,
    this.touched,
    this.from = 0,
    double? to,
    this.grid = true,
    this.timeGrid = false,
    this.maxTimeLabels = 5,
    this.decoLabel,
  }) : to = to ?? data.seconds.toDouble();

  final DiveChartData data;
  final List<ChartLine> lines;
  final ChartLine? focus;
  final ChartPalette palette;
  final TextStyle labelStyle;
  final int? touched;

  /// The seconds of the dive in view.
  final double from, to;
  final bool grid;

  /// Also draws a line at each time label.
  final bool timeGrid;
  final int maxTimeLabels;

  /// Names each deco stop under its zone when there is room.
  final String Function(int stop)? decoLabel;

  static const left = 30.0;
  static const _top = 8.0;
  static const _bottom = 20.0;

  static Rect plotOf(Size size, {required ChartLine? focus}) =>
      Rect.fromLTRB(left, _top, size.width - (focus == null ? 8 : 44), size.height - _bottom);

  @override
  void paint(Canvas canvas, Size size) {
    final plot = plotOf(size, focus: focus);
    final samples = data.samples;
    double xOf(num t) => plot.left + (t - from) / (to - from) * plot.width;
    double yOfDepth(double d) => plot.top + d / data.depthScale * plot.height;

    // Depth scale on the left, always; the lines across only with the grid on.
    final depthStep = data.depthScale > 20 ? 10 : 5;
    for (var d = 0; d <= data.depthScale; d += depthStep) {
      final y = yOfDepth(d.toDouble());
      if (grid) canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), Paint()..color = palette.grid);
      _label(canvas, '$d', Offset(left - 6, y), anchor: 1);
    }

    final minutes = (to - from) / 60;
    final step = [1, 2, 5, 10, 15, 20, 30, 60].firstWhere((s) => minutes / s <= maxTimeLabels, orElse: () => 120);
    for (var m = (from / 60 / step).ceil() * step; m * 60 <= to; m += step) {
      final x = xOf(m * 60);
      if (grid && timeGrid) canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), Paint()..color = palette.grid);
      _label(canvas, '$m', Offset(x, plot.bottom + 11), anchor: 0.5);
    }

    canvas.save();
    canvas.clipRect(Rect.fromLTRB(plot.left, 0, plot.right, plot.bottom + 2));

    // Deco: from the surface down to the stop, the stop itself as a red line.
    final decoLine = _stroke(palette.deco, 1.5);
    for (var i = 0; i < samples.length - 1; i++) {
      if (!samples[i].inDeco) continue;
      final x0 = xOf(samples[i].offsetSeconds), x1 = xOf(samples[i + 1].offsetSeconds);
      final y = yOfDepth(samples[i].stopDepthM!);
      canvas.drawRect(Rect.fromLTRB(x0, plot.top, x1, y), Paint()..color = palette.decoZone);
      canvas.drawLine(Offset(x0, y), Offset(x1, y), decoLine);
    }
    if (decoLabel != null) _labelDeco(canvas, plot, xOf, yOfDepth);

    final water = Path()..moveTo(xOf(samples.first.offsetSeconds), plot.top);
    for (final s in samples) {
      water.lineTo(xOf(s.offsetSeconds), yOfDepth(s.depthM));
    }
    water
      ..lineTo(xOf(samples.last.offsetSeconds), plot.top)
      ..close();
    canvas.drawPath(
      water,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            palette.water.withValues(alpha: 0.05),
            palette.water.withValues(alpha: palette.dark ? 0.35 : 0.22),
          ],
        ).createShader(plot),
    );

    for (final line in lines) {
      for (final series in data.series[line] ?? const <ChartSeries>[]) {
        final path = _path(series, xOf, (v) => _yOf(line, v, plot));
        final color = palette.colorOf(line, series.gas);
        canvas.drawPath(switch (series.gas) {
          PressureGas.n2 => _dashed(path, 5, 3),
          PressureGas.he => _dashed(path, 1.5, 3),
          PressureGas.o2 => path,
        }, _stroke(color, 1.75));
      }
    }
    canvas.drawPath(
      _path(ChartSeries(ChartLine.ndl, [for (final s in samples) s.depthM]), xOf, yOfDepth),
      _stroke(palette.depth, 2),
    );
    canvas.restore();

    if (focus case final line?) {
      final (low, high) = data.ranges[line]!;
      final unit = switch (line) {
        ChartLine.temperature => '°',
        ChartLine.gf99 || ChartLine.cns => '%',
        _ => '',
      };
      final style = labelStyle.copyWith(color: palette.colorOf(line), fontWeight: FontWeight.w600);
      for (var k = 0; k <= 4; k++) {
        final v = low + (high - low) * k / 4;
        final text = line == ChartLine.pressures ? NumberFormat('0.#').format(v) : '${v.round()}$unit';
        _label(canvas, text, Offset(plot.right + 6, _yOf(line, v, plot)), style: style);
      }
    }

    if (touched case final i?
        when i < samples.length && samples[i].offsetSeconds >= from && samples[i].offsetSeconds <= to) {
      final x = xOf(samples[i].offsetSeconds);
      canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), Paint()..color = palette.cursor);
      for (final line in lines) {
        for (final series in data.series[line] ?? const <ChartSeries>[]) {
          if (series.values[i] case final v?)
            _dot(canvas, Offset(x, _yOf(line, v, plot)), palette.colorOf(line, series.gas));
        }
      }
      _dot(canvas, Offset(x, yOfDepth(samples[i].depthM)), palette.depth);
    }
  }

  double _yOf(ChartLine line, double v, Rect plot) {
    final (low, high) = data.ranges[line]!;
    return plot.bottom - (v - low) / (high - low) * plot.height;
  }

  /// Breaks the line where there is no value instead of drawing through the gap.
  Path _path(ChartSeries series, double Function(num) xOf, double Function(double) yOf) {
    final path = Path();
    var drawing = false;
    for (var i = 0; i < data.samples.length; i++) {
      final v = series.values[i];
      if (v == null) {
        drawing = false;
        continue;
      }
      final at = Offset(xOf(data.samples[i].offsetSeconds), yOf(v));
      drawing ? path.lineTo(at.dx, at.dy) : path.moveTo(at.dx, at.dy);
      drawing = true;
    }
    return path;
  }

  void _labelDeco(Canvas canvas, Rect plot, double Function(num) xOf, double Function(double) yOfDepth) {
    final samples = data.samples;
    int? start;
    for (var i = 0; i < samples.length; i++) {
      if (samples[i].inDeco) start ??= i;
      if (start == null || (samples[i].inDeco && i < samples.length - 1)) continue;
      final run = samples.sublist(start, i + 1);
      final x0 = xOf(samples[start].offsetSeconds), x1 = xOf(samples[i].offsetSeconds);
      final stop = run.where((s) => s.inDeco).map((s) => s.stopDepthM!).reduce(math.max);
      if (x1 - x0 > 56) {
        _label(
          canvas,
          decoLabel!(stop.round()),
          Offset((x0 + x1) / 2, yOfDepth(stop) + 10),
          anchor: 0.5,
          style: labelStyle.copyWith(color: palette.deco),
        );
      }
      start = null;
    }
  }

  /// [anchor] is the share of the label's width left of [at]: 0 starts there, 1 ends there.
  void _label(Canvas canvas, String text, Offset at, {double anchor = 0, TextStyle? style}) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style ?? labelStyle),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, at - Offset(painter.width * anchor, painter.height / 2));
  }

  void _dot(Canvas canvas, Offset at, Color fill) {
    canvas.drawCircle(at, 5.5, Paint()..color = palette.surface);
    canvas.drawCircle(at, 3.5, Paint()..color = fill);
  }

  static Path _dashed(Path source, double dash, double gap) {
    final out = Path();
    for (final metric in source.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += dash + gap) {
        out.addPath(metric.extractPath(d, math.min(d + dash, metric.length)), Offset.zero);
      }
    }
    return out;
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round
    ..strokeWidth = width;

  @override
  bool shouldRepaint(DiveChartPainter old) =>
      old.data != data ||
      old.touched != touched ||
      old.from != from ||
      old.to != to ||
      old.grid != grid ||
      old.focus != focus ||
      old.palette.dark != palette.dark ||
      !_sameLines(old.lines, lines);

  static bool _sameLines(List<ChartLine> a, List<ChartLine> b) =>
      a.length == b.length && [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((same) => same);
}
