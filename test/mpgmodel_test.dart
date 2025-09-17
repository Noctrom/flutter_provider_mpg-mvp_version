import 'package:flutter_provider_example/models/tipCalc_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('bill calculator', () {
    final tipCalc = TipCalcModel();

    test('calculates total bill correctly', () {
      tipCalc.calculate(70,0.12);
      expect(tipCalc.totalBill, closeTo(78.4, 0.0001));

      tipCalc.calculate(32, 0.15);
      expect(tipCalc.totalBill, closeTo(36.8, 0.0001));
    });

    test('handles bill = 0', () {
      tipCalc.calculate(0, 0.12,);
      expect(tipCalc.totalBill, closeTo(0, 0.0001));
    });
  });
}