
class UnitData {
  static const Map<String, List<String>> categories = {
    'Length': [
      'Meter',
      'Kilometer',
      'Centimeter',
      'Mile',
      'Foot',
      'Inch',
    ],
    'Weight': [
      'Kilogram',
      'Gram',
      'Milligram',
      'Pound',
      'Ounce',
    ],
    'Temperature': [
      'Celsius',
      'Fahrenheit',
      'Kelvin',
    ],
  };

  static const Map<String, double> lengthFactors = {
    'Meter': 1,
    'Kilometer': 1000,
    'Centimeter': 0.01,
    'Mile': 1609.344,
    'Foot': 0.3048,
    'Inch': 0.0254,
  };

  static const Map<String, double> weightFactors = {
    'Kilogram': 1,
    'Gram': 0.001,
    'Milligram': 0.000001,
    'Pound': 0.45359237,
    'Ounce': 0.028349523125,
  };
}
