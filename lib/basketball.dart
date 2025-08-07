import 'package:flutter/material.dart';

class BasketballScreen extends StatefulWidget {
  const BasketballScreen({super.key});

  @override
  State<BasketballScreen> createState() => _BasketballScreenState();
}

enum Team { Team_A, Team_B, Reset }

class _BasketballScreenState extends State<BasketballScreen> {
  int team_a_Score = 0;
  int team_b_Score = 0;

  void addPoints(Team team, {int points = 0}) {
    setState(() {
      switch (team) {
        case Team.Team_A:
          team_a_Score += points;
          break;
        case Team.Team_B:
          team_b_Score += points;
          break;
        case Team.Reset:
          team_a_Score = team_b_Score = 0;
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
        title: const Text(
          "points counter",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 30),
        ),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  const Text(
                    "Team A",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "$team_a_Score",
                    style: const TextStyle(
                      fontSize: 200,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_A, points: 1);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 1 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_A, points: 2);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 2 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_A, points: 3);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 3 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
              Container(height: 500, width: 1, color: Colors.black),
              Column(
                children: [
                  const Text(
                    "Team B",
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "$team_b_Score",
                    style: const TextStyle(
                      fontSize: 200,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_B, points: 1);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 1 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_B, points: 2);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 2 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      addPoints(Team.Team_B, points: 3);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: const StadiumBorder(),
                    ),
                    child: const Text(
                      "Add 3 point",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 60),
          ElevatedButton(
            onPressed: () {
              addPoints(Team.Reset);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
            ),
            child: const Text("Reset", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}
