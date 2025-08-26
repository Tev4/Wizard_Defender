/**
 * Fonction pour afficher le nombre de points de vie selon la difficulté et les dégats subis
 */
void affichagehp() {
  //Affichage des hp
  if (difficulte == 0 && damageTaken == 0) { //MODE FACILE
    hp5 = loadImage("textures/hp.png"); //Rafraichissement de tout les hp en début de partie
    hp4 = loadImage("textures/hp.png");
    hp3 = loadImage("textures/hp.png");
    hp2 = loadImage("textures/hp.png");
    hp1 = loadImage("textures/hp.png");
  }
  if (difficulte == 0 && damageTaken >= 1) {// Le joueur a 4 points de vie restants
    hp5 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 0 && damageTaken >= 2) {// Le joueur a 3 points de vie restants
    hp4 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 0 && damageTaken >= 3) {// Le joueur a 2 points de vie restants
    hp3 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 0 && damageTaken >= 4) {// Le joueur a 1 point de vie restant
    hp2 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 1 && damageTaken == 0) { // MODE MOYEN
    hp1 = loadImage("textures/hp.png"); //Rafraichissement de tout les hp en début de partie
    hp2 = loadImage("textures/hp.png");
    hp3 = loadImage("textures/hp.png");
    hp4 = loadImage("textures/void.png");
    hp5 = loadImage("textures/void.png");
  }
  if (difficulte == 1 && damageTaken >= 1) { // Le joueur a 2 points de vie restants
    hp3 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 1 && damageTaken >= 2) {// Le joueur a 1 point de vie restant
    hp2 = noHp;//Le point de vie perdu devient gris
  }
  if (difficulte == 2 && damageTaken >= 0) {//MODE DIFFICILE
    hp1 = loadImage("textures/hp.png"); //Rafraichissement de tout les points de vie en début de partie
    hp2 = loadImage("textures/void.png");
    hp3 = loadImage("textures/void.png");
    hp4 = loadImage("textures/void.png");
    hp5 = loadImage("textures/void.png");
  }
  //Affichage de tout les coeurs (Points de vie)
  image(hp1, 0, 0);
  image(hp2, 25, 0);
  image(hp3, 50, 0);
  image(hp4, 75, 0);
  image(hp5, 100, 0);
}
