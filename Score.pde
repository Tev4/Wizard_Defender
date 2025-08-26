/*
 Fonction pour retourner le score du joueur
 */
float score() {
  float score = 0;
  if (difficulte == 0) { //Le joueur gagne 50% du score normal en mode facile
    score = (50*speed-50*3);
  }
  if (difficulte == 1) { //Le joueur gagne le score normal en mode normal
    score = (100*speed-100*3);
  }
  if (difficulte == 2) { //Le joueur gagne 150% du score normal en mode difficile
    score = (150*speed-150*3);
  }
  return score;
}

/**
 * Fonction pour afficher le score en jeu
 */
void affichageScore() {
  fill(255);
  textSize(25);
  textFont(pixel);
  textAlign(RIGHT);
  if (mort == false) { //Le score ne doit pas s'afficher a cet endroit quand le joueur est mort (voir onglet Mort)
    text("SCORE :", 420, 20);
    score = score(); //Le score prends la valeur retournée par la fonction score
    scoreSave = ceil(score); //Arrondis le score pour le transformer en int
    text(scoreSave, width, 20); //Affichage du score
  }
}
