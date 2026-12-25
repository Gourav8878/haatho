import 'dart:async';

import 'package:haatho_client/haatho_client.dart';

import '../ui.dart';
import 'crowd_field.dart';

/// The home page picture: the crowd view playing through one small problem.
class StoryField extends StatefulWidget {
  const StoryField({super.key});

  @override
  State<StoryField> createState() => _StoryFieldState();
}

class _StoryFieldState extends State<StoryField> {
  static const _zones = ['Main stage', 'Food court', 'Gate 1', 'Parking'];
  static const _captions = [
    'Someone at the food court reports water on the floor.',
    'The agent asks the phones nearby: is it really there?',
    'Most say yes. The agent asks the closest helper to go.',
    'She accepts, and her dot moves to the problem.',
    'She says it’s sorted. The agent closes it.',
  ];

  int _scene = 0;
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (MediaQuery.disableAnimationsOf(context)) {
      _scene = 2;
      return;
    }
    _timer = Timer.periodic(const Duration(milliseconds: 3400), (_) {
      setState(() => _scene = (_scene + 1) % _captions.length);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<Dot> _dots() {
    const perZone = [17, 11, 6, 4];
    const helpers = {3, 9, 20, 31, 35};
    final dots = <Dot>[];
    var id = 0;
    for (var z = 0; z < _zones.length; z++) {
      for (var i = 0; i < perZone[z]; i++, id++) {
        final atFood = z == 1;
        // Helper 9 starts at the stage and walks over.
        final goes = id == 9 && _scene == 3;
        final state = goes
            ? PersonState.helping
            : id == 9 && _scene == 2
            ? PersonState.offered
            : atFood && _scene == 1
            ? PersonState.asked
            : atFood && _scene == 2
            ? (i % 5 == 3 ? PersonState.saidNo : PersonState.saidYes)
            : PersonState.idle;
        dots.add(
          Dot(
            id: id,
            zone: goes ? _zones[1] : _zones[z],
            isHelper: helpers.contains(id),
            state: state,
          ),
        );
      }
    }
    return dots;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) => _panel(wide: box.maxWidth > 500),
  );

  Widget _panel({required bool wide}) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Hue.night,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CrowdField(
          zones: _zones,
          dots: _dots(),
          alerts: _scene == 4 ? const {} : const {'Food court': Severity.high},
          cellHeight: wide ? 210 : 150,
          minCellWidth: wide ? 220 : 140,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 14, 6, 6),
          child: SizedBox(
            height: wide ? 28 : 46,
            child: Text(
              _captions[_scene],
              style: Type.base.copyWith(
                color: Hue.nightText,
                fontSize: wide ? 18 : 16,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
