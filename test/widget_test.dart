import 'package:flutter_test/flutter_test.dart';
import 'package:store_catalog/theme/app_theme.dart';

void main() {
  test('El tema claro tiene Material 3 activado', () {
    expect(AppTheme.light.useMaterial3, isTrue);
  });

  test('El tema oscuro tiene Material 3 activado', () {
    expect(AppTheme.dark.useMaterial3, isTrue);
  });
}