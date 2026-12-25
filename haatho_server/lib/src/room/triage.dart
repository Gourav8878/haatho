import '../generated/protocol.dart';

/// Keyword triage for English, Hinglish, Hindi and Punjabi.
///
/// Two jobs. It decides whether a phone should show the emergency number at
/// once, which must never wait for a model. And it is what the built-in rules
/// use to run an event when no model is available.
class Category {
  const Category({
    required this.key,
    required this.label,
    required this.severity,
    required this.helpersNeeded,
    required this.question,
    required this.instruction,
    required this.words,
    this.skill,
  });

  final String key;
  final String label;
  final Severity severity;
  final int helpersNeeded;

  /// Yes always means "the problem is real".
  final String question;
  final String instruction;
  final String? skill;
  final List<String> words;

  String titleAt(String zone) => '$label at $zone';
}

class Triage {
  static const categories = [
    Category(
      key: 'collapse',
      label: 'Medical emergency',
      severity: Severity.critical,
      helpersNeeded: 2,
      skill: 'First aid',
      question: 'Can you see someone who needs medical help?',
      instruction:
          'Find the person, stay with them and keep a clear space around them.',
      words: [
        'unconscious', 'fainted', 'faint', 'collapsed', 'not breathing',
        'seizure', 'heart attack', 'behosh', 'saans nahi', 'electrocuted',
        'बेहोश', 'सांस नहीं', 'ਬੇਹੋਸ਼', //
      ],
    ),
    Category(
      key: 'fire',
      label: 'Fire or smoke',
      severity: Severity.critical,
      helpersNeeded: 2,
      skill: 'Crowd control',
      question: 'Can you see or smell smoke?',
      instruction:
          'Move people away and keep the exit clear. Do not fight the fire '
          'yourself.',
      words: [
        'fire', 'smoke', 'burning', 'flames', 'gas leak', 'aag', 'dhuan',
        'dhua', 'आग', 'धुआं', 'धुआँ', 'ਅੱਗ', 'ਧੂੰਆਂ', //
      ],
    ),
    Category(
      key: 'crush',
      label: 'Dangerous crowding',
      severity: Severity.critical,
      helpersNeeded: 2,
      skill: 'Crowd control',
      question: 'Are people being pushed or squeezed near you?',
      instruction:
          'Go to the edge of the crowd and guide people out. Do not enter the '
          'packed area.',
      words: [
        'stampede', 'crush', 'crushed', 'trampled', 'cant breathe',
        "can't breathe", 'suffocating', 'bhagdad', 'भगदड़', 'ਭਗਦੜ', //
      ],
    ),
    Category(
      key: 'injury',
      label: 'Someone hurt or unwell',
      severity: Severity.high,
      helpersNeeded: 1,
      skill: 'First aid',
      question: 'Can you see someone who is hurt or unwell?',
      instruction: 'Find the person, ask what they need and stay with them.',
      words: [
        'injured', 'injury', 'hurt', 'bleeding', 'blood', 'sick', 'dizzy',
        'vomiting', 'unwell', 'chot', 'khoon', 'bimar', 'chakkar', 'चोट',
        'खून', 'बीमार', 'चक्कर', 'ਸੱਟ', 'ਖੂਨ', 'ਬਿਮਾਰ', //
      ],
    ),
    Category(
      key: 'lost',
      label: 'Lost person',
      severity: Severity.high,
      helpersNeeded: 2,
      question: 'Can you see someone who looks lost or separated?',
      instruction:
          'Meet the person who reported this and help look nearby. Keep a '
          'child with you and the organiser until family arrives.',
      words: [
        'lost child', 'lost kid', 'missing', 'child alone', 'kid alone',
        'lost my', 'lost', 'kho gaya', 'kho gayi', 'kho gya', 'खो गया',
        'खो गई', 'ਗੁਆਚ', //
      ],
    ),
    Category(
      key: 'safety',
      label: 'Safety concern',
      severity: Severity.high,
      helpersNeeded: 2,
      skill: 'Crowd control',
      question: 'Is there a fight or something that feels unsafe near you?',
      instruction:
          'Go with the other helper, keep your distance and tell the organiser '
          'what you see. Do not step in.',
      words: [
        'fight', 'fighting', 'harass', 'harassing', 'harassment', 'stolen',
        'theft', 'thief', 'weapon', 'knife', 'drunk', 'ladai', 'chori', 'chor',
        'लड़ाई', 'चोरी', 'ਲੜਾਈ', 'ਚੋਰੀ', //
      ],
    ),
    Category(
      key: 'hazard',
      label: 'Slip or trip hazard',
      severity: Severity.medium,
      helpersNeeded: 1,
      question: 'Is there something on the floor people could slip or trip on?',
      instruction: 'Stand by it, steer people around it and get it cleared.',
      words: [
        'spill', 'spilled', 'water', 'wet', 'slippery', 'broken glass',
        'glass', 'wire', 'cable', 'paani', 'pani', 'पानी', 'ਪਾਣੀ', //
      ],
    ),
    Category(
      key: 'queue',
      label: 'Crowding',
      severity: Severity.medium,
      helpersNeeded: 1,
      skill: 'Crowd control',
      question: 'Is it getting too crowded where you are?',
      instruction: 'Help people form a line and point them to a quieter side.',
      words: [
        'crowd', 'crowded', 'queue', 'line', 'rush', 'blocked', 'packed',
        'bheed', 'bhid', 'भीड़', 'ਭੀੜ', //
      ],
    ),
    Category(
      key: 'facilities',
      label: 'Something needs fixing',
      severity: Severity.low,
      helpersNeeded: 1,
      question: 'Is it still not working?',
      instruction: 'Have a look and tell the organiser what is needed.',
      words: [
        'toilet', 'washroom', 'light', 'lights', 'mic', 'sound', 'speaker',
        'power', 'charging', 'bin', 'garbage', 'dirty', 'broken', 'kharab',
        'ganda', 'खराब', 'गंदा', 'ਖਰਾਬ', //
      ],
    ),
  ];

  static const other = Category(
    key: 'other',
    label: 'Something needs a look',
    severity: Severity.medium,
    helpersNeeded: 1,
    question: 'Is something wrong near you?',
    instruction: 'Go and see what is happening, then tell the organiser.',
    words: [],
  );

  static Category classify(String text) {
    final t = text.toLowerCase();
    for (final c in categories) {
      if (c.words.any((w) => _has(t, w))) return c;
    }
    return other;
  }

  static bool looksUrgent(String text) =>
      classify(text).severity == Severity.critical;

  static final _latin = RegExp(r'^[a-z]');

  /// Whole words only for Latin script, so "aage" does not match "aag". Dart's
  /// word boundary does not understand Indic scripts, so those match anywhere.
  static bool _has(String text, String word) {
    if (!_latin.hasMatch(word)) return text.contains(word);
    return RegExp('\\b${RegExp.escape(word)}\\b').hasMatch(text);
  }
}
