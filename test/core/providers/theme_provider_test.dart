import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neostate_laundromat/core/providers/theme_provider.dart';

import '../../helpers/test_helpers.dart';

void main() {
  group('AppThemeMode provider', () {
    test('defaults to ThemeMode.system', () {
      final container = createTestContainer();

      expect(container.read(appThemeModeProvider), ThemeMode.system);
    });

    test('updates state when setThemeMode is called', () {
      final container = createTestContainer();

      container.read(appThemeModeProvider.notifier).setThemeMode(ThemeMode.dark);

      expect(container.read(appThemeModeProvider), ThemeMode.dark);
    });
  });
}
