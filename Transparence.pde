/**
 * Fonction pour rendre certains objets transparents quand certaines entités passent en dessous
 */
void transparenceObjets() {
  //Les arbres deviennent transparents si il y a le squelette dans les feuilles
  //Arbre n°1
  if (mobX >= 50 && mobX <= 150 && mobY >= 0 && mobY <= 80) {
    tree1 = loadImage("textures/tree1Transparent.png");
  } else {
    //Le squelette n'est plus dessous donc la transparence s'enlève
    tree1 = loadImage("textures/tree1.png");
  }
  //Arbre n°2
  if (mobX >= 400 && mobX <= 500 && mobY >= 60 && mobY <= 160) {
    tree2 = loadImage("textures/tree2Transparent.png");
  } else {
    //Le squelette n'est plus dessous donc la transparence s'enlève
    tree2 = loadImage("textures/tree2.png");
  }


  //Les tours deviennent transparentes si le personnage passe en dessous
  //Tour n°1
  if (px >= 50 && px <= 186) {
    tour1 = loadImage("textures/tourTransparente.png");
  } else {
    //Le personnage n'est plus dessous donc la transparence s'enlève
    tour1 = loadImage("textures/tour.png");
  }
  //Tour n°2
  if (px >= 315 && px <= 451) {
    tour2 = loadImage("textures/tourTransparente.png");
  } else {
    //Le personnage n'est plus dessous donc la transparence s'enlève
    tour2 = loadImage("textures/tour.png");
  }
}
