import 'package:flutter/material.dart';
import 'package:shifoumi/pages/gamePage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffc5c1c1),
      body: Container(
        width: MediaQuery.of(context).size.width* 0.8,
        margin: EdgeInsets.all(20),
        padding: EdgeInsets.only(left: 20, right: 20, bottom: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.topCenter,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Pierre ',
                      style: TextStyle(
                          fontFamily: "SHIFOUMI",
                          fontSize: 45
                      ),
                    ),
                    Image.asset("assets/images/pierre.png", width: 50,)
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image.asset("assets/images/feuille.png", width: 50,),
                    Text(
                      'Papier',
                      style: TextStyle(
                          fontFamily: "SHIFOUMI",
                          fontSize: 45
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      'Ciseaux',
                      style: TextStyle(
                          fontFamily: "SHIFOUMI",
                          fontSize: 45
                      ),
                    ),
                    Image.asset("assets/images/ciseaux.png", width: 50,)
                  ],
                ),
              ],
            ),
            SizedBox(height: 100,),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => GamePage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: Text(
                'Jouer',
                style: TextStyle(
                    fontFamily: "SHIFOUMI",
                    fontSize: 30,
                    color: Color(0xff420a16)
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
