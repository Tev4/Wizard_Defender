/**
 * Fonction pour gérer le déplacement et l'apparition du squelette
 */
void monstre() {
  //la vitesse du monstre augmente de plus en plus selon la difficulté
  //Mode Facile
  if (speedTimer == 60 && difficulte == 0) { //Chaque seconde la vitesse du monstre augmente de 0.075
    mobSpeed = mobSpeed + 0.075;
    speed = speed + 0.075;

    //Réinitialisation du timer
    speedTimer = 0;
  }
  //Mode Normal
  if (speedTimer == 60 && difficulte == 1) { //Chaque seconde la vitesse du monstre augmente de 0.1
    mobSpeed = mobSpeed + 0.1;
    speed = speed + 0.1;

    //Réinitialisation du timer
    speedTimer = 0;
  }
  //Mode Difficile
  if (speedTimer == 60 && difficulte == 2) { //Chaque seconde la vitesse du monstre augmente de 0.125
    mobSpeed = mobSpeed + 0.125;
    speed = speed + 0.125;

    //Réinitialisation du timer
    speedTimer = 0;
  } else {
    //Incrémentation du timer qui permet d'augmenter la vitesse du jeu
    speedTimer = speedTimer + 1;
  }

  //Déplacement automatique des monstres vers le bas
  if (mobY < mobYMax && mobY != -50) {

    mobY = mobY + mobSpeed * freezeSpeed;
  }
  //Calculs des dégats subis
  if (mobY >= mobYMax && mort == false && menu == false) {
    damageTaken = damageTaken + 1;
  }
  //Réinitialise le squelette quand il s'est fait toucher ou quand il touche le chateau
  if (mobY >= mobYMax || mobY == -50) {
    mobY = 0;
    //Enlève l'effet de gel du squelette car il est mort
    freezeTimer = 180;
  }
  //Coordonnée X du spawn du squelette aléatoire
  if (mobY == 0) {
    mobX = int(random(0, 20))*25;
  }
}
