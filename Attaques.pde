/**
 * Fonction pour lancer l'attaque principale
 */
void tirPrincipal() {
  if ((mouseButton == LEFT) && (movingR == false) && (movingL == false) && (shooting == false)) {
    //Sauvegarde des coordonnées ou le joueur a tiré
    tirX = px;
    tirY = py;

    //Lancement du son de tir
    fireball.trigger();

    //Change l'orientation du joueur
    personnage = loadImage("textures/pFaceTop.png");

    //Enclenche le déplacement de la boule de feu
    shooting = true;
  }
}

/**
 * Fonction pour déplacer la boule de feu quand le joueur a tiré
 */
void tirPrincipalDeplacement() {
  if (shooting == true) {

    //Affiche la boule de feu
    image(projectile, tirX+5, tirY);

    //Déplace la boule de feu vers le haut
    tirY = tirY - bulletSpeed;

    //Si la boule de feu touche le squelette, il meurt et la boule de feu est réinitialisée 
    if (tirX+12 >= mobX && tirX+12 <= mobX+25 && tirY <= mobY) {
      mobY = -50;
      tirY = 0;
    }
    //Si la balle sors de l'écran ou touche le squelette, le tir est réinitialisé pour que le joueur puisse re-tirer
    if (tirY <= 0) {
      shooting = false;
    }
  }
}

/**
 * Fonction pour lancer le sort freeze
 */
void freeze() {
  if ((mouseButton == RIGHT) && (freezeCD == false)) {
    freezeSpeed = 0; //Empeche le monstre de descendre
    freezeTimer = 0; //Enclenche le timer qui compte la durée du sort
    freezeCDCount = 600; //Enclenche le timer qui compte le temps de recharge du sort
    freezeIcon = loadImage("textures/freezeIconOnCD.png"); //L'image du sort deviens grisée pour indiquer qu'il est en train de se recharger
    freezeCD = true; //Activation du temps de recharge
  }
}

/**
 * Fonction pour afficher la glace sur le squelette et afficher la durée restante du sort Freeze
 */
void freezeDuree() {
  if (freezeTimer < 180 && freezeCD == true) {
    //Incrémentation du timer
    freezeTimer = freezeTimer + 1;

    //Affichage de la glace
    image(frozen, mobX+3, mobY);

    //Affichage du temps restant de l'effet sous le squelette
    fill(18, 44, 82);
    rect(mobX, mobY+52, 30, 5);
    fill(60, 140, 255);
    rect(mobX, mobY+52, (180 - freezeTimer)/6, 5);
  } else {
    //Le squelette peut de nouveau bouger
    freezeSpeed = 1;
  }
}

/**
 * Fonction qui gère le temps de recharge du sort Freeze
 */
void freezeCooldown() { 
  if (freezeCD == true) {
    //Affichage du temps de recharge restant
    textAlign(CENTER);
    text(ceil(freezeCDCount/60), 30, 60);

    //Décrémentation de la variable temps de recharge
    if (freezeCDCount > 0) {
      freezeCDCount = freezeCDCount - 1;
    } 
    //Si le temps de recharge est terminé, l'icone du sort reprends ses couleurs et le joueur peut de nouveau l'utiliser
    else if (freezeCDCount == 0) {
      freezeIcon = loadImage("textures/freezeIcon.png");
      freezeCD = false;
    }
  }
}
