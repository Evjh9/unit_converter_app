
import '../data/unit_data.dart';

class ConversionService {
  static double convert(
    double value,
    String category,
    String from,
    String to,
  ) {
    if (from == to) return value;

    switch (category) {
      case 'Length':
        return value *
            UnitData.lengthFactors[from]! /
            UnitData.lengthFactors[to]!;

      case 'Weight':
        return value *
            UnitData.weightFactors[from]! /
            UnitData.weightFactors[to]!;

      case 'Temperature':
        return convertTemperature(value, from, to);

      default:
        return value;
    }
  }

  static double convertTemperature(
    double value,
    String from,
    String to,
  ) {
    double celsius;

    switch (from) {
      case 'Fahrenheit':
        celsius = (value - 32) * 5 / 9;
        break;
      case 'Kelvin':
        celsius = value - 273.15;
        break;
      default:
        celsius = value;
    }

    switch (to) {
      case 'Fahrenheit':
        return celsius * 9 / 5 + 32;
      case 'Kelvin':
        return celsius + 273.15;
      default:
        return celsius;
    }
  }
}
