
import 'package:flutter_test/flutter_test.dart';
import 'package:unit_converter_app/services/conversion_service.dart';

void main() {
  group('Length Conversion', () {
    test('Meter to Kilometer', () {
      expect(
        ConversionService.convert(1000, 'Length', 'Meter', 'Kilometer'),
        closeTo(1, 0.000001),
      );
    });
  });

  group('Weight Conversion', () {
    test('Kilogram to Gram', () {
      expect(
        ConversionService.convert(1, 'Weight', 'Kilogram', 'Gram'),
        closeTo(1000, 0.000001),
      );
    });
  });

  group('Temperature Conversion', () {
    test('Celsius to Fahrenheit', () {
      expect(
        ConversionService.convert(0, 'Temperature', 'Celsius', 'Fahrenheit'),
        closeTo(32, 0.000001),
      );
    });

    test('Kelvin to Celsius', () {
      expect(
        ConversionService.convert(273.15, 'Temperature', 'Kelvin', 'Celsius'),
        closeTo(0, 0.000001),
      );
    });
  });

  test('Same unit conversion', () {
    expect(
      ConversionService.convert(50, 'Length', 'Meter', 'Meter'),
      50,
    );
  });
}
