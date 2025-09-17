// The "Model" that does the calculation for the application
// this is a standalone class that has no dependencies on Flutter
class TipCalcModel {
  double _totalBill = 0.0;
  double tipAmount = 0.0;

  double get totalBill => _totalBill;

  
  void calculate(double billAmount, double tipPercent) {
    if (billAmount > 0) {
      tipAmount = (billAmount * tipPercent);
      _totalBill = (tipAmount + billAmount);
    }
    else {
      _totalBill = 0.0;
    }
  }
}