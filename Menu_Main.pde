/**
 * Fonction pour afficher le menu principal
 */
void menu() {
  PImage backgroundMenu;
  PImage bouton;

  backgroundMenu = loadImage("textures/menu.png");
  bouton = loadImage("textures/bouton.PNG");

  //Affichage de toutes les images et textes du menu
  image(backgroundMenu, 0, 0);
  image(bouton, 75, 350); //Bouton mode facile
  image(bouton, 200, 350); //Bouton mode normal
  image(bouton, 325, 350); //Bouton mode difficile
  image(logo, 50, 65);

  //Redimensionnement du bouton pour le bouton credits
  bouton.resize(80, 30);
  image(bouton, 400, 20); //Bouton credits

  //Mise en boucle de la musique du menu principal
  if (musiqueMenuActivation == true) {
    musiqueMenu.rewind();
    musiqueMenu.loop();
    musiqueMenuActivation = false;
  }

  textFont(pixel);
  textAlign(CENTER);
  fill(93, 222, 168);
  textSize(15);
  text("Credits", 440, 40);
  textSize(18);
  text("Facile", 125, 395);
  text("Normal", 250, 395);
  text("Difficile", 375, 395);
  image(couronne, 95, 410);
  image(couronne, 220, 410);
  image(couronne, 345, 410);

  //Lecture des meilleurs scores
  highscore = loadStrings("data/highscore.txt");
  text(highscore[0], 135, 425); //Affichage du meilleur score du mode facile
  text(highscore[1], 260, 425); //Affichage du meilleur score du mode normal
  text(highscore[2], 385, 425); //Affichage du meilleur score du mode difficile

  // Bouton mode facile
  //Si le joueur passe sa souris au dessus du bouton
  if (mouseX >= 75 && mouseX <= 175 && mouseY >= 350 && mouseY <= 450 && credits == false) {
    //"Surlignage" du bouton
    image(filtreClair, 75, 350);

    //Un son s'active
    if (buttonMouseoverActivation == true) {
      buttonMouseover.trigger();
      buttonMouseoverActivation = false;
    }
    //Si le joueur fais un clique gauche, le menu principal disparait le jeu se lance en mode facile
    if (mousePressed && mouseButton == LEFT) {
      difficulte = 0;
      menu = false;
    }
    //Bouton mode normal
    //Si le joueur passe sa souris au dessus du bouton
  } else if (mouseX >= 200 && mouseX <= 300 && mouseY >= 350 && mouseY <= 450 && credits == false) {
    //"Surlignage" du bouton
    image(filtreClair, 200, 350);

    //Un son s'active
    if (buttonMouseoverActivation == true) {
      buttonMouseover.trigger();
      buttonMouseoverActivation = false;
    }
    //Si le joueur fais un clique gauche, le menu principal disparait le jeu se lance en mode normal
    if (mousePressed && mouseButton == LEFT) {
      difficulte = 1;
      menu = false;
    }
    // Bouton mode difficile
    //Si le joueur passe sa souris au dessus du bouton
  } else if (mouseX >= 325 && mouseX <= 425 && mouseY >= 350 && mouseY <= 450 && credits == false) {
    //"Surlignage" du bouton
    image(filtreClair, 325, 350);

    //Un son s'active
    if (buttonMouseoverActivation == true) {
      buttonMouseover.trigger();
      buttonMouseoverActivation = false;
    }
    //Si le joueur fais un clique gauche, le menu principal disparait le jeu se lance en mode difficile
    if (mousePressed && mouseButton == LEFT) {
      difficulte = 2;
      menu = false;
    }
    //Bouton credits
    //Si le joueur passe sa souris au dessus du bouton
  } else if (mouseX >= 400 && mouseX <= 480 && mouseY >= 20 && mouseY <= 50 && credits == false) {
    //"Surlignage" du bouton
    filtreClair.resize(80, 30);
    image(filtreClair, 400, 20);

    //Un son s'active
    if (buttonMouseoverActivation == true) {
      buttonMouseover.trigger();
      buttonMouseoverActivation = false;
    }
    //Si le joueur fais un clique gauche, le menu principal disparait le menu des crédits s'affiche
    if (mousePressed && mouseButton == LEFT) {
      credits = true;
    }
  } else {
    //Reinitialisation de la variable qui active le son du bouton quand le joueur n'est plus dessus et redimensionnage du filtre "Surlignage"
    filtreClair.resize(100, 100);
    buttonMouseoverActivation = true;
  }
}
