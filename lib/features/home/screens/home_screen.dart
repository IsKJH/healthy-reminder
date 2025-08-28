import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum Selection { option1, option2 }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String formattedDate = DateFormat("yyyy/MM/dd").format(DateTime.now());
  Selection selectionOption = Selection.option1;
  List week = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];
  List values = [0.8, 0.6, 0.2, 0.1, 0.3, 0.4, 0.9];

  String nickname = "";
  String bgImage = "";

  Future<void> loadNickname() async {
    SharedPreferences? prefs = await SharedPreferences.getInstance();
    setState(() {
      nickname = prefs.getString("nickname")!;
      bgImage = prefs.getString("gender") == "male"
          ? "assets/male_profile.png"
          : "assets/female_profile.png";
    });
  }

  @override
  void initState() {
    super.initState();
    loadNickname();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Text(formattedDate, style: TextStyle(fontSize: 20)),
          SizedBox(
            width: 100,
            height: 100,
            child: CircleAvatar(backgroundImage: AssetImage("assets/$bgImage")),
          ),
          Column(
            children: [
              Text("HI ${nickname!}!", style: TextStyle(fontSize: 20)),
              Text("You`re doing great today!", style: TextStyle(fontSize: 20)),
            ],
          ),
          Container(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadiusGeometry.circular(10),
              color: Colors.black12,
            ),
            width: double.infinity,
            height: 120,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Daily Goal", style: TextStyle(fontSize: 20)),
                Text(
                  "80%",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            child: Text("Activity Heatmap", style: TextStyle(fontSize: 25)),
          ),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<Selection>(
              style: ButtonStyle(
                padding: WidgetStateProperty.all(EdgeInsets.all(20)),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                ),
              ),
              segments: [
                ButtonSegment(value: Selection.option1, label: Text("Weekly")),
                ButtonSegment(value: Selection.option2, label: Text("Monthly")),
              ],
              selected: {selectionOption},
              onSelectionChanged: (Set<Selection> newSelection) {
                selectionOption = newSelection.first;
                print(newSelection);
                setState(() {});
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: week.length,
              itemBuilder: (BuildContext context, int index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Container(
                    padding: EdgeInsets.all(5),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Text(
                            week[index],
                            style: TextStyle(fontSize: 15),
                          ),
                        ),
                        Expanded(
                          child: Container(
                            height: 20,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadiusGeometry.circular(5),
                            ),
                            child: FractionallySizedBox(
                              widthFactor: values[index],
                              alignment: Alignment.centerLeft,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadiusGeometry.circular(
                                    5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 10),
                          child: Text("${values[index] * 100}%"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.go("/router-test");
            },
            child: const Text("테스트로 이동 버튼"),
          ),
        ],
      ),
    );
  }
}
