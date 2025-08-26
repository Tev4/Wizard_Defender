/**
 * Fonction pour savoir quand le joueur est mort et afficher le menu lié a sa mort
 */
void mort() {
  if (mort == false) {
    if (difficulte == 0 && damageTaken >= 5) {
      mort = true;
      lost = true;
      if (lost == true) {
        lose.trigger();
        lost = false;
      }
    }
    if (difficulte == 1 && damageTaken >= 3) {
      mort = true;
      lost = true;
      if (lost == true) {
        lose.trigger();
        lost = false;
      }
    }
    if (difficulte == 2 && damageTaken >= 1) {
      mort = true;
      lost = true;
      if (lost == true) {
        lose.trigger();
        lost = false;
      }
    }
  } else if (mort == true) {

    //REINITIALISATION DES VARIABLES
    freezeCDCount = 600;
    damageTaken = 0;
    speed = 3;
    mobSpeed = 1;
    px= 225;
    py= 465;
    mobX = 250;
    mobY = 0;
    score = 0;

    //Affichage de toutes les images du menu
    PImage backgroundMort;
    backgroundMort = loadImage("textures/mort.png");
    image(backgroundMort, 0, 0);
    boutonRetourMort.resize(50, 50);
    image(boutonRetourMort, width/2 - 62, 450);
    boutonRestart.resize(50, 50);
    image(boutonRestart, width/2 + 12, 450);

    //Affichage de tout les textes du menu
    textAlign(CENTER);
    textFont(pixel);
    textSize(50);
    text("GAME OVER", width/2, 200);
    textSize(20);
    text("Score : " + scoreSave, width/2, height/2);

    //Sauvegarde du nouveau meilleur score
    if (scoreSave > Integer.parseInt(highscore[0]) && difficulte == 0) { //Si c'est en mode Facile
      newHighscore = true;
      highscore[0] = Integer.toString(scoreSave);
      saveStrings("data/highscore.txt", highscore);
    } else if (scoreSave > Integer.parseInt(highscore[1]) && difficulte == 1) { //Si c'est en mode Normal
      newHighscore = true;
      highscore[1] = Integer.toString(scoreSave);
      saveStrings("data/highscore.txt", highscore);
    } else if (scoreSave > Integer.parseInt(highscore[2]) && difficulte == 2) { //Si c'est en mode Difficile
      newHighscore = true;
      highscore[2] = Integer.toString(scoreSave);
      saveStrings("data/highscore.txt", highscore);
    } else if (newHighscore == true) {
      text("NOUVEAU MEILLEUR SCORE !", width/2, height/2+20);
    }

    // Bouton restart
    //Si le joueur passe sa souris au dessus du bouton
    if (mouseX >= width/2+12 && mouseX <= width/2+62 && mouseY >= 450 && mouseY <= 500 && mort == true) {
      //"Surlignage" du bouton
      filtreClairMort.resize(50, 50);
      image(filtreClairMort, width/2 + 12, 450);

      //Un son s'active
      if (buttonMouseoverActivation == true) {
        buttonMouseover.trigger();
        buttonMouseoverActivation = false;
      }
      //Si le joueur fais un clique gauche, le menu mort disparait et le jeu se relance
      if (mousePressed && mouseButton == LEFT) {
        newHighscore = false;
        mort = false;
      }
    }
    // Bouton retour
    //Si le joueur passe sa souris au dessus du bouton
    else if (mouseX >= width/2-62 && mouseX <= width/2-12 && mouseY >= 450 && mouseY <= 500 && mort == true) {
      //"Surlignage" du bouton
      filtreClairMort.resize(50, 50);
      image(filtreClairMort, width/2 - 62, 450);

      //Un son s'active
      if (buttonMouseoverActivation == true) {
        buttonMouseover.trigger();
        buttonMouseoverActivation = false;
      }
      //Si le joueur fais un clique gauche, le menu mort disparait et il reviens sur le menu principal
      if (mousePressed && mouseButton == LEFT) {
        musiqueMenuActivation = true;
        newHighscore = false;
        mort = false;
        menu = true;
      }
    } else {
      //Reinitialisation de la variable qui active le son du bouton quand le joueur n'est plus dessus et redimensionnage du filtre "Surlignage"
      filtreClair.resize(100, 100);
      buttonMouseoverActivation = true;
    }
  }
}
