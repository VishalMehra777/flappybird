// import 'dart:async';

// import 'package:flappybird/barrirer.dart';
// import 'package:flappybird/bird.dart';
// import 'package:flutter/material.dart';

// class HomepageS extends StatefulWidget {
//   const HomepageS({super.key});

//   @override
//   State<HomepageS> createState() => _HomepageSState();
// }

// class _HomepageSState extends State<HomepageS> {
//   static double birdYAxis = 0;
//   double time = 0;
//   double height = 0;
//   double initialHeight = birdYAxis;
//   bool gameHasStarted = false;
//   static double barrierXone = 1;
//   double barrierXtwo = barrierXone + 1.5;
//   int score = 0;
//   int highscore = 0;
//   void jump() {
//     setState(() {
//       time = 0;
//       initialHeight = birdYAxis;
//     });
//   }

//   void startGame() {
//     gameHasStarted = true;
//     Timer.periodic(Duration(milliseconds: 60), (timer) {
//       time += 0.04;
//       // make it smaller for smoother gravity

//       height = -4.9 * time * time + 2.8 * time;

//       setState(() {
//         birdYAxis = initialHeight - height;
//       });

//       setState(() {
//         if (barrierXone < -2) {
//           barrierXone += 3.5;
//         } else {
//           barrierXone -= 0.05;
//         }
//       });

//       setState(() {
//         if (barrierXtwo < -2) {
//           barrierXtwo += 3.5;
//         } else {
//           barrierXtwo -= 0.05;
//         }
//       });

//       if (birdYAxis > 1) {
//         timer.cancel();
//         gameHasStarted = false;
//       }
//     });
//   }

//   void _showGameOverDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false, // Prevents closing by tapping outside
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: Colors.brown,
//           title: const Text(
//             "GAME OVER",
//             style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//           ),
//           content: Text(
//             "Score: $score\nHighscore: $highscore",
//             style: const TextStyle(color: Colors.white, fontSize: 18),
//           ),
//           actions: <Widget>[
//             TextButton(
//               child: const Text(
//                 "PLAY AGAIN",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               onPressed: () {
//                 if (score > highscore) {
//                   highscore = score;
//                 }

//                 // Reset all game variables
//                 setState(() {
//                   birdYAxis = 0;
//                   score = 0;
//                   gameHasStarted = false;
//                   time = 0;
//                   height = 0;
//                   initialHeight = 0;
//                 });

//                 Navigator.of(context).pop(); // Close the dialog
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (gameHasStarted) {
//           jump();
//         } else {
//           startGame();
//         }
//       },
//       child: Scaffold(
//         body: Column(
//           children: [
//             Expanded(
//               flex: 2,
//               child: Stack(
//                 children: [
//                   AnimatedContainer(
//                     alignment: Alignment(0, birdYAxis),
//                     duration: Duration(milliseconds: 0),
//                     color: Colors.blue,
//                     child: Bird(),
//                   ),
//                   Container(
//                     alignment: Alignment(0, -0.3),
//                     child: gameHasStarted
//                         ? Text("")
//                         : Text(
//                             "Tap To Play",
//                             style: TextStyle(fontSize: 20, color: Colors.white),
//                           ),
//                   ),
//                   AnimatedContainer(
//                     alignment: Alignment(barrierXone, 1.1),
//                     duration: Duration(microseconds: 0),
//                     child: Barrirer(size: 200.011),
//                   ),
//                   AnimatedContainer(
//                     alignment: Alignment(barrierXone, -1.1),
//                     duration: Duration(microseconds: 0),
//                     child: Barrirer(size: 200.011),
//                   ),
//                   AnimatedContainer(
//                     alignment: Alignment(barrierXtwo, 1.1),
//                     duration: Duration(microseconds: 0),
//                     child: Barrirer(size: 150.011),
//                   ),
//                   AnimatedContainer(
//                     alignment: Alignment(barrierXtwo, -1.1),
//                     duration: Duration(microseconds: 0),
//                     child: Barrirer(size: 250.011),
//                   ),
//                 ],
//               ),
//             ),
//             Container(height: 15, color: Colors.green),
//             Expanded(
//               child: Container(
//                 color: Colors.brown,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "SCORE",
//                           style: TextStyle(color: Colors.white, fontSize: 20),
//                         ),
//                         SizedBox(height: 20),
//                         Text(
//                           "0",
//                           style: TextStyle(color: Colors.white, fontSize: 35),
//                         ),
//                       ],
//                     ),
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           "BEST SCORE",
//                           style: TextStyle(color: Colors.white, fontSize: 20),
//                         ),
//                         SizedBox(height: 20),
//                         Text(
//                           "10",
//                           style: TextStyle(color: Colors.white, fontSize: 35),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(home: HomepageS(), debugShowCheckedModeBanner: false),
  );
}

