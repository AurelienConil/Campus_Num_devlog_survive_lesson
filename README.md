# Survive Processing Lesson

## Étape 6 : Plusieurs obstacles avec des tableaux

### Structure de la fonction `draw()`

Voici à quoi ressemblera votre fonction `draw()` une fois complétée :

```processing
void draw() {
    background(250);
    
    // JOUEUR
    mise_a_jour_joueur();
    bloquer_joueur_hors_ecran();
    afficher_joueur();
    
    // BONUS
    mise_a_jour_bonus();
    bloquer_bonus_hors_ecran();
    afficher_bonus();
    
    // OBSTACLES (Attention: maintenant au pluriel!)
    mise_a_jour_obstacles(); // obstacles avec un s
    bloquer_obstacles_hors_ecran(); // obstacles avec un s
    afficher_obstacles(); // obstacles avec un s
    
    // COLLISIONS ET SCORE
    tester_collision();
    afficher_score();
}
```

---

## Objectif

Gérer **plusieurs obstacles** en utilisant des **tableaux** au lieu d'une seule variable. Les fonctions passent au pluriel.

### Important : Attention au changement ⚠️

Les noms des fonctions changent de `obstacle` (singulier) à `obstacles` (pluriel). Vous devez mettre à jour les appels dans `draw()` !

---

## Concept : Les tableaux

Au lieu d'avoir une seule position pour l'obstacle :
```processing
float pos_obstacle_x = 80;
float pos_obstacle_y = 380;
```

On crée des **tableaux** pour stocker plusieurs positions :
```processing
float[] pos_obstacles_x = { 80, 250, 400, 150 };
float[] pos_obstacles_y = { 380, 200, 100, 350 };
float diametre_obstacle = 30;
```

Chaque obstacle a un **indice** (position dans le tableau) :
- Obstacle 0 : position (80, 380)
- Obstacle 1 : position (250, 200)
- Obstacle 2 : position (400, 100)
- Obstacle 3 : position (150, 350)

**Aide théorique** : Voir [MEMO_ARRAY.md](MEMO_ARRAY.md)

---

## Ce que vous devez faire

### 1. Créer les tableaux des obstacles

Remplacez vos variables d'obstacle unique par des tableaux :

```processing
float[] pos_obstacles_x = { ... à compléter ... };
float[] pos_obstacles_y = { ... à compléter ... };
float diametre_obstacle = 30;
```

**Indices** :
- Créez au moins 3-4 obstacles
- Distribuez-les sur l'écran avec des positions différentes
- Les deux tableaux doivent avoir la même longueur

---

## POINT CRUCIAL : Les indices sont obligatoires

**Ceci ne fonctionne PAS** :
```processing
pos_obstacles_x = pos_obstacles_x + 5;         // ❌ N'existe pas
afficher_obstacles_x;                           // ❌ N'existe pas
circle(pos_obstacles_x, pos_obstacles_y, ...); // ❌ N'existe pas
```

**Vous DEVEZ utiliser les indices** `[0]`, `[1]`, `[2]`, etc :

pos_obstacles_x[0] est la position en x du premier obstacle
pos_obstacles_x[1] est la position en x du deuxieme obstacle

Un tableau est une **collection de variables séparées**. Vous devez toujours spécifier **lequel** avec l'indice.

---

### 2. Compléter les trois fonctions

**Important** : Vous allez écrire chaque ligne à la main pour chaque obstacle. C'est du **copier-coller intensif**, et c'est volontaire !

Cela vous montrera pourquoi les boucles existent (étape 7).

#### `mise_a_jour_obstacles()`

```processing
void mise_a_jour_obstacles() {
    // À COMPLÉTER
    // Augmentez pos_obstacles_x pour CHAQUE obstacle
    // Vous avez 4 obstacles, donc vous avez besoin de 4 lignes
    // Chaque ligne doit modifier pos_obstacles_x[indice]
}
```

**Indice** : Chaque ligne ressemble à `pos_obstacles_x[?] = pos_obstacles_x[?] + ...`

#### `bloquer_obstacles_hors_ecran()`

```processing
void bloquer_obstacles_hors_ecran() {
    // À COMPLÉTER
    // Vérifiez CHAQUE obstacle
    // Si pos_obstacles_x[indice] > width, remettez-le à 0
    // Vous avez 4 obstacles, donc 4 conditions if
}
```

#### `afficher_obstacles()`

De même vous allez maintenant dessiner 4 cercles, au lieu d'un seul.


---

### 3. Adapter la collision

Modifiez `tester_collision()` pour vérifier la collision avec **chaque obstacle**.

```processing
void tester_collision() {
    // Collision avec chaque obstacle
    // Vous avez 4 obstacles, donc 4 variables distance à créer
    // float distance_obstacle? = dist(...);
    // if (distance_obstacle? < 40) { score = score - 1; }
    
    // Bonus (pas de changement, mais vous pouvez l'ajouter)
    float distance_bonus = dist(pos_joueur_x, pos_joueur_y, pos_bonus_x, pos_bonus_y);
    if (distance_bonus < 20) {
        score = score + 1;
    }
}
```

**Indices** :
- Créez 4 variables `distance_obstacle0`, `distance_obstacle1`, etc.
- Chaque variable utilise `dist()` avec les positions du joueur et de l'obstacle
- Pour chaque distance, vérifiez avec `if (distance_obstacle? < 40)`

---

## le monde du copier coller 

Vous réaliser que le code contient énormement de copier coller avec 4 obstacles, imaginez donc avec 8. 

**C'est exactement le problème que les boucles vont résoudre à l'étape 7** !

Pour l'instant, écrivez chaque ligne à la main pour bien voir cette répétition.
