// Obstacles (de l'étape 1 - complètement fonctionnel)
float pos_obstacle_x = 80;
float pos_obstacle_y = 380;
float diametre_obstacle = 30;

// Joueur (À COMPLÉTER)
// Créez ici les trois variables du joueur


void setup() {
  size(640, 480);
}


void draw() {

    background(250);

    // JOUEUR : Mise à jour, affichage
    mise_a_jour_joueur();
    afficher_joueur();

    // OBSTACLES (de l'étape 1)
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();

}


void mise_a_jour_joueur() {
    // À COMPLÉTER
}


void afficher_joueur() {
    // À COMPLÉTER
}


void mise_a_jour_obstacle() {

    pos_obstacle_x = pos_obstacle_x + 5;

}


void bloquer_obstacle_hors_ecran() {

    if (pos_obstacle_x > 640 ) {
      pos_obstacle_x = 0;
    }
}


void afficher_obstacle() {
  fill(255, 0, 0);
    circle(pos_obstacle_x, pos_obstacle_y, diametre_obstacle);

}
