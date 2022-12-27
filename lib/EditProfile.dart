import 'package:flutter/material.dart';
import 'package:omkarreal_application_123/updateprofile.dart';
// import 'package:omkar_development/updateprofile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'Drawer.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  var user11;
  var email11;
  void checkLogin112() async {
    SharedPreferences perf = await SharedPreferences.getInstance();
    String? val2 = perf.getString("user");
    String? val3 = perf.getString("email");
    setState(() {
      user11 = val2;
    });
    setState(() {
      email11 = val3;
    });
    // print("${user1}");
    if (val2 != null) {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkLogin112();
  }

  @override
  Widget build(BuildContext context) {
    var ScreenSize = MediaQuery.of(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(
                Icons.arrow_back_ios,
                color: Color(0xff09618E),
              ),
              onPressed: () {
                Navigator.pop(
                  context,
                  MaterialPageRoute(
                      builder: (context) => Drawer1(), maintainState: false),
                );
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (context) => const Drawer1()),
                // );
              },
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            );
          },
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 19.0,
            fontWeight: FontWeight.w700,
            color: Color(0xff09618E),
            fontFamily: 'Inter',
          ),
        ),
        centerTitle: true,
        // actions: [
        //   Container(
        //     width: 90,
        //     child: IconButton(
        //       icon: Text(
        //         "Edit Profile",
        //         style: TextStyle(
        //             color: Colors.black,
        //             fontSize: 14,
        //             fontWeight: FontWeight.w600),
        //       ),
        //       iconSize: 10,
        //       onPressed: () {},
        //     ),
        //   )
        // ],
      ),
      body: Center(
        child: Container(
          height: ScreenSize.size.height,
          // color: Colors.amber,
          width: ScreenSize.size.width * 0.95,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: ScreenSize.size.height * 0.06),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    // color: Colors.amber,
                    width: ScreenSize.size.width * 0.20,
                    child: Column(
                      children: [
                        CircleAvatar(
                          // backgroundColor: Color.fromARGB(255, 234, 208, 131),
                          radius: 40,
                          child: Icon(Icons.person, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    // color: Colors.amber,
                    width: ScreenSize.size.width * 0.70,
                    height: ScreenSize.size.height * 0.14,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Name   : ",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 73, 150, 188),
                                fontFamily: 'Inter',
                              ),
                            ),
                            Container(
                                // color: Colors.green,
                                width: ScreenSize.size.width * 0.48,
                                // height: ScreenSize.size.height * 0.03,
                                child: Text(
                                  "${user11}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color.fromARGB(255, 73, 150, 188),
                                    fontFamily: 'Inter',
                                  ),
                                  textAlign: TextAlign.justify,
                                )),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Email    : ",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 73, 150, 188),
                                fontFamily: 'Inter',
                              ),
                            ),
                            Container(
                                // color: Colors.green,
                                width: ScreenSize.size.width * 0.55,
                                // height: ScreenSize.size.height * 0.03,
                                child: Text(
                                  "${email11}",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color.fromARGB(255, 73, 150, 188),
                                    fontFamily: 'Inter',
                                  ),
                                  textAlign: TextAlign.justify,
                                )),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Phone  : ",
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color.fromARGB(255, 73, 150, 188),
                                fontFamily: 'Inter',
                              ),
                            ),
                            Container(
                                // color: Colors.green,
                                width: ScreenSize.size.width * 0.47,
                                // height: ScreenSize.size.height * 0.03,
                                child: Text(
                                  "1234567890",
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Color.fromARGB(255, 73, 150, 188),
                                    fontFamily: 'Inter',
                                  ),
                                  textAlign: TextAlign.justify,
                                )),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(
                height: ScreenSize.size.height * 0.05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MaterialButton(
                      color: Color.fromARGB(255, 70, 133, 164),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Updateprofile()),
                        );
                      },
                      child: Text("Edit Profile"))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
