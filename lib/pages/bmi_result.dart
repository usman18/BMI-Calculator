import 'package:bmi_cal/components/custom_card.dart';
import 'package:bmi_cal/utilities/constants.dart';
import 'package:material_ui/material_ui.dart';

class ResultPage extends StatelessWidget {
  final String bmi;
  final String status;

  const ResultPage({super.key, required this.bmi, required this.status});

  @override
  Widget build(BuildContext context) {

    String bmiWhole = bmi.substring(0 ,bmi.indexOf("."));
    String bmiPrecision = bmi.substring(bmi.indexOf("."), bmi.length);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          'BMI CALCULATOR',
          style: kAppBarTextStyle,
        ),
      ),
      body: Container(
        margin: EdgeInsets.symmetric(vertical: 60, horizontal: 20),
        child: CustomCard(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    textBaseline: TextBaseline.alphabetic,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    children: <Widget>[
                      Text(bmiWhole,
                        style: TextStyle(
                          fontSize: 100,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff565568),
                        ),
                      ),
                      Text(bmiPrecision,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff565568),
                        ),
                      )
                    ],
                  ),
                  Text(status,
                    style: TextStyle(
                      letterSpacing: 1.5,
                      color: Colors.green,
                      fontSize: 30,
                      fontWeight: FontWeight.bold
                    ),
                  ),

                  ListTile(
                    title: ElevatedButton(onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.secondary,
                        padding: const EdgeInsets.all(18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40)
                        ),
                      ),
                      child: const Text('RE-CALCULATE',
                        style: TextStyle(
                          color: Colors.white,
                          letterSpacing: 1.5,
                          fontSize: 20
                        ),
                      ),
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