// Bird Widget
class Bird extends StatelessWidget {
  const Bird({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 50,
      decoration: const BoxDecoration(
        color: Colors.yellow,
        shape: BoxShape.circle,
      ),
    );
  }
}

// Barrier Widget
class Barrirer extends StatelessWidget {
  final double size;
  const Barrirer({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: size,
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}

// Main Game Page
class HomepageS extends StatefulWidget {
  const HomepageS({super.key});

  @override
  State<HomepageS> createState() => _HomepageSState();
}

class _HomepageSState extends State<HomepageS> {
  static double birdYAxis = 0;
  double time = 0;
  double height = 0;
  double initialHeight = birdYAxis;
  bool gameHasStarted = false;

  double barrierXone = 1.5;
  double barrierXtwo = 3.0;
  double barrierSizeOne = 200;
  double barrierSizeTwo = 250;

  int score = 0;
  int highscore = 0;

  void jump() {
    setState(() {
      time = 0;
      initialHeight = birdYAxis;
    });
  }

  void startGame() {
    gameHasStarted = true;
    Timer.periodic(const Duration(milliseconds: 50), (timer) {
      time += 0.04;
      height = -4.9 * time * time + 2.8 * time;
      setState(() {
        birdYAxis = initialHeight - height;

        // Move barriers
        barrierXone -= 0.05;
        barrierXtwo -= 0.05;

        // Reset barrier positions when off-screen
        if (barrierXone < -2) {
          barrierXone += 3.5;
          score++;
        }
        if (barrierXtwo < -2) {
          barrierXtwo += 3.5;
          score++;
        }

        // Collision detection
        if ((barrierXone - 0.05 < 0.0 &&
                barrierXone + 0.05 > 0.0 &&
                (birdYAxis > 1 - barrierSizeOne / 400 ||
                    birdYAxis < -1 + (400 - barrierSizeOne) / 400)) ||
            (barrierXtwo - 0.05 < 0.0 &&
                barrierXtwo + 0.05 > 0.0 &&
                (birdYAxis > 1 - barrierSizeTwo / 400 ||
                    birdYAxis < -1 + (400 - barrierSizeTwo) / 400))) {
          timer.cancel();
          gameHasStarted = false;
          _showGameOverDialog();
        }

        // Bird hits the ground
        if (birdYAxis > 1) {
          birdYAxis = 1;
          timer.cancel();
          gameHasStarted = false;
          _showGameOverDialog();
        }
      });
    });
  }

  void _showGameOverDialog() {
    if (score > highscore) {
      highscore = score;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.brown,
          title: const Text(
            "GAME OVER",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: Text(
            "Score: $score\nHighscore: $highscore",
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  birdYAxis = 0;
                  time = 0;
                  initialHeight = 0;
                  barrierXone = 1.5;
                  barrierXtwo = 3.0;
                  score = 0;
                  gameHasStarted = false;
                });
                Navigator.of(context).pop();
              },
              child: const Text(
                "PLAY AGAIN",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (gameHasStarted) {
          jump();
        } else {
          startGame();
        }
      },
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 2,
              child: Stack(
                children: [
                  AnimatedContainer(
                    alignment: Alignment(0, birdYAxis),
                    duration: const Duration(milliseconds: 0),
                    color: Colors.blue,
                    child: const Bird(),
                  ),
                  Container(
                    alignment: const Alignment(0, -0.3),
                    child: gameHasStarted
                        ? const Text("")
                        : const Text(
                            "Tap To Play",
                            style: TextStyle(fontSize: 20, color: Colors.white),
                          ),
                  ),
                  AnimatedContainer(
                    alignment: Alignment(barrierXone, 1.1),
                    duration: const Duration(milliseconds: 0),
                    child: Barrirer(size: barrierSizeOne),
                  ),
                  AnimatedContainer(
                    alignment: Alignment(barrierXone, -1.1),
                    duration: const Duration(milliseconds: 0),
                    child: Barrirer(size: 400 - barrierSizeOne),
                  ),
                  AnimatedContainer(
                    alignment: Alignment(barrierXtwo, 1.1),
                    duration: const Duration(milliseconds: 0),
                    child: Barrirer(size: barrierSizeTwo),
                  ),
                  AnimatedContainer(
                    alignment: Alignment(barrierXtwo, -1.1),
                    duration: const Duration(milliseconds: 0),
                    child: Barrirer(size: 400 - barrierSizeTwo),
                  ),
                ],
              ),
            ),
            Container(height: 15, color: Colors.green),
            Expanded(
              child: Container(
                color: Colors.brown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "SCORE",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "$score",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 35,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "BEST SCORE",
                          style: TextStyle(color: Colors.white, fontSize: 20),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          "$highscore",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 35,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
