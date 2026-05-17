

// Obstacles
float pos_obstacle_x = 80;
float pos_obstacle_y = 380;
float diametre_obstacle = 30;


void setup() {
  size(640, 480);
}


void draw() {

    background(250);
    mise_a_jour_obstacles();
    bloquer_obstacles_hors_ecran();
    afficher_obstacles();

}



void mise_a_jour_obstacles() {

    pos_obstacle_x = pos_obstacle_x + 5;
  
}


void bloquer_obstacles_hors_ecran() {

    if (pos_obstacle_x > 640 ) {
      pos_obstacle_x = 0;
    }
}


void afficher_obstacles() {
  fill(255, 0, 0);
    circle(pos_obstacle_x, pos_obstacle_y, diametre_obstacle);
  
}

