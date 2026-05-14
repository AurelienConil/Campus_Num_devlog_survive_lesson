



# Collision : le front montant (rising edge)

##  Le problème
Si on incrémente le score à chaque frame où il y a collision, le score monte très vite.  
On veut que le score augmente **une seule fois** au moment où le contact commence.

##  La solution : déterminer le **changement d'état**


- Si `touche = false` puis `touche = true` : c'est un **front montant** ✨
- On detecte un passage de "false" à "true", pas juste la valeur "true".
Pour cela on va stocker la valeur précédente ( celle de la frame d'avant ) et la comparer avec la nouvelle valeur ( celle de la frame en cours )

```
avant collision         au contact (frame N)      longtemps après
   touche = false        touche = true            touche = true
   touche_prec = false   touche_prec = false      touche_prec = true
   → front = false       → front = true ⭐        → front = false
   → score = score       → score += 1  ⭐         → score = score
```

---

```java
// ============================================================
//  DEMO AMÉLIORÉE : front montant avec TIMELINE visuelle
//  On voit étape par étape le passage du score
// ============================================================

// --- variables du jeu ---
float joueur_x, joueur_y;   // position du joueur
float bonus_x,  bonus_y;    // position du bonus
float bonus_vx = 10;         // vitesse : 10 pixels par frame
int   score   = 0;

// --- variables du pattern "front montant" ---
boolean touche          = false;
boolean touche_precedente = false;
boolean front_montant    = false;   // true UNE seule frame

// ============================================================
void setup() {
  size(800, 500);
  frameRate(2);  // ★★★ RALENTI À 2 FPS POUR VOIR CHAQUE FRAME ★★★
  joueur_x = width / 2;
  joueur_y = height / 2;
  bonus_x  = 120;
  bonus_y  = height / 2;
}

// ============================================================
void draw() {

  // --- 1. deplacement du joueur (souris) ---
  joueur_x = mouseX;
  joueur_y = mouseY;

  // --- 2. deplacement du bonus (rebondit) ---
  bonus_x += bonus_vx;
  if (bonus_x > width - 40 || bonus_x < 40) bonus_vx *= -1;

  // --- 3. detection de collision ---
  float d = dist(joueur_x, joueur_y, bonus_x, bonus_y);
  touche = (d < 40);

  // --- 4. FRONT MONTANT : on reagit seulement au debut ---
  front_montant = touche && !touche_precedente;
  if (front_montant) {
    score += 1;
  }



  // ---- dessin ------------------------------------------------
  background(30);

  // bonus (vert si touche, sinon vert foncé)
  fill(touche ? color(80, 220, 120) : color(30, 160, 90));
  noStroke();
  ellipse(bonus_x, bonus_y, 50, 50);

  // joueur (violet)
  fill(140, 100, 220);
  ellipse(joueur_x, joueur_y, 40, 40);

  // zone de collision (cercle guide)
  noFill();
  stroke(255, 255, 255, 40);
  strokeWeight(1);
  ellipse(joueur_x, joueur_y, 80, 80);   // rayon = 40

  // ---- panneau de debug (comme dans ton cours) ---------------
  draw_debug_panel();


    // --- 5. on memorise pour la prochaine frame ---
  touche_precedente = touche;
}

// ============================================================
void draw_debug_panel() {
  // fond du panneau
  fill(0, 0, 0, 160);
  noStroke();
  rect(10, 10, 270, 185, 8);

  textSize(13);
  textAlign(LEFT, TOP);
  int x = 22;
  int y = 22;
  int ligne = 26;

  // titre
  fill(200);
  text("// variables chaque frame", x, y); y += ligne + 4;

  // touche
  draw_ligne(x, y, "touche",           str(touche),
            touche ? color(80,220,120) : color(180));
  y += ligne;

  // touche_precedente
  draw_ligne(x, y, "touche_precedente", str(touche_precedente),
            touche_precedente ? color(80,220,120) : color(180));
  y += ligne;

  // front_montant  — clignote en jaune quand vrai
  color cFM = front_montant ? color(255, 220, 50) : color(180);
  draw_ligne(x, y, "front_montant",     str(front_montant), cFM);
  y += ligne;

  // score
  draw_ligne(x, y, "score",            str(score), color(140, 180, 255));
  y += ligne + 4;

  // legende
  fill(120);
  textSize(11);
  text("deplace la souris pour toucher le bonus", x, y);
}

// ---- affiche  nomVariable = valeur  en deux couleurs ---------
void draw_ligne(int x, int y, String nom, String val, color cVal) {
  fill(160, 200, 255);          // couleur du nom
  text(nom, x, y);
  fill(120);
  text(" = ", x + textWidth(nom), y);
  fill(cVal);
  text(val, x + textWidth(nom) + textWidth(" = "), y);
}

```