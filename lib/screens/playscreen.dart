import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:thequestion/screens/coinsscreen.dart';
import 'package:thequestion/screens/levels.dart';
import 'package:thequestion/utils/colors.dart';
import 'package:thequestion/utils/routes.dart';

class PlayScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _PlayScreen();
  }
}

class _PlayScreen extends State<PlayScreen> {
  var height, width;
  @override
  Widget build(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
          width: width,
          height: height,
          child: Column(
            children: [
              SizedBox(
                height: height * .05,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.library_music,
                    color: appColor,
                    size: 40,
                  ),
                  SizedBox(
                    width: width * .03,
                  ),
                ],
              ),
              SizedBox(
                height: height * .25,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      AppRoutes.push(context, Levels());
                    },
                    child: Container(
                      width: width * .42,
                      height: height * .08,
                      decoration: BoxDecoration(
                        color: appColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Icon(Icons.play_circle_fill_rounded,
                                  color: Colors.white, size: 35),
                              Text(
                                "play",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: height * .02,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: width * .42,
                    height: height * .1,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              child: Container(
                                margin: EdgeInsets.only(right: 5),
                                width: width * .2,
                                height: height * .1,
                                decoration: BoxDecoration(
                                  color: appColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                    child: Image.asset("assets/img/ad.png",
                                        color: Colors.white,
                                        width: 30,
                                        height: 30)),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                AppRoutes.push(context, Coins());
                              },
                              child: Container(
                                width: width * .2,
                                height: height * .1,
                                decoration: BoxDecoration(
                                  color: appColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                    child: Image.asset("assets/img/coin.png",
                                        color: Colors.white,
                                        width: 30,
                                        height: 30)),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          )),
    );
  }
}
