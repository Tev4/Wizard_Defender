/**
 * Fonction pour charger toutes les images de textures
 */
void chargementTextures() {
  personnage = loadImage("data/textures/pFaceTop.png");
  freezeIcon = loadImage("data/textures/freezeIcon.png");
  frozen = loadImage("data/textures/frozen.png");
  background = loadImage("data/textures/background.png");
  tree1 = loadImage("data/textures/tree1.png");
  tree2 = loadImage("data/textures/tree2.png");
  tour1 = loadImage("data/textures/tour.png");
  tour2 = loadImage("data/textures/tour.png");
  shadow = loadImage("data/textures/shadow.png");
  pFaceLeft = loadImage("data/textures/pFaceLeft.png");
  pFaceRight = loadImage("data/textures/pFaceRight.png");
  projectile = loadImage("data/textures/projectile.png");
  monstre = loadImage("data/animations/static.png");
  noHp = loadImage("data/textures/noHp.png");
  boutonRetour = loadImage("data/textures/boutonRetour.png");
  boutonRetourMort = loadImage("data/textures/boutonRetourMort.png");
  boutonRestart = loadImage("data/textures/boutonRestart.png");
  filtreClair = loadImage("data/textures/filtreClair.png");
  filtreClairMort = loadImage("data/textures/filtreClairMort.png");
  logo = loadImage("data/textures/logo.png");
  couronne = loadImage("data/textures/crown.png");
  rightClick = loadImage("data/textures/rightClick.png");
}
/**
 * Fonction pour charger tout les sons / musiques du jeu
 */
void chargementMusiques() {
  lose = minim.loadSample("data/sounds/lose.wav");
  fireball = minim.loadSample("data/sounds/fireball.wav");
  buttonMouseover = minim.loadSample("data/sounds/buttonMouseover.wav");
  musiqueMenu = minim.loadFile("data/sounds/menu.wav");
}
/**
 * Fonction pour charger toutes les polices d'écriture
 */
void chargementPolices() {
  pixel = createFont("data/fonts/ARCADEPI.TTF", 20);
}
