
import 'package:flutter/material.dart';
import '../data/unit_data.dart';
import '../services/conversion_service.dart';
import '../widgets/unit_dropdown.dart';
import '../widgets/result_card.dart';

class ConverterScreen extends StatefulWidget {
  const ConverterScreen({super.key});

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController inputController =
      TextEditingController(text: '1');

  String category = 'Length';
  String fromUnit = 'Meter';
  String toUnit = 'Kilometer';

  double result = 0;
  String? error;

  @override
  void initState() {
    super.initState();
    result = ConversionService.convert(
      1,
      category,
      fromUnit,
      toUnit,
    );
  }

  void calculate() {
    final value = double.tryParse(inputController.text.trim());

    if (value == null || !value.isFinite) {
      setState(() {
        error = 'Please enter a valid number';
      });
      return;
    }

    final converted = ConversionService.convert(
      value,
      category,
      fromUnit,
      toUnit,
    );

    setState(() {
      result = converted;
      error = null;
    });
  }

  void changeCategory(String? value) {
    if (value == null) return;

    setState(() {
      category = value;
      fromUnit = UnitData.categories[value]![0];
      toUnit = UnitData.categories[value]![1];
    });

    calculate();
  }

  void swapUnits() {
    setState(() {
      final temp = fromUnit;
      fromUnit = toUnit;
      toUnit = temp;
    });

    calculate();
  }

  void resetConverter() {
    inputController.text = '1';

    setState(() {
      fromUnit = UnitData.categories[category]![0];
      toUnit = UnitData.categories[category]![1];
    });

    calculate();
  }

  String formatResult(double value) {
    if (value == 0) return '0';
    return value.toStringAsPrecision(8);
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final availableUnits = UnitData.categories[category]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF3F6FB),
        elevation: 0,
        centerTitle: false,
        title: const Row(
          children: [
            Icon(
              Icons.swap_horizontal_circle_rounded,
              color: Color(0xFF2563EB),
              size: 30,
            ),
            SizedBox(width: 10),
            Text(
              'Unit Converter',
              style: TextStyle(
                color: Color(0xFF172554),
                fontWeight: FontWeight.bold,
                fontSize: 21,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF2563EB),
                        Color(0xFF1D4ED8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.calculate_rounded,
                        color: Colors.white,
                        size: 38,
                      ),
                      SizedBox(height: 18),
                      Text(
                        'Convert Anything.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Fast and accurate unit conversions',
                        style: TextStyle(
                          color: Color(0xFFDCE8FF),
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Conversion Settings',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF172554),
                        ),
                      ),
                      const SizedBox(height: 22),
                      UnitDropdown(
                        label: 'Category',
                        value: category,
                        units: UnitData.categories.keys.toList(),
                        onChanged: changeCategory,
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Enter Value',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF334155),
                        ),
                      ),
                      const SizedBox(height: 9),
                      TextField(
                        controller: inputController,
                        keyboardType:
                            const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        onChanged: (_) => calculate(),
                        decoration: InputDecoration(
                          hintText: 'Enter a number',
                          prefixIcon: const Icon(
                            Icons.edit_rounded,
                            color: Color(0xFF2563EB),
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF8FAFC),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: Color(0xFF2563EB),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      UnitDropdown(
                        label: 'From',
                        value: fromUnit,
                        units: availableUnits,
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => fromUnit = value);
                          calculate();
                        },
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: IconButton.filledTonal(
                          onPressed: swapUnits,
                          icon: const Icon(
                            Icons.swap_vert_rounded,
                            size: 25,
                          ),
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFEAF1FF),
                            foregroundColor: const Color(0xFF2563EB),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      UnitDropdown(
                        label: 'To',
                        value: toUnit,
                        units: availableUnits,
                        onChanged: (value) {
                          if (value == null) return;
                          setState(() => toUnit = value);
                          calculate();
                        },
                      ),
                      const SizedBox(height: 25),
                      if (error != null)
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEEEE),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Text(
                            error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                      else
                        ResultCard(
                          result: formatResult(result),
                          unit: toUnit,
                        ),
                      const SizedBox(height: 20),
                      OutlinedButton.icon(
                        onPressed: resetConverter,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Reset Converter'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF2563EB),
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          side: const BorderSide(
                            color: Color(0xFFBFDBFE),
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'UNIT CONVERTER • SIMPLE • FAST • ACCURATE',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 11,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
