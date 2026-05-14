// Boule du joueur
float pos_joueur_x = 450;  // Position sûre au démarrage
float pos_joueur_y = 200;
float diametre_joueur = 30;

// Tracking des touches enfoncées
boolean[] keys = new boolean[256];

int score = 50;

// Obstacles
float[] pos_obstacles_x = {80, 80, 400, 400, 250, 80, 30, 130};
float[] pos_obstacles_y = {385, 80, 80, 385, 250, 250, 80, 120};
float diametre_obstacle = 30;

// Bonus
float pos_bonus_x = 450;
float pos_bonus_y = 300;
float diametre_bonus = 10;



void setup() {
  size(640, 480);
}


void draw() {
  if (score > 0) {
    background(150);

    // JOUEUR : Mise à jour, limitation, affichage
    mise_a_jour_joueur();
    bloquer_joueur_hors_ecran();
    afficher_joueur();

    // BONUS : Mise à jour, limitation, affichage
    mise_a_jour_bonus();
    bloquer_bonus_hors_ecran();
    afficher_bonus();

    // OBSTACLES : Mise à jour, limitation, affichage
    mise_a_jour_obstacles();
    bloquer_obstacles_hors_ecran();
    afficher_obstacles();

    // TESTS ET AFFICHAGE
    tester_collision();
    afficher_score();
  } else {
    background(0);
    fill(255);
    textSize(40);
    text("FIN DU JEU", 170, 200);
    text(score, 250, 350);
  }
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
  // Dminiue le score avec un obstacle
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    float distance = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[index], pos_obstacles_y[index]);
    if (distance < 40) {
      fill(255, 0, 0);
      circle(pos_joueur_x, pos_joueur_y, diametre_joueur);
      score = score - 1;
    }
  }
  
  // Augmente le score avec le bonus
  float distance = dist(pos_joueur_x, pos_joueur_y, pos_bonus_x, pos_bonus_y);
  if (distance < 20) {
    score = score + 1;
  }
  
  
  
  
}





void mise_a_jour_obstacles() {
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    // Mouvement horizontal
    pos_obstacles_x[index] = pos_obstacles_x[index] + 5;
  }
}


void bloquer_obstacles_hors_ecran() {
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    // Rebond horizontal

    if (pos_obstacles_x[index] > 640 ) {
      pos_obstacles_x[index] = 0;
    }
  }
}


void afficher_obstacles() {
  fill(255, 0, 0);
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    circle(pos_obstacles_x[index], pos_obstacles_y[index], diametre_obstacle);
  }
}


void afficher_score() {

  fill(255);
  textSize(40);
  text("Score : " + score, 180, 380);
}
