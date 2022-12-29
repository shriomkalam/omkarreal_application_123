import 'package:flutter/material.dart';

import '../Drawer.dart';
// import 'package:flutter_application_changesnew2/Drawer.dart';

class ElectricSuccesfuly extends StatefulWidget {
  const ElectricSuccesfuly({super.key});

  @override
  State<ElectricSuccesfuly> createState() => _ElectricSuccesfulyState();
}

class _ElectricSuccesfulyState extends State<ElectricSuccesfuly> {
  late int selectedRadio;
  @override
  void initState() {
    super.initState();
    selectedRadio = 0;
  }

  setSelectedRadio(val) {
    setState(() {
      selectedRadio = val;
    });
  }

  String dropdownvalue = '31';
  String dropdownvalue1 = '34';
  String dropdownvalue2 = '37';
  String dropdownvalue3 = '40';

  // List of items in our dropdown menu
  var items = [
    '31',
    '32',
    '33',
  ];
  var items1 = [
    '34',
    '35',
    '36',
  ];
  var items2 = [
    '37',
    '38',
    '39',
  ];
  var items3 = [
    '40',
    '41',
    '42',
  ];

  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return AlertDialog(
      // insetPadding: EdgeInsets.fromLTRB(13, 190, 10, 210),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(9),
      ),
      elevation: 10,
      title: Container(
        // width: ScreenSize.size.width,
        // color: Colors.green,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // SizedBox(
                  //   height: ScreenSize.size.height * 0.02,
                  // ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Electricity',
                        style: TextStyle(
                          fontSize: 15.0,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff09618E),
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                  // SizedBox(
                  //   height: ScreenSize.size.height * 0.01,
                  // ),
                  Row(
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            // width: ScreenSize.size.width * 0.81,
                            height: ScreenSize.size.height * 0.18,
                            // color: Colors.amber,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  // color: Colors.amber,
                                  width: ScreenSize.size.width * 0.61,
                                  height: ScreenSize.size.height * 0.17,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "Your Cleaning Request Submitted Successfully!.\n your tracking id is:-",
                                        // textAlign: TextAlign.justify,
                                        style: TextStyle(
                                            color: Colors.black, fontSize: 12),
                                      ),
                                      const SelectableText(
                                        '23AS569KION',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.blue),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              // Text(
            ]),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  // color: Colors.amber,
                  height: ScreenSize.size.height * 0.053,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                          height: ScreenSize.size.height * 0.053,
                          width: ScreenSize.size.width * 0.25,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                primary: Color(0xff0060AF),
                                // side:
                                //     BorderSide(color: Colors.white, width: 1),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4.0))),
                            child: Text(
                              "Ok",
                              style: TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w300,
                                color: Color(0xffFFFFFF),
                                fontFamily: 'Inter',
                              ),
                            ),
                            onPressed: () {
                              // Navigator.pushNamedAndRemoveUntil(
                              //     context, '/Drawer', (route) => true);
                              // Navigator.pushReplacement(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => Drawer1(),
                              //   ),
                              // );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Drawer1(),
                                ),
                              );
                            },
                          ))
                    ],
                  ),
                )
              ],
            ),
            SizedBox(
              height: ScreenSize.size.height * 0.03,
            ),
          ],
        ),
      ),
    );
  }
}
