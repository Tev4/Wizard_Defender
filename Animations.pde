/**
 * Fonction pour animer le squelette
 */
void animationMonstre() {
  if (freezeSpeed == 1) {
    //Incrémentation du timer
    delaiAnim = delaiAnim+1; //Le jeu se rafraichis 60 fois par seconde donc delaiAnim = delaiAnim+60 a chaque seconde

    if (delaiAnim == 40/9*2) {//Chargement de l'image n°1 
      monstre = loadImage("animations/sprite1.png");
    }
    if (delaiAnim == 40/9*3) {//Chargement de l'image n°2
      monstre = loadImage("animations/sprite2.png");
    }
    if (delaiAnim == 40/9*4) {//Chargement de l'image n°3
      monstre = loadImage("animations/sprite3.png");
    }
    if (delaiAnim == 40/9*5) {//Chargement de l'image n°4
      monstre = loadImage("animations/sprite4.png");
    }
    if (delaiAnim == 40/9*6) {//Chargement de l'image n°5
      monstre = loadImage("animations/sprite5.png");
    }
    if (delaiAnim == 40/9*7) {//Chargement de l'image n°6
      monstre = loadImage("animations/sprite6.png");
    }
    if (delaiAnim == 40/9*8) {//Chargement de l'image n°7
      monstre = loadImage("animations/sprite7.png");
    }
    if (delaiAnim == 40) { //L'animation est terminée au bout de 0.67 secondes
      monstre = loadImage("animations/sprite8.png");//Chargement de la derniere image
      delaiAnim = 0;//Réinitialisation du timer pour reprendre le cycle a 0
    }
  }
}
