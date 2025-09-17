import 'package:flutter/material.dart';
import 'package:flutter_provider_example/mvp_contract.dart';
import 'package:flutter_provider_example/presenters/presenter.dart';

class MainMPGPage extends StatefulWidget {
  const MainMPGPage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MainMPGPage> createState() => _MainMPGPageState();
}


//
// This is the "View" in the MVP pattern.
// It is the UI component that will create it's Presenter and then upon events, like
// button clicks, it can call the presenter to do the work
//
class _MainMPGPageState extends State<MainMPGPage> implements MvpContract_View  {

  late Presenter _presenter;

  // this is the data that the view displays
  // the updates from the presenter will change this as new values 
  // are calculated
  double localTotalBill = 0.0;

  @override
  void initState() {
    super.initState();

    // All views need to create their presenters.
    _presenter = Presenter(this);   
  }

  // //////////////////////////////////
  // this is the function that the presenter calls to update the view
  // that comes from the MvpContract_View abstract class declarations.
  // Note that this is the call that will also alert Flutter to rebuild the UI
  // by calling setState()
  @override
  void updateTotalBill(totalBill) {
    // the setState call tells Flutter that something has changed in this State
    // object, which causes it to rerun the build method below so that the
    // display can reflect the updated values. If we changed localMPGCopy
    // without calling setState(), then the build method would not be called
    // again, and so nothing would appear to happen.
    // setState is super important with rebuilding the UI in Flutter!
    setState(() {
      localTotalBill = totalBill;
    });
  } 
  

  // controllers are used for the text fields and we'll need to get
  // the values from the text fields when the user clicks the calculate button
  // so these need to be variables in the state class that we can access later
  final TextEditingController _billAmountController = TextEditingController();
  final TextEditingController _tipPercentController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MPG main page object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _billAmountController,
              decoration: InputDecoration(
                labelText: "Bill Amount: ",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _tipPercentController,
              decoration: InputDecoration(
                labelText: "Tip Amount As Decimal Please: ",
                border: OutlineInputBorder(),
              ),
            ),
           
            SizedBox(height: 20),

            // the calculated MPG value! this will
            // get rebuilt when the presenter calls updateMPG()
            // and the setState() call causes the build() function
            // to be called again
            const Text('Calculated total bill: '),
            Text(
              localTotalBill.toStringAsFixed(2),
              style: Theme.of(context).textTheme.headlineMedium,
            ),

          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // when the user clicks the calculate button, we need to get
          // the values from the text fields, convert them to numbers
          // and then call the presenter to do the work.
          double billAmount = double.tryParse(_billAmountController.text) ?? 0;
          double tipPercent = double.tryParse(_tipPercentController.text) ?? 0;
         

          // call the presenter to do the work instead of doing it here
          // this is the key to the MVP pattern - the view does not do
          // any of the work, it just gathers the information and then
          // calls the presenter to do the work
          _presenter.calculateBill(billAmount,tipPercent);
        },
        child: const Icon(Icons.calculate),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}