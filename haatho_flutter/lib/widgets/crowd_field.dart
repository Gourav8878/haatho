import 'dart:math';

import 'package:haatho_client/haatho_client.dart';

import '../ui.dart';

/// One person in the crowd view.
class Dot {
  const Dot({
    required this.id,
    required this.zone,
    this.state = PersonState.idle,
    this.isHelper = false,
  });

  final int id;
  final String zone;
  final PersonState state;
  final bool isHelper;
}

/// Everyone at the event, one dot per phone, grouped by area. Dots light up
/// when their phone is asked something, show the answer, and travel to the
/// problem when that person goes to help. All phones show the same picture.
class CrowdField extends StatefulWidget {
  const CrowdField({
    super.key,
    required this.zones,
    required this.dots,
    required this.alerts,
    this.myId,
    this.cellHeight = 128,
    this.minCellWidth = 150,
  });

  final List<String> zones;
  final List<Dot> dots;

  /// Worst open problem per area.
  final Map<String, Severity> alerts;
  final int? myId;
  final double cellHeight;
  final double minCellWidth;

  @override
  State<CrowdField> createState() => _CrowdFieldState();
}

class _CrowdFieldState extends State<CrowdField> with TickerProviderStateMixin {
  late final _move = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  var _from = <int, Offset>{};
  var _to = <int, Offset>{};
  Size? _laidOutFor;

  @override
  void didUpdateWidget(CrowdField old) {
    super.didUpdateWidget(old);
    _laidOutFor = null;
  }

  @override
  void dispose() {
    _move.dispose();
    _pulse.dispose();
    super.dispose();
  }

  int _columnsFor(double width) => max(
    1,
    min(widget.zones.length, (width / widget.minCellWidth).floor()),
  );

  Rect _cell(int index, double width) {
    final columns = _columnsFor(width);
    final rows = (widget.zones.length / columns).ceil();
    final row = index ~/ columns;
    // A short last row stretches to fill the width.
    final inRow = row == rows - 1
        ? widget.zones.length - columns * (rows - 1)
        : columns;
    const gap = 6.0;
    final w = (width - gap * (inRow - 1)) / inRow;
    return Rect.fromLTWH(
      (index % columns) * (w + gap),
      row * (widget.cellHeight + gap),
      w,
      widget.cellHeight,
    );
  }

  double _heightFor(double width) {
    final rows = (widget.zones.length / _columnsFor(width)).ceil();
    return rows * widget.cellHeight + (rows - 1) * 6;
  }

  /// Sunflower packing around the middle of the area. Order is by id, so people
  /// keep their place while others come and go.
  Map<int, Offset> _layout(double width) {
    final result = <int, Offset>{};
    for (var z = 0; z < widget.zones.length; z++) {
      final zone = widget.zones[z];
      final cell = _cell(z, width);
      final center = cell.center + const Offset(0, 11);
      final people = widget.dots.where((d) => d.zone == zone).toList()
        ..sort((a, b) {
          // Helpers on the job stand closest to the problem.
          final byJob = (b.state == PersonState.helping ? 1 : 0).compareTo(
            a.state == PersonState.helping ? 1 : 0,
          );
          return byJob != 0 ? byJob : a.id.compareTo(b.id);
        });
      final start = widget.alerts.containsKey(zone) ? 2.6 : 0.5;
      final rx = cell.width / 2 - 14;
      final ry = cell.height / 2 - 24;
      final outer = sqrt(people.length + start);
      for (var i = 0; i < people.length; i++) {
        final r = sqrt(i + start);
        final angle = i * 2.399963 + z;
        final spread = min(14.0, ry / max(outer, 1));
        final stretch = min(rx / ry, 1.7);
        result[people[i].id] =
            center +
            Offset(cos(angle) * r * spread * stretch, sin(angle) * r * spread);
      }
    }
    return result;
  }

