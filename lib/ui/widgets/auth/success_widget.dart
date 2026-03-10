import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/contacts_provider.dart';
import '../../../providers/messages_provider.dart';

import '../../../helper/utils.dart';

import '../../screens/home_screen.dart';

import '../../utils/colors.dart';

class SuccessWidget extends StatefulWidget {


  @override
  State<SuccessWidget> createState() => _SuccessWidgetState();
}

class _SuccessWidgetState extends State<SuccessWidget> {

  int seconds = 1;
  Timer? timer;

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds == 0) {
        timer.cancel();
        context.read<MessagesProvider>().init();
        context.read<ContactsProvider>().init();
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => HomeScreen()));
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          //Message app SVG
          Container(
            color: Theme.of(context).primaryColor,
            height: 350,
            width: double.infinity,
          ),

          //Image
          Positioned(
            top: 40,
            right: 0,
            left: 0,
            height: 250,
            child: Image.asset(Utils.successAsset),
          ),

          Positioned(
            top: 390,
            right: 0,
            left: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Login Process Successful",
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: "Poppins",
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 35),

                  //View Messages Button
                  /*CustomRaisedButton(
                    buttonColor: Theme.of(context).primaryColor,
                    onPressed: () {
                      context.read<MessagesProvider>().init();
                      context.read<ContactsProvider>().init();
                      Navigator.of(context).pushNamed(HomeScreen.routeName);
                    },
                    height: 45,
                    // width: 200,//removed this constant width because some buttons were overflowing
                    text: "",
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "View messages",
                          style: TextStyle(
                            fontFamily: "Poppins",
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(width: 12),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 22,
                        )
                      ],
                    ),
                  ),*/
                  Transform.scale(
                    scale: 0.5,
                    child: CircularProgressIndicator(color: appBlue,),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
