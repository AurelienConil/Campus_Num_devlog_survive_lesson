// Boule du joueur
float pos_joueur_x = 450;  // Position sûre au démarrage
float pos_joueur_y = 200;
float diametre_joueur = 30;

// Obstacles (de l'étape 1 - complètement fonctionnel)
float pos_obstacle_x = 80;
float pos_obstacle_y = 380;
float diametre_obstacle = 30;

// Bonus
float pos_bonus_x = 450;
float pos_bonus_y = 300;
float diametre_bonus = 10;

//Score
int score = 50;


void setup() {
  size(640, 480);
}


void draw() {

    background(250);

    // JOUEUR : Mise à jour, affichage
    mise_a_jour_joueur();
    bloquer_joueur_hors_ecran();
    afficher_joueur();

    // BONUS : Mise à jour, limitation, affichage
    mise_a_jour_bonus();
    bloquer_bonus_hors_ecran();
    afficher_bonus();


    // OBSTACLES (de l'étape 1)
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();

    // TESTS COLLISION ET AFFICHAGE
    tester_collision();
    afficher_score();






}


void mise_a_jour_joueur() {
  // Gestion des touches flèches avec keyCode
  if (keyPressed) {
    if (keyCode == LEFT) {
      println("Flèche gauche appuyée");
      pos_joueur_x = pos_joueur_x - 5;
    }
    if (keyCode == RIGHT) {
      println("Flèche droite appuyée");
      pos_joueur_x = pos_joueur_x + 5;
    }
    if (keyCode == UP) {
      println("Flèche haut appuyée");
      pos_joueur_y = pos_joueur_y - 5;
    }
    if (keyCode == DOWN) {
      println("Flèche bas appuyée");
      pos_joueur_y = pos_joueur_y + 5;
    }
  }
}

void bloquer_joueur_hors_ecran() {
  // Vérifier les limites horizontales (gauche et droite)
  if (pos_joueur_x < 0) {
    pos_joueur_x = 0 ;
  }
  if (pos_joueur_x > width) {
    pos_joueur_x = width ;
  } 
  

  // Vérifier les limites verticales (haut et bas)
  if (pos_joueur_y  < 0) {
    pos_joueur_y = 0;
  }

  if (pos_joueur_y > height) {
    pos_joueur_y = height ;
  } 
}


void afficher_joueur() {
  fill(255);
  circle(pos_joueur_x, pos_joueur_y, diametre_joueur);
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


void mise_a_jour_bonus() {
  pos_bonus_x = pos_bonus_x + 10;
}

void bloquer_bonus_hors_ecran() {
  if(pos_bonus_x > 640){
   pos_bonus_x = 0;
   pos_bonus_y = random(height);
    
  }
  
}


void afficher_bonus() {
  fill(0,20,20);
  circle(pos_bonus_x, pos_bonus_y, diametre_bonus);
}

void tester_collision() {
  // Diminiue le score avec un obstacle
  float distance_obstacle = dist(pos_joueur_x, pos_joueur_y, pos_obstacle_x, pos_obstacle_y);
  if (distance_obstacle < 40) {
      // Affichage d'un cercle rouge pour montrer la collision
      //fill(255, 0, 0);
      //circle(pos_joueur_x, pos_joueur_y, diametre_joueur);
      
      score = score - 1;
  }
  
  // Augmente le score avec le bonus
  float distance_bonus = dist(pos_joueur_x, pos_joueur_y, pos_bonus_x, pos_bonus_y);
  if (distance_bonus < 20) {
    score = score + 1;
  }
  
  

  
}



void afficher_score() {

  fill(120);
  textSize(40);
  text("Score : " + score, 180, 380);
}