  void _relayout(Size size, bool still) {
    if (_laidOutFor == size) return;
    final firstTime = _to.isEmpty;
    final t = Curves.easeInOutCubic.transform(_move.value);
    final next = _layout(size.width);
    _from = {
      for (final e in next.entries)
        e.key: _to.containsKey(e.key)
            ? Offset.lerp(_from[e.key] ?? _to[e.key], _to[e.key], t)!
            : e.value,
    };
    final moved = next.entries.any((e) => _from[e.key] != e.value);
    _to = next;
    _laidOutFor = size;
    if (firstTime || still || !moved) {
      _move.value = 1;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _move.forward(from: 0);
      });
      _move.value = 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    final lively =
        widget.alerts.isNotEmpty ||
        widget.dots.any(
          (d) => d.state == PersonState.asked || d.state == PersonState.offered,
        );
    if (lively && !still) {
      if (!_pulse.isAnimating) _pulse.repeat();
    } else if (_pulse.isAnimating) {
      _pulse
        ..stop()
        ..value = 0;
    }

    return Semantics(
      container: true,
      label: _describe(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(
            constraints.maxWidth,
            _heightFor(constraints.maxWidth),
          );
          _relayout(size, still);
          return RepaintBoundary(
            child: CustomPaint(
              size: size,
              painter: _FieldPainter(
                widget: widget,
                cells: [
                  for (var i = 0; i < widget.zones.length; i++)
                    _cell(i, size.width),
                ],
                from: _from,
                to: _to,
                move: _move,
                pulse: _pulse,
              ),
            ),
          );
        },
      ),
    );
  }

  String _describe() => [
    for (final z in widget.zones)
      '$z: ${widget.dots.where((d) => d.zone == z).length} people'
          '${widget.alerts.containsKey(z) ? ', a problem is being handled' : ''}',
  ].join('. ');
}

class _FieldPainter extends CustomPainter {
  _FieldPainter({
    required this.widget,
    required this.cells,
    required this.from,
    required this.to,
    required this.move,
    required this.pulse,
  }) : super(repaint: Listenable.merge([move, pulse]));

  final CrowdField widget;
  final List<Rect> cells;
  final Map<int, Offset> from;
  final Map<int, Offset> to;
  final Animation<double> move;
  final Animation<double> pulse;

  static final _fill = Paint();
  static final _ring = Paint()..style = PaintingStyle.stroke;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < cells.length; i++) {
      _paintCell(canvas, cells[i], widget.zones[i]);
    }
    final t = Curves.easeInOutCubic.transform(move.value);
    for (final dot in widget.dots) {
      final target = to[dot.id];
      if (target == null) continue;
      _paintDot(canvas, Offset.lerp(from[dot.id] ?? target, target, t)!, dot);
    }
  }

  void _paintCell(Canvas canvas, Rect cell, String zone) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(cell, const Radius.circular(10)),
      _fill..color = Hue.nightCell,
    );
    final count = widget.dots.where((d) => d.zone == zone).length;
    final number = _text('$count', Hue.nightMuted, FontWeight.w400, 40);
    number.paint(
      canvas,
      Offset(cell.right - 10 - number.width, cell.top + 7),
    );
    _text(
      zone,
      Hue.nightText,
      FontWeight.w600,
      cell.width - 28 - number.width,
    ).paint(canvas, Offset(cell.left + 10, cell.top + 7));

    final alert = widget.alerts[zone];
    if (alert == null) return;
    final center = cell.center + const Offset(0, 11);
    final color = alert == Severity.critical ? Hue.chilli : Hue.marigold;
    canvas.drawCircle(
      center,
      10 + pulse.value * 16,
      _fill..color = color.withValues(alpha: 0.35 * (1 - pulse.value)),
    );
    canvas
      ..save()
      ..translate(center.dx, center.dy)
      ..rotate(pi / 4)
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 17, height: 17),
          const Radius.circular(3.5),
        ),
        _fill..color = color,
      )
      ..restore();
    final mark = _text(
      '!',
      alert == Severity.critical ? Colors.white : Hue.ink,
      FontWeight.w700,
      20,
    );
    mark.paint(canvas, center - Offset(mark.width / 2, mark.height / 2 - 0.5));
  }

  void _paintDot(Canvas canvas, Offset at, Dot dot) {
    void ring(double radius, Color color, double width) => canvas.drawCircle(
      at,
      radius,
      _ring
        ..color = color
        ..strokeWidth = width,
    );
    void fill(double radius, Color color) =>
        canvas.drawCircle(at, radius, _fill..color = color);

    switch (dot.state) {
      case PersonState.idle:
        fill(4, dot.isHelper ? Hue.helper : Hue.dot);
      case PersonState.asked || PersonState.offered:
        ring(
          5 + pulse.value * 8,
          Hue.marigold.withValues(alpha: 1 - pulse.value),
          1.5,
        );
        fill(4, Hue.nightCell);
        ring(4.5, Hue.marigold, 2);
      case PersonState.saidYes:
        fill(6, Hue.marigold);
      case PersonState.saidNo:
        fill(5, Hue.nightCell);
        ring(5, Hue.nightText, 1.6);
        canvas.drawLine(
          at - const Offset(2.4, 0),
          at + const Offset(2.4, 0),
          _ring..color = Hue.nightText,
        );
      case PersonState.saidUnsure:
        fill(4, Hue.nightMuted);
      case PersonState.helping:
        fill(6.5, Hue.helper);
        ring(8.5, Hue.nightText, 1.4);
    }
    if (dot.id == widget.myId) {
      ring(13, Colors.white, 1.6);
    }
  }

  static TextPainter _text(
    String text,
    Color color,
    FontWeight weight,
    double maxWidth,
  ) => TextPainter(
    text: TextSpan(
      text: text,
      style: Type.small.copyWith(color: color, fontWeight: weight, height: 1.2),
    ),
    maxLines: 1,
    ellipsis: '…',
    textDirection: TextDirection.ltr,
  )..layout(maxWidth: max(maxWidth, 10));

  @override
  bool shouldRepaint(_FieldPainter old) => true;
}

