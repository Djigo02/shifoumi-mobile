import 'dart:math';

import 'package:flutter/material.dart';

class GamePage extends StatefulWidget {
  GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  int scoreJoueur = 0;
  int scoreIA = 0;
  String choixJoueur = "";
  String choixIA = "";
  // Message du jeu
  String message = "Match NUL";

  List<String> choix = [
    "pierre",
    "feuille",
    "ciseaux"
  ];
  int displayUI = 0; // 0: Choix du joueur, 1: Résultat du jeu

  String choixOrdinateur() {
    Random random = Random();
    return choix[random.nextInt(choix.length)];
  }

  // Logique de jeu
  void FaireChoix(int choice){
    setState(() {
          // Mettre à jour le choix du joueur
          choixJoueur = choix[choice];
          // Simuler le choix de l'ordinateur
          choixIA = choixOrdinateur();

          if(choixJoueur == choixIA){
            // Match nul
            message = "Match nul";
          }else if(choixJoueur== "pierre" && choixIA == "ciseaux" ||
              choixJoueur == "feuille" && choixIA == "pierre" ||
              choixJoueur == "ciseaux" && choixIA == "feuille"){
            // Le joueur gagne
            scoreJoueur++;
            message = "Vous avez gagné";

          }else{
            // Le jouer perd
            scoreIA++;
            message = "Vous avez perdu";
          }
        }
    );
  }


  @override
  Widget build(BuildContext context) {



    return Scaffold(
      body: Container(
        padding: EdgeInsets.only(top: 50,left: 20, right: 20),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //------------ Liste joueurs et scores
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text(
                          'Vous',
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.grey,
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text(
                          'Ordinateur',
                          style: TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 10,),
                // Score
                Container(
                  margin: EdgeInsets.only(left: 8),
                  width: 180,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Score Joueur
                      Text(
                        '${scoreJoueur}',
                        style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'SHIFOUMI',
                            color: Colors.blueAccent
                        ),
                      ),
                      // Score Ordinateur
                      Text(
                        '${scoreIA}',
                        style: TextStyle(
                            fontSize: 25,
                            fontFamily: 'SHIFOUMI',
                            color: Colors.blueAccent
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 50,),
            //!------------ Fin Liste joueurs et scores


            displayUI != 0 ? Column(
              //------------ Message du jeu
              children: [
                Center(
                  child: Column(
                      children: [
                        ElevatedButton.icon(
                          onPressed: (){
                            setState(() {
                              displayUI = 0;
                            });
                          },
                          icon: Icon(Icons.refresh),
                          label: Text("Rejouer",
                            style: TextStyle(
                              color: Colors.white,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blueAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        Text("${message}",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 50,
                            fontFamily: 'SHIFOUMI',
                            color: Colors.blueAccent,
                          ),
                        )
                      ]
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text("Vous:"),
                    Image.asset("assets/images/${choixJoueur}.png", width: 50,),
                    Text("Ordinateur:"),
                    Image.asset("assets/images/${choixIA}.png", width: 50,),
                  ],
                ),
              ],
            )
            //!----------- Fin message
                :
            //-------------- Choix du joueur
            Column(
              children: [
                Center(
                  child: Text("Faites votre choix ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: 'SHIFOUMI',
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                // Images des choix
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        // Action pour Pierre
                        setState(() {
                          FaireChoix(0);
                          displayUI = 1;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset("assets/images/pierre.png", width: 40,),
                            Text(
                              'Pierre',
                              style: TextStyle(
                                  fontFamily: "SHIFOUMI",
                                  fontSize: 10
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Action pour feuille
                        setState(() {
                          FaireChoix(1);
                          displayUI = 1;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset("assets/images/feuille.png", width: 40,),
                            Text(
                              'Papier',
                              style: TextStyle(
                                  fontFamily: "SHIFOUMI",
                                  fontSize: 10
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        // Action pour Ciseaux
                        setState(() {
                          FaireChoix(2);
                          displayUI = 1;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Image.asset("assets/images/ciseaux.png", width: 40,),
                            Text(
                              'Ciseaux',
                              style: TextStyle(
                                  fontFamily: "SHIFOUMI",
                                  fontSize: 10
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            //!---------------- Fin choix du joueur

            //----------------- Quitter le jeu
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text(
                "Quitter",
                style: TextStyle(
                  fontFamily: "SHIFOUMI",
                  fontSize: 20,
                ),
              ),
            )
            //----------------- Fin quitter le jeu
          ],
        ),

      ),
    );
  }
}


