/**
 * Fonction pour enclencher le déplacement vers la gauche
 */
void deplacementGauche() {
  if ((keyCode == LEFT) && (px != 0) && (movingR == false) && (movingL == false)) {
    pxSave = px; //Sauvegarde sur 2 variables de la postion du joueur
    pxSave2 = px;
    movingL = true; //Enclenche le déplacement a gauche
    personnage = pFaceLeft; //Change l'orientation du joueur
  }
}
/**
 * Fonction pour enclencher le déplacement vers la droite
 */
void deplacementDroite() {
  if ((keyCode == RIGHT) && (px != 475) && (movingR == false) && (movingL == false)) {
    pxSave = px;
    pxSave2 = px;
    movingR = true;
    personnage = pFaceRight;
  }
}
/**
 * Fin du déplacement du joueur vers la droite (se situe dans le keyReleased)
 */
void deplacementDroiteStop() {
  if (keyCode == RIGHT) {
    px = pxSave;
    movingR = false;
  }
}
/**
 * Fin du déplacement du joueur vers la gauche (se situe dans le keyReleased)
 */

void deplacementGaucheStop() {
  if (keyCode == LEFT) {
    px = pxSave;
    movingL = false;
  }
}
/**
 * Permet de déplacer le personnage et de toujours l'aligner avec les cases d'apparition du squelette
 */
void deplacementFluide() {
  //Vers la droite
  if (movingR == true && px != 475) {
    //Déplacement du joueur
    px = px + speed;

    //Alignement du joueur si il est entre deux "cases"
    if (px >= pxSave+25 && px != 475 + speed) {
      pxSave = pxSave+25;
      px = pxSave;
    }
  }
  //Vers la gauche
  if (movingL == true && px != 0) {
    //Déplacement du joueur
    px = px - speed;

    //Alignement du joueur si il est entre deux "cases"
    if (px <= pxSave-25 && px != 0 - speed) {
      px = pxSave-25;
      pxSave = pxSave-25;
    }
  }
}
/**
 * Assure le déplacement si le joueur appuie rapidement sur une touche de déplacement
 */

void deplacementPetit() {
  //Vers la droite
  if (px < pxSave2 + 25 && keyCode == RIGHT) {
    px = pxSave2 + 25;
    pxSave = pxSave + 25;
  }
  //Vers la droite
  if (px > pxSave2 - 25 && keyCode == LEFT) {
    px = pxSave2 - 25;
    pxSave = pxSave - 25;
  }
}
