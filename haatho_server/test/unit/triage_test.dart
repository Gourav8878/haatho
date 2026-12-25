import 'package:haatho_server/src/generated/protocol.dart';
import 'package:haatho_server/src/room/triage.dart';
import 'package:test/test.dart';

void main() {
  group('Emergency words show the emergency number', () {
    for (final text in [
      'A girl fainted near the stage',
      'he is NOT BREATHING',
      'Smoke coming from the generator',
      'ek aadmi behosh ho gaya',
      'wahan aag lagi hai',
      'यहाँ आग लगी है',
      'ਇੱਥੇ ਅੱਗ ਲੱਗੀ ਹੈ',
    ]) {
      test(text, () => expect(Triage.looksUrgent(text), isTrue));
    }
  });

  group('Ordinary words do not', () {
    for (final text in [
      'The queue is not moving',
      'aage jaane ka rasta kidhar hai',
      'Water on the floor near the juice stall',
      'Mic is not working',
    ]) {
      test(text, () => expect(Triage.looksUrgent(text), isFalse));
    }
  });

  test('Kinds of problem', () {
    expect(Triage.classify('my son is missing').key, 'lost');
    expect(Triage.classify('bahut paani hai floor par').key, 'hazard');
    expect(Triage.classify('someone is bleeding').key, 'injury');
    expect(Triage.classify('bheed bahut zyada hai').key, 'queue');
    expect(Triage.classify('xyz').key, 'other');
    expect(Triage.classify('my son is missing').severity, Severity.high);
  });
}
