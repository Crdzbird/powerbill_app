import 'package:flutter_test/flutter_test.dart';
import 'package:local_preferences/local_preferences.dart';

void main() {
  late MemoryPreferences prefs;

  setUp(() => prefs = MemoryPreferences());

  group('reading and writing', () {
    test('round-trips every type the real store accepts', () async {
      await prefs.write('string', value: 'es');
      await prefs.write('int', value: 3);
      await prefs.write('double', value: 1.5);
      await prefs.write('bool', value: true);
      await prefs.write('list', value: ['ree_pvpc', 'esios_pvpc']);

      expect(prefs.read<String>('string'), 'es');
      expect(prefs.read<int>('int'), 3);
      expect(prefs.read<double>('double'), 1.5);
      expect(prefs.read<bool>('bool'), isTrue);
      expect(prefs.read<List<String>>('list'), ['ree_pvpc', 'esios_pvpc']);
    });

    test('an absent key reads null', () {
      expect(prefs.read<String>('never-written'), isNull);
    });

    test('rejects a type the platform store cannot hold', () {
      // The real store throws here rather than silently dropping the write,
      // so a test that stores something exotic must fail the same way.
      expect(
        () => prefs.write('bad', value: DateTime(2026, 8, 2)),
        throwsArgumentError,
      );
    });

    test('a type mismatch on read throws, as it does in production', () async {
      // `Preferences.read` is `get(key) as T?`, so this is a TypeError there
      // too. A fake that returned null instead would hide the bug.
      await prefs.write('int', value: 3);
      expect(() => prefs.read<String>('int'), throwsA(isA<TypeError>()));
    });
  });

  group('clearing', () {
    test('removes one key and leaves the rest', () async {
      await prefs.write('keep', value: 'yes');
      await prefs.write('drop', value: 'no');

      await prefs.clear('drop');

      expect(prefs.read<String>('drop'), isNull);
      expect(prefs.read<String>('keep'), 'yes');
    });

    test('clearAll empties the store', () async {
      await prefs.write('a', value: 1);
      await prefs.write('b', value: 2);

      await prefs.clearAll();

      expect(prefs.values, isEmpty);
    });
  });

  group('seeding and inspection', () {
    test('starts from the values it was given', () {
      final seeded = MemoryPreferences(initial: {'locale': 'es'});
      expect(seeded.read<String>('locale'), 'es');
    });

    test('exposes what was written, without letting it be edited', () async {
      await prefs.write('locale', value: 'es');

      expect(prefs.values, {'locale': 'es'});
      expect(
        () => prefs.values['locale'] = 'en',
        throwsUnsupportedError,
        reason: 'a test must not be able to reach past write()',
      );
    });
  });

  group('listen', () {
    test('emits the current value once and closes', () async {
      // Documenting the real contract, not an improved one: `Preferences`
      // reads the key and completes. It does *not* notify on later writes,
      // despite the name, so nothing in the app may rely on that.
      await prefs.write('locale', value: 'es');

      expect(await prefs.listen<String>('locale').toList(), ['es']);
    });

    test('emits null for a key that was never written', () async {
      expect(await prefs.listen<String>('missing').toList(), [null]);
    });
  });

  test('is substitutable for the real datasource', () {
    // The point of the whole file: `PreferencesDataSource` is sealed, so this
    // assignment is only possible because the fake lives inside the library.
    const PreferencesDataSource? real = null;
    final PreferencesDataSource fake = MemoryPreferences();
    expect(fake, isNot(real));
  });

  group('a string list', () {
    test('comes back as one, whatever it is stored as', () async {
      final preferences = MemoryPreferences();

      await preferences.write<List<String>>('runs', value: ['a', 'b']);

      expect(preferences.read<List<String>>('runs'), ['a', 'b']);
    });

    test('is held widened, the way the platform hands it back', () async {
      // The point of the fake is that passing here is evidence about a
      // device. `SharedPreferences.get` returns `List<Object?>` however the
      // list went in, so keeping the narrower type made a broken cast pass in
      // every test and crash the Best hours card on a phone.
      final preferences = MemoryPreferences();

      await preferences.write<List<String>>('runs', value: ['a']);

      expect(preferences.values['runs'], isA<List<Object?>>());
      expect(preferences.values['runs'], isNot(isA<List<String>>()));
    });

    test('reads back from a seeded widened list', () {
      // What a store restored from disk actually holds.
      final preferences = MemoryPreferences(
        initial: {
          'runs': <Object?>['a', 'b'],
        },
      );

      expect(preferences.read<List<String>>('runs'), ['a', 'b']);
    });

    test('listen yields it narrowed too', () async {
      final preferences = MemoryPreferences(
        initial: {
          'runs': <Object?>['a'],
        },
      );

      expect(await preferences.listen<List<String>>('runs').first, ['a']);
    });
  });
}
