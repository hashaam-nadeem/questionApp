import 'package:flutter/material.dart';
import 'package:thequestion/utils/colors.dart';
import 'package:thequestion/utils/const.dart';
import 'package:thequestion/widgets/customappbar.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thequestion/Provider/dataprovider.dart';

class Coins extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Coins();
  }
}

class _Coins extends State<Coins> {
  var width;
  var height;
  var coins;
  @override
  Widget build(BuildContext context) {
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    coins = Provider.of<DataProvider>(context, listen: false).getCoins;
    // TODO: implement build
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UpperBar(
        barName: "Coins",
      ),
      body: Container(
        width: width,
        height: height,
        child: Column(
          children: [
            SizedBox(
              height: height * .06,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/img/coin.png",
                    color: appColor,
                    width: width * .5,
                    fit: BoxFit.cover,
                    height: height * .23)
              ],
            ),
            SizedBox(
              height: height * .01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("you have " + coins.toString() + " coins",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: appColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(
              height: height * .05,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                coinpaid("buy 10 coins for 0.99\$"),
              ],
            ),
            SizedBox(
              height: height * .01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                coinpaid("buy 100 coins for 8.99\$"),
              ],
            ),
            SizedBox(
              height: height * .01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                coinpaid("buy 500 coins for 16.99\$"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget coinpaid(String text) {
    return GestureDetector(
        onTap: () {
          Provider.of<DataProvider>(context, listen: false).reloadCoins(5);
          constValues().coinsbuyDialog(context);
        },
        child: Container(
          width: width * .55,
          height: height * .08,
          decoration: BoxDecoration(
            color: appColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text("$text",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ),
        ));
  }
}
