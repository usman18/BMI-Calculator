import 'package:bmi_cal/components/controller_row.dart';
import 'package:bmi_cal/utilities/calculator_brain.dart';
import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../utilities/constants.dart';
import '../components/custom_card.dart';
import 'bmi_result.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Gender _selectedGender = Gender.male;

  int age = 21;
  int weight = 60;
  int height = 175;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text('BMI CALCULATOR', style: kAppBarTextStyle),
      ),
      body: Container(
        margin: EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Expanded(
                    child: CustomCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            'Age',
                            style: kLabelTextStyle,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            '$age',
                            style: kLargeTextStyle,
                          ),
                          ValueController(onPlusPressed: () {
                            setState(() {
                              age++;
                            });
                          }, onMinusPressed: () {
                            setState(() {
                              age--;
                            });
                          }),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: CustomCard(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            'Weight',
                            style: kLabelTextStyle,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            '$weight',
                            style: kLargeTextStyle,
                          ),
                          ValueController(
                            onPlusPressed: () {
                              setState(() {
                                weight++;
                              });
                            },
                            onMinusPressed: () {
                              setState(() {
                                weight--;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: CustomCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'Height',
                      style: kLabelTextStyle,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Text(
                      '$height',
                      style: kLargeTextStyle,
                    ),
                    Slider(
                        value: height.toDouble(),
                        min: 120,
                        max: 220,
                        activeColor: Theme.of(context).colorScheme.secondary,
                        inactiveColor: Colors.grey[400],
                        onChanged: (double newValue) {
                          setState(() {
                            height = newValue.round();
                          });
                        }),
                  ],
                ),
              ),
            ),
            Expanded(
              child: CustomCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      'Gender',
                      style: kLabelTextStyle,
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "I'm",
                          style: kLargeTextStyle,
                        ),
                        SizedBox(
                          width: 30,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: <Widget>[
                            GestureDetector(
                              child: FaIcon(
                                FontAwesomeIcons.mars,
                                color: _selectedGender == Gender.male
                                    ? Colors.blue
                                    : Colors.grey[400],
                                size: 40,
                              ),
                              onTap: () {
                                _updateGender(Gender.male);
                              },
                            ),
                            SizedBox(
                              width: 20,
                            ),
                            GestureDetector(
                              child: FaIcon(
                                FontAwesomeIcons.venus,
                                color: _selectedGender == Gender.female
                                    ? Colors.pink
                                    : Colors.grey[400],
                                size: 40,
                              ),
                              onTap: () {
                                _updateGender(Gender.female);
                              },
                            ),
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: FloatingActionButton(
                onPressed: () {
                  BMI calculator = BMI(height: height, weight: weight);

                  Navigator.push(context, MaterialPageRoute(builder: (_) {
                    return ResultPage(
                      bmi: calculator.calculateBMI(),
                      status: calculator.getResult(),
                    );
                  }));
                },
                child: FaIcon(FontAwesomeIcons.calculator),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateGender(Gender gender) {
    debugPrint(gender.toString());
    setState(() {
      _selectedGender = gender;
    });
  }
}
