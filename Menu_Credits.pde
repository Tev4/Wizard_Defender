/**
 * Fonction pour afficher le menu des credits
 */
void credits() {
  //Affichage de toutes les images et textes du menu
  background(10, 14, 17);
  textSize(30);
  textAlign(CENTER);
  text("Credits", width/2, 50);
  boutonRetour.resize(50, 50);
  image(boutonRetour, width/2 - 25, 450);
  text("Graphismes", width/2, 190);
  textSize(18);
  text("Sprites du squelette : wulax", width/2, 220);
  text("Fond d'ecran du gameplay : Little Malice", width/2, 250);
  textSize(25);
  text("Musiques", width/2, 300);
  textSize(18);
  text("Menu : The Bard's Tale by RandomMind", width/2, 330);

  //Bouton retour
  //Si le joueur passe sa souris au dessus du bouton
  if (mouseX >= width/2-25 && mouseX <= width/2+25 && mouseY >= 450 && mouseY <= 500 && credits == true) { 
    //"Surlignage" du bouton
    filtreClair.resize(50, 50);
    image(filtreClair, width/2 - 25, 450);

    //Un son s'active
    if (buttonMouseoverActivation == true) {
      buttonMouseover.trigger();
      buttonMouseoverActivation = false;
    }
    //Si le joueur fais un clique gauche, le menu credits disparait et il reviens sur le menu principal
    if (mousePressed && mouseButton == LEFT) {
      credits = false;
    }
  } else {
    //Reinitialisation de la variable qui active le son du bouton quand le joueur n'est plus dessus
    buttonMouseoverActivation = true;
  }
}