/// Explains the dots.
class CrowdLegend extends StatelessWidget {
  const CrowdLegend({super.key, this.showMe = false});

  final bool showMe;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 14,
    runSpacing: 4,
    children: [
      if (showMe) _item(null, Colors.white, 'You'),
      _item(Hue.helper, null, 'Can help'),
      _item(null, Hue.marigold, 'Being asked'),
      _item(Hue.marigold, null, 'Said yes'),
      _item(null, Hue.nightText, 'Said no'),
      _item(Hue.helper, Hue.nightText, 'Helping'),
    ],
  );

  Widget _item(Color? fill, Color? ring, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 11,
        height: 11,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: fill,
          border: ring == null ? null : Border.all(color: ring, width: 1.6),
        ),
      ),
      const SizedBox(width: 6),
      Text(
        label,
        style: Type.small.copyWith(color: Hue.nightText, fontSize: 13),
      ),
    ],
  );
}

/// The crowd view for a live event, on its dark panel.
class CrowdPanel extends StatelessWidget {
  const CrowdPanel({
    super.key,
    required this.view,
    this.cellHeight = 128,
    this.minCellWidth = 150,
  });

  final RoomView view;
  final double cellHeight;
  final double minCellWidth;

  @override
  Widget build(BuildContext context) {
    final dots = [
      for (final p in view.people)
        Dot(id: p.id, zone: p.zone, state: p.state, isHelper: p.isHelper),
    ];
    final alerts = <String, Severity>{};
    for (final i in view.incidents) {
      if (i.status != IncidentStatus.open) continue;
      final worst = alerts[i.zone];
      if (worst == null || i.severity.index > worst.index) {
        alerts[i.zone] = i.severity;
      }
    }
    final isGuest = view.me.role == ParticipantRole.guest;
    return Container(
      decoration: BoxDecoration(
        color: Hue.night,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CrowdField(
            zones: view.room.zones,
            dots: dots,
            alerts: alerts,
            myId: isGuest ? view.me.id : null,
            cellHeight: cellHeight,
            minCellWidth: minCellWidth,
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: CrowdLegend(showMe: isGuest),
          ),
        ],
      ),
    );
  }
}
