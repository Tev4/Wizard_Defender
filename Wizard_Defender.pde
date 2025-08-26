//Importation de bibliothèques externes
import ddf.minim.*;

//Variables de toutes les images
PImage personnage;
PImage background;
PImage tree1;
PImage tree2;
PImage tour1;
PImage tour2;
PImage shadow;
PImage shadow2;
PImage pFaceLeft;
PImage pFaceRight;
PImage projectile;
PImage monstre;
PImage freezeIcon;
PImage frozen;
PImage hp1;
PImage hp2;
PImage hp3;
PImage hp4;
PImage hp5;
PImage noHp;
PImage logo;
PImage filtreClair;
PImage filtreClairMort;
PImage boutonRetour;
PImage boutonRetourMort;
PImage boutonRestart;
PImage couronne;
PImage rightClick;

//Variable timer pour l'animation du monstre
float delaiAnim = 0;

//Variable de difficulté
byte difficulte; //0 = facile / 1 = moyen / 2 = difficile

//Variables d'activation des menus
boolean menu = true;
boolean mort = false;
boolean credits = false;

//Coordonnées du personnage
float px= 225;
float py= 465;
float pxSave;
float pySave;
float pxSave2;

//Coordonnées des monstres
float mobX = 250;
float mobY = 0;

//Variable qui empeche le monstre de descendre plus bas que le chateau
float mobYMax = 400;

//Vitesses de déplacement
float speed = 3; //Vitesse du joueur
int freezeSpeed = 1;
float mobSpeed = 1; //Vitesse du squelette
boolean movingR = false;
boolean movingL = false;

//Variable des dégâts subis
int damageTaken = 0;

//Variables d'activations des tirs / sorts
boolean shooting = false;
boolean freezeCD = false;

//Variables pour le sort Freeze
int freezeCDCount = 0;
int freezeTimer = 0;

//Coordonnées du tir principal
float tirX;
float tirY;

//Vitesse du tir principal
float bulletSpeed = 7;

//Variable timer pour l'augmentation de la vitesse de jeu
int speedTimer = 0;

//Variables de score
float score;
int scoreSave;

//Variables d'enregistrement du meilleur score
boolean newHighscore = false;
String[] highscore = new String[3];

//Variables de musique
Minim minim;

AudioPlayer musiqueMenu;
AudioSample buttonMouseover;
AudioSample fireball;
AudioSample lose;

//Variables d'activation des musiques
boolean musiqueMenuActivation = true;
boolean buttonMouseoverActivation = false;
boolean lost = false;

//Variables police d'écriture
PFont pixel;

void setup() {
  //Définition de la résolution du jeu
  size (500, 500);

  //Création de l'objet Minim
  minim = new Minim(this);

  //Chargement des musiques
  chargementMusiques();

  //Chargement des images
  chargementTextures();

  //Chargement des polices
  chargementPolices();
} // FIN SETUP

void draw() {
  //Affichage des menus
  if (menu == true && credits == false) {
    menu();
  }
  if (credits == true) {
    credits();
  }

  //CODE JEU
  if (menu == false && (mort == false) && credits == false) {

    //Arret de la musique du menu principal si le joueur entre en jeu
    if (menu == false) {
      musiqueMenu.pause();
    }

    //Dessin du terrain de jeu
    image(background, 0, 0);
    image(monstre, mobX+3, mobY); //Squelette
    image(tree1, 50, 0); //Arbre en haut a gauche
    image(tree2, 400, 70); //Arbre a droite
    image(shadow, 30, 432); //Ombre de la tour du chateau à gauche
    image(shadow, 295, 432); //Ombre de la tour du chateau à droite
    image(personnage, px, py); //Sorcier
    image(freezeIcon, 5, 30); //Icone du sort Freeze
    image(rightClick, 15, 80); //Icone d'un clic droit en dessous du sort

    //Animation du monstre
    animationMonstre();

    //Affichage des points de vie
    affichagehp();

    //Affichage et déplacement du monstre
    monstre();

    //Déplacements du joueur
    deplacementFluide();

    //Gère le fonctionnement du sort Freeze
    freezeCooldown();
    freezeDuree();

    //Rends certains objets transparents lorsque un monstre ou le personnage passe dessous
    transparenceObjets();

    //TIR
    tirPrincipalDeplacement();

    //Affichage des tours pour que les boules de feu soient tirées en dessous
    image(tour1, 50, 425);
    image(tour2, 315, 425);

    //Affichage du score
    affichageScore();
  } // FIN DU CODE JEU

  //Affichage de l'écran de mort
  mort();
} // FIN DU DRAW

void keyPressed() {
  //TOUCHES EN JEU
  if (menu == false  && (mort == false) && credits == false) {
    deplacementDroite(); //Le personnage se déplace à droite
    deplacementGauche(); //Le personnage se déplace à gauche
  }
}

void keyReleased() {
  if (menu == false && (mort == false) && credits == false) { 
    deplacementPetit(); //Déplace le personnage d'une case si le joueur appuies sur le clavier rapidement
    deplacementDroiteStop(); //Arrete le déplacement quand le joueur va vers la droite
    deplacementGaucheStop(); //Arrete le déplacement quand le joueur va vers la gauche
  }
}

void mousePressed() {
  if (menu == false  && (mort == false) && credits == false) {
    tirPrincipal(); //Le joueur tire
    freeze(); //Le joueur utilise le sort Freeze
  }
}
