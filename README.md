
# Survive Processing Lesson

## Étape 1 : Un obstacle qui bouge

### Code de départ

```processing
// Obstacles
float pos_obstacle_x = 80;
float pos_obstacle_y = 380;
float diametre_obstacle = 30;


void setup() {
  size(640, 480);
}


void draw() {
    background(250);
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();
}



void mise_a_jour_obstacle() {
    // À COMPLÉTER
}


void bloquer_obstacle_hors_ecran() {
    // À COMPLÉTER
}


void afficher_obstacle() {
  // À COMPLÉTER
}
```

### Objectif de l'étape 1
Créer un seul obstacle  qui se déplace de gauche à droite, et revient à gauche quand il dépasse de l'écran. 

### Ce que vous devez faire

Le fichier `survive_processing_lesson.pde` contient déjà:
- Les variables nécessaires pour l'obstacle
- Les trois fonctions principales à compléter
- La structure de `setup()` et `draw()`

**À vous de compléter les trois fonctions :**

#### 1. `mise_a_jour_obstacle()` 
Cette fonction doit faire avancer l'obstacle vers la droite à chaque image.
- **Indice** : Modifiez la position `pos_obstacle_x` en lui ajoutant une valeur positive
- **Fonctions utiles** : Aucune fonction Processing n'est nécessaire ici, juste une opération sur les variables

#### 2. `bloquer_obstacle_hors_ecran()`
Cette fonction doit ramener l'obstacle à gauche de l'écran quand il sort à droite.
- **Indice** : Utilisez une condition `if` pour vérifier si la position dépasse la largeur de l'écran
- **Aide théorique** : Voir [MEMO_IF.md](MEMO_IF.md)
- **Variable utile** : `width` contient la largeur de l'écran

#### 3. `afficher_obstacle()`
Cette fonction doit dessiner l'obstacle à l'écran.
- **Indices** : Vous aurez besoin de:
  - Définir la couleur avec `fill()`
  - Dessiner un cercle avec `circle()`
  - Utiliser les variables `pos_obstacle_x`, `pos_obstacle_y`, `diametre_obstacle`
- **Aide théorique** : Voir [MEMO_SHAPE.md](MEMO_SHAPE.md) pour apprendre à dessiner les formes

### Fonctions Processing à utiliser
- `circle(x, y, diamètre)` - Dessine un cercle
- `fill(red, green, blue)` - Définit la couleur de remplissage
- `background(couleur)` - Efface l'écran (déjà fait dans `draw()`)

