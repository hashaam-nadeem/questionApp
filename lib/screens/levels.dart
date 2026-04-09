import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thequestion/Provider/dataprovider.dart';
import 'package:thequestion/apihelper/basehelper.dart';
import 'package:thequestion/models/questionmodel.dart';
import 'package:thequestion/screens/homePage.dart';
import 'package:thequestion/utils/routes.dart';
import 'package:thequestion/widgets/customappbar.dart';

class Levels extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Levels();
  }
}

class _Levels extends State<Levels> {
  var width, height;
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    width = MediaQuery.of(context).size.width;
    height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: UpperBar(
        barName: "Levels",
      ),
      body: Container(
        width: width,
        height: height,
        child: Column(
          children: [
            FutureBuilder(
              future: BaseHelper().getLevels(context),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return Expanded(
                    child: ListView.builder(
                        itemBuilder: (context, int index) {
                          return levelList(index, snapshot.data);
                        },
                        itemCount: snapshot.data.length),
                  );
                } else {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget levelList(int index, List<LevelResult> result) {
    return GestureDetector(
      onTap: () {
        Provider.of<DataProvider>(context, listen: false).setCounterZero();
        AppRoutes.push(
            context,
            HomePage(
              questions: result[index].questions,
            ));
      },
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: width,
                height: height * .1,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Container(
                          margin: EdgeInsets.only(right: 5),
                          width: width * .13,
                          height: height * .06,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  index.isEven ? Colors.orange : Colors.white),
                          child: Center(
                            child: index.isEven
                                ? Text(
                                    "50%",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  )
                                : Icon(Icons.done, color: Colors.green),
                          ),
                        ),
                        Expanded(
                          child: Text("Level $index",
                              style:
                                  TextStyle(color: Colors.black, fontSize: 14)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(width: width, height: 2, color: Colors.grey),
        ],
      ),
    );
  }
}
