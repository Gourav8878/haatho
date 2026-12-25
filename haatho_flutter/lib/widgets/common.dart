import 'dart:async';

import '../ui.dart';

/// Centres phone-shaped content on wide screens.
class NarrowPage extends StatelessWidget {
  const NarrowPage({super.key, required this.child, this.maxWidth = 520});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Center(
    // Only as tall as the content, so it also works in a bottom bar.
    heightFactor: 1,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

class Panel extends StatelessWidget {
  const Panel({
    super.key,
    required this.child,
    this.color = Hue.card,
    this.border = Hue.line,
    this.padding = const EdgeInsets.all(16),
  });

  final Widget child;
  final Color color;
  final Color border;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: border),
    ),
    child: child,
  );
}

/// A button that shows progress and cannot be pressed twice.
class BusyButton extends StatefulWidget {
  const BusyButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style,
    this.outlined = false,
  });

  final String label;
  final Future<void> Function()? onPressed;
  final ButtonStyle? style;
  final bool outlined;

  @override
  State<BusyButton> createState() => _BusyButtonState();
}

class _BusyButtonState extends State<BusyButton> {
  bool _busy = false;

  Future<void> _press() async {
    setState(() => _busy = true);
    try {
      await widget.onPressed!();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onPressed = widget.onPressed == null || _busy ? null : _press;
    final child = _busy
        ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2.4),
          )
        : Text(widget.label, textAlign: TextAlign.center);
    return widget.outlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: widget.style,
            child: child,
          )
        : FilledButton(
            onPressed: onPressed,
            style: widget.style,
            child: child,
          );
  }
}

/// A bar that runs down to [until], plus the seconds left.
class Countdown extends StatefulWidget {
  const Countdown({
    super.key,
    required this.until,
    required this.total,
    required this.now,
  });

  final DateTime until;
  final Duration total;
  final DateTime Function() now;

  @override
  State<Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<Countdown> {
  late final Timer _timer = Timer.periodic(
    const Duration(milliseconds: 250),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _timer.isActive;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final left = widget.until.difference(widget.now()).inMilliseconds;
    final share = (left / widget.total.inMilliseconds).clamp(0.0, 1.0);
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: share,
              minHeight: 6,
              color: Hue.marigold,
              backgroundColor: const Color(0x33805000),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 34,
          child: Text(
            '${(left / 1000).ceil().clamp(0, 99)} s',
            textAlign: TextAlign.end,
            style: Type.small.copyWith(
              color: Hue.marigoldInk,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}

/// Pick one from a short list.
class ChoiceRow<T> extends StatelessWidget {
  const ChoiceRow({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    required this.label,
  });

  final List<T> options;
  final T? selected;
  final ValueChanged<T> onSelected;
  final String Function(T) label;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final option in options)
        ChoiceChip(
          label: Text(label(option)),
          labelStyle: Type.small.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: option == selected ? Colors.white : Hue.ink,
          ),
          selected: option == selected,
          onSelected: (_) => onSelected(option),
        ),
    ],
  );
}

class NoticeBar extends StatelessWidget {
  const NoticeBar(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    color: Hue.ink,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: Type.small.copyWith(color: Colors.white),
    ),
  );
}
