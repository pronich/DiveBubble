import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../l10n/app_localizations.dart';
import 'dive_chart_data.dart';
import 'dive_profile_chart.dart';

/// The whole chart in landscape: any lines on at once, a grid switch, pinch to zoom the time.
class DiveChartAnalyzePage extends StatefulWidget {
  const DiveChartAnalyzePage({super.key, required this.data});

  final DiveChartData data;

  @override
  State<DiveChartAnalyzePage> createState() => _DiveChartAnalyzePageState();
}

class _DiveChartAnalyzePageState extends State<DiveChartAnalyzePage> {
  /// In the order they were turned on; the last one's scale is on the right.
  late final List<ChartLine> _on;
  bool _grid = true;
  int? _touched;
  late double _from = 0, _to = _seconds;

  // Where a pinch started.
  double _startFrom = 0, _startTo = 0, _startTime = 0;

  DiveChartData get _data => widget.data;
  double get _seconds => _data.seconds.toDouble();

  // Shorter than this the line is just a few samples wide.
  static const _minSpan = 60.0;

  @override
  void initState() {
    super.initState();
    final lines = _data.lines;
    _on = [
      for (final l in [ChartLine.ndl, ChartLine.gf99])
        if (lines.contains(l)) l,
    ];
    if (_on.isEmpty && lines.isNotEmpty) _on.add(lines.first);
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([]);
    super.dispose();
  }

  void _toggle(ChartLine line) => setState(() => _on.remove(line) ? null : _on.add(line));

  double _timeAt(double x, Size size) {
    final plot = DiveChartPainter.plotOf(size, focus: _on.lastOrNull);
    return _from + ((x - plot.left) / plot.width).clamp(0.0, 1.0) * (_to - _from);
  }

  void _inspect(Offset at, Size size) {
    final nearest = _data.nearest(_timeAt(at.dx, size));
    if (nearest != _touched) setState(() => _touched = nearest);
  }

  void _scaleStart(ScaleStartDetails d, Size size) {
    _startFrom = _from;
    _startTo = _to;
    _startTime = _timeAt(d.localFocalPoint.dx, size);
    if (d.pointerCount == 1) _inspect(d.localFocalPoint, size);
  }

  void _scaleUpdate(ScaleUpdateDetails d, Size size) {
    if (d.pointerCount < 2) return _inspect(d.localFocalPoint, size);
    final plot = DiveChartPainter.plotOf(size, focus: _on.lastOrNull);
    final span = ((_startTo - _startFrom) / d.horizontalScale).clamp(math.min(_minSpan, _seconds), _seconds);
    // The moment under the fingers stays under them.
    final share = ((d.localFocalPoint.dx - plot.left) / plot.width).clamp(0.0, 1.0);
    final from = (_startTime - share * span).clamp(0.0, _seconds - span);
    setState(() {
      _from = from;
      _to = from + span;
      _touched = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);
    final palette = ChartPalette.of(theme);
    final touched = _touched;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: Row(
                children: [
                  IconButton(
                    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Stack(
                      alignment: AlignmentDirectional.centerStart,
                      children: [
                        // Kept in the layout while hidden, so the chart doesn't jump when a second row appears.
                        Visibility.maintain(
                          visible: touched != null,
                          child: ChartReadout(
                            data: _data,
                            index: touched ?? 0,
                            lines: _on,
                            palette: palette,
                            wrap: true,
                          ),
                        ),
                        if (touched == null)
                          Text(
                            '${l10n.dragToInspectHint}. ${l10n.chartZoomHint}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.chartGridToggle,
                    isSelected: _grid,
                    icon: const Icon(Icons.grid_4x4),
                    style: IconButton.styleFrom(
                      backgroundColor: _grid ? scheme.surfaceContainerHighest : null,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () => setState(() => _grid = !_grid),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 8, 0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final size = constraints.biggest;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onScaleStart: (d) => _scaleStart(d, size),
                      onScaleUpdate: (d) => _scaleUpdate(d, size),
                      onScaleEnd: (_) => setState(() => _touched = null),
                      onDoubleTap: () => setState(() {
                        _from = 0;
                        _to = _seconds;
                      }),
                      child: CustomPaint(
                        size: size,
                        painter: DiveChartPainter(
                          data: _data,
                          lines: List.of(_on),
                          focus: _on.lastOrNull,
                          touched: touched,
                          palette: palette,
                          labelStyle: theme.textTheme.labelSmall!.copyWith(color: palette.axis, letterSpacing: 0),
                          from: _from,
                          to: _to,
                          grid: _grid,
                          timeGrid: true,
                          maxTimeLabels: 9,
                          decoLabel: (stop) => l10n.decoReadout(l10n.metersShort('$stop')),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 8,
                  children: [
                    for (final line in _data.lines)
                      _LineChip(
                        label: switch (line) {
                          ChartLine.temperature => l10n.temperatureLabel,
                          ChartLine.ndl => 'NDL',
                          ChartLine.gf99 => 'GF99',
                          ChartLine.pressures => pressuresLabel(_data),
                          ChartLine.cns => 'CNS',
                        },
                        color: palette.colorOf(line),
                        on: _on.contains(line),
                        onTap: () => _toggle(line),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A line's button, showing the line's own colour.
class _LineChip extends StatelessWidget {
  const _LineChip({required this.label, required this.color, required this.on, required this.onTap});

  final String label;
  final Color color;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Semantics(
      button: true,
      toggled: on,
      child: Material(
        color: on ? scheme.surfaceContainerHighest : Colors.transparent,
        shape: StadiumBorder(side: BorderSide(color: on ? color : scheme.outlineVariant)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Container(
            height: 34,
            padding: const EdgeInsets.fromLTRB(12, 0, 14, 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                Opacity(
                  opacity: on ? 1 : 0.5,
                  child: Container(width: 16, height: 3, color: color),
                ),
                Text(
                  label,
                  style: theme.textTheme.labelLarge?.copyWith(color: on ? scheme.onSurface : scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
