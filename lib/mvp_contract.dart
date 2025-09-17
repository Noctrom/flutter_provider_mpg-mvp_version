// these are the interfaces that declare how the view talks to the presenter (MvpContract_Presenter) and
// how the Presenter can update the view (MvpContract_View)

// The word "Contract" here is meant to imply a set of specific functional interfaces
// that support the MVP interaction needed for the MPG calculator idea.

// The functions that are declared in MvpContract_View are functions that must be implemented
// in any "view" or UI that will update the calculated MPG in the UI.
abstract class MvpContract_View {
  void updateTotalBill(double totalBill);
}

// The functions that are declared as part of the Presenter interface must be implemented by
// any "presenter" that can perform MPG calculations for the app.
abstract class MvpContract_Presenter {
  void calculateBill(double billAmount, double tipPercent);
}
