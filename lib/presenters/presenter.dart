import 'package:flutter_provider_example/models/tipCalc_model.dart';
import 'package:flutter_provider_example/mvp_contract.dart';

// the presenter's job is to take "events" or "actions" from the
// view (the UI) and then use the "Model" to do the work.
// if any state changes in the model, the presenter will
// need to directly inform the view using the MvpContract_View interface 
// function calls that the view implements.
//
// the presenter is given is't view in the constructor
// the view will create the presenter and pass "this" as the view

///
///
class Presenter implements MvpContract_Presenter {
  final MvpContract_View _view;

  late TipCalcModel tipCalc = TipCalcModel();

  Presenter(this._view);

  // this is the glue code that links the view to the model via the presenter
  // the presenter gets called when the user clicks the calculte button in the UI. The information
  // from the UI is sent to the presenter in this function call and the presenter can then do the
  // work.  After that, if necessary, the presenter can inform the view using the MvpContract_View functions
  // that were previously declared in the "contract".
  @override
  void calculateBill(double billAmount, double tipPercent) {

    // do the work requested 
    tipCalc.calculate(billAmount, tipPercent);
    // in this case, we also will need to make sure the view is 
    // udpated with the new MPG value
    _view.updateTotalBill(
      tipCalc.totalBill
    );
  }
}

