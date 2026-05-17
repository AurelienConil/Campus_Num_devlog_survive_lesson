// Boule du joueur
float pos_joueur_x = 450;  // Position sûre au démarrage
float pos_joueur_y = 200;
float diametre_joueur = 30;

// Création de 8 obstacles
float[] pos_obstacles_x = {80, 300, 200, 120, 400, 50, 350, 150};
float[] pos_obstacles_y = {100, 200, 300, 400, 150, 350, 50, 250};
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

    if (score > 0) {
      background(250);

      // JOUEUR : Mise à jour, affichage
      mise_a_jour_joueur();
      bloquer_joueur_hors_ecran();
      afficher_joueur();

      // BONUS : Mise à jour, limitation, affichage
      mise_a_jour_bonus();
      bloquer_bonus_hors_ecran();
      afficher_bonus();

      // OBSTACLES
      mise_a_jour_obstacles();
      bloquer_obstacles_hors_ecran();
      afficher_obstacles();

      // TESTS COLLISION ET AFFICHAGE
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


void mise_a_jour_obstacles() {
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    pos_obstacles_x[index] = pos_obstacles_x[index] + 5;
  }
}


void bloquer_obstacles_hors_ecran() {
  for (int index = 0; index < pos_obstacles_x.length; index++) {
    if (pos_obstacles_x[index] > width) {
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
    // Diminue le score avec chaque obstacle
    for (int index = 0; index < pos_obstacles_x.length; index++) {
      float distance = dist(pos_joueur_x, pos_joueur_y, pos_obstacles_x[index], pos_obstacles_y[index]);
      if (distance < 40) {
        score = score - 1;
      }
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
