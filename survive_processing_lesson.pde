// Boule du joueur
float pos_joueur_x = 450;  // Position sûre au démarrage
float pos_joueur_y = 200;
float diametre_joueur = 30;

// Création de 4 obstacles
float[] pos_obstacles_x = {80, 300, 200, 120};
float[] pos_obstacles_y = {100, 200, 300, 400};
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
    mise_a_jour_obstacles();
    bloquer_obstacles_hors_ecran();
    afficher_obstacles();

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


void mise_a_jour_obstacles() {
  pos_obstacles_x[0] = pos_obstacles_x[0] + 5;
  pos_obstacles_x[1] = pos_obstacles_x[1] + 5;
  pos_obstacles_x[2] = pos_obstacles_x[2] + 5;
  pos_obstacles_x[3] = pos_obstacles_x[3] + 5;
}


void bloquer_obstacles_hors_ecran() {
  if (pos_obstacles_x[0] > width) {
    pos_obstacles_x[0] = 0;
  }
  if (pos_obstacles_x[1] > width) {
    pos_obstacles_x[1] = 0;
  }
  if (pos_obstacles_x[2] > width) {
    pos_obstacles_x[2] = 0;
  }
  if (pos_obstacles_x[3] > width) {
    pos_obstacles_x[3] = 0;
  }
}


void afficher_obstacles() {
    fill(255, 0, 0);
    circle(pos_obstacles_x[0], pos_obstacles_y[0], diametre_obstacle);
    circle(pos_obstacles_x[1], pos_obstacles_y[1], diametre_obstacle);
    circle(pos_obstacles_x[2], pos_obstacles_y[2], diametre_obstacle);
    circle(pos_obstacles_x[3], pos_obstacles_y[3], diametre_obstacle);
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
    // Diminue le score avec un obstacle (pour chaque obstacle)
    float distance_obstacle0 = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[0], pos_obstacles_y[0]);
    float distance_obstacle1 = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[1], pos_obstacles_y[1]);
    float distance_obstacle2 = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[2], pos_obstacles_y[2]);
    float distance_obstacle3 = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[3], pos_obstacles_y[3]);
    
    if (distance_obstacle0 < 40 ) {
        score = score - 1;
    }

    if ( distance_obstacle1 < 40 ) {
        score = score - 1;
    }

    if (distance_obstacle2 < 40 ) {
        score = score - 1;
    }

    if ( distance_obstacle2 < 40 ) {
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
