import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thequestion/Provider/dataprovider.dart';
import 'package:thequestion/localization/language_constants.dart';
import 'package:thequestion/models/UserModel.dart';
import 'package:thequestion/models/questionmodel.dart';
import 'package:thequestion/routes/route_constants.dart';
import 'package:thequestion/screens/OfferingVendors.dart';
import 'package:thequestion/screens/QuestionsScreen.dart';
import 'package:thequestion/screens/SubmitAnswer.dart';
import 'package:thequestion/screens/VendorOffers.dart';
import 'package:thequestion/screens/resultScreen.dart';
import 'package:thequestion/utils/colors.dart';
import 'package:thequestion/widgets/bottomnav.dart';
import 'package:thequestion/utils/const.dart';
import 'package:thequestion/widgets/noenoughcoins.dart';
import '../main.dart';

class HomePage extends StatefulWidget {
  List<Questions> questions;
  HomePage({this.questions});
  static void setLocalView(BuildContext context, int value) {
    _HomePageState state = context.findAncestorStateOfType<_HomePageState>();
    state.setView(value);
  }

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String language;
  int view = 0;
  setView(value) {
    setState(() {
      view = value;
    });
  }

  @override
  void initState() {
    //setlanguage();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    int index = Provider.of<DataProvider>(context, listen: false).currentIndex;
    var coins = Provider.of<DataProvider>(context, listen: false).getCoins;
    print("current index" + index.toString());
    print("pending coins: " + coins.toString());
    return Scaffold(
      bottomNavigationBar: coins == 0
          ? NotEnoughCoins()
          : bottomNav(hint: widget.questions[index].correctAnswer),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        //title: Text(getTranslated(context, widget.apptitle.title)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [appColor, lighAppColor],
                  begin: Alignment(0.0, 2),
                  end: Alignment(0.1, 0.0),
                  tileMode: TileMode.repeated)),
        ),
        actions: <Widget>[
          InkWell(
            child: Container(
                margin: EdgeInsets.all(20), child: Icon(Icons.wallet_giftcard)),
            onTap: () {
              //  Navigator.pushNamed(context, giftPageRoute);
            },
          )
        ],
      ),
      body: view == 0
          ? Center(
              child: QuestionsScreen(
                questions: widget.questions,
                index: index,
              ),
            )
          : view == 1
              ? SubmitAnswer()
              : view == 2
                  ? ResultScreen(
                      correct: true,
                    )
                  : view == 3
                      ? ResultScreen(
                          correct: false,
                        )
                      : view == 5
                          ? OfferingVendors()
                          : view == 6
                              ? VendorOffers()
                              : null,
      // drawer: Drawer(
      //   child: _drawerList(),
      // ),
    );
  }

  Container _drawerList() {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            margin: EdgeInsets.zero,
            decoration: BoxDecoration(color: lighAppColor),
            padding: EdgeInsets.zero,
            child: Center(
              //  height: 20,
              child: Column(
                //  mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage('assets/img/appLogo.png'),
                    height: MediaQuery.of(context).size.height * .2,
                    width: MediaQuery.of(context).size.height / 3,
                  ),
                ],
              ),
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.home_outlined,
              color: drawerItemColors,
              //  size: 30,
            ),
            title: Text(
              getTranslated(context, 'home'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              setView(0);
              // Navigating to About Page
              //    Navigator.pushNamed(context, aboutRoute);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.account_circle_outlined,
              color: drawerItemColors,
              //  size: 30,
            ),
            title: Text(
              getTranslated(context, 'profile'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              // Navigating to About Page
              //    Navigator.pushNamed(context, aboutRoute);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.local_offer_outlined,
              color: drawerItemColors,

              //   size: 30,
            ),
            title: Text(
              getTranslated(context, 'offers'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              //setView(5);
              // Navigating to About Page
              //    Navigator.pushNamed(context, settingsRoute);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.share_outlined,
              color: drawerItemColors,
              //  size: 30,
            ),
            title: Text(
              getTranslated(context, 'share_with_others'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              // Navigating to About Page
              //    Navigator.pushNamed(context, settingsRoute);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.text_snippet_outlined,
              color: drawerItemColors,
              // size: 30,
            ),
            title: Text(
              getTranslated(context, 'terms_and_conditions'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              // Navigating to About Page
              //    Navigator.pushNamed(context, settingsRoute);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.contact_support_sharp,
              color: drawerItemColors,
            ),
            title: Text(
              getTranslated(context, 'about_us'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              // Navigating to About Page
              //    Navigator.pushNamed(context, settingsRoute);
            },
          ),
          // ListTile(
          //   leading: Icon(
          //     Icons.language,
          //     color: drawerItemColors,
          //     //  size: 30,
          //   ),
          //   title: Text(
          //     language == "en"
          //         ? getTranslated(context, "arabic")
          //         : language == "ar"
          //             ? getTranslated(context, "english")
          //             : "Language",
          //     style: TextStyle(
          //       color: drawerItemColors,
          //       fontSize: 16,
          //     ),
          //   ),
          //   onTap: () {
          //     _saveLanguage();
          //     // To close the Drawer
          //     //  Navigator.pop(context);
          //     // Navigating to About Page
          //     //    Navigator.pushNamed(context, settingsRoute);
          //   },
          // ),

          ListTile(
            leading: Icon(Icons.logout, color: drawerItemColors
                //  size: 30,
                ),
            title: Text(
              getTranslated(context, 'log_out'),
              style: TextStyle(
                color: drawerItemColors,
                fontSize: 16,
              ),
            ),
            onTap: () {
              // To close the Drawer
              Navigator.pop(context);
              // Navigating to About Page
              //    Navigator.pushNamed(context, settingsRoute);
            },
          ),
        ],
      ),
    );
  }
}
