# Survive Processing Lesson

## Étape 5 : Collisions et score

Cette étape est complexe car elle introduit plusieurs nouveaux concepts. **Travaillez en trois phases** :
1. Collision avec les obstacles ( même si il n'y en a qu'un pour le moment)
2. Affichage du score
3. Collision avec le bonus

---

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
    
    // OBSTACLES
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();
    
    // COLLISIONS ET SCORE
    tester_collision();
    afficher_score();
}
```

---

## Préparation : Créer la variable score

Avant de commencer les trois phases, créez une variable globale pour le score au début de votre fichier (avec les autres variables) :

```processing
int score = 50;  // Le joueur commence avec 50 points
```

**Remarques** :
- `int` au lieu de `float` car le score est un nombre entier
- Cette variable peut être modifiée partout dans le code (joueur global)
- Elle persiste pendant tout le jeu

---

## Phase 1 : Collision avec les obstacles

### Objectif

Détecter quand le joueur touche un obstacle et réduire le score de 1.

### Concepts clés

#### La distance entre deux points

Pour vérifier si deux cercles se touchent, on calcule la **distance** entre leurs centres avec la fonction `dist()`.

**La fonction `dist()` :**
```processing
dist(x1, y1, x2, y2)
```

Elle prend 4 paramètres :
- `x1, y1` : les coordonnées du premier point
- `x2, y2` : les coordonnées du second point

Elle retourne la **distance** en pixels entre ces deux points.

**Exemple concret :**
```processing
// Joueur à la position (200, 150)
// Obstacle à la position (300, 200)
float distance = dist(200, 150, 300, 200);
// distance contient maintenant la valeur 141.4 (approximativement)
```

#### Rayon de collision

Deux cercles se touchent quand la distance entre leurs centres est **inférieure à la somme de leurs rayons** :

```
si le diametre du joueur est 50 et que le diametre  de l'obstacle est obstacle 20

= 50/2 + 20/2 = 35
Si distance < 35 : alors les cercles se touchent !
Adaptez en fonction de vos diamètres
```

### Ce que vous devez faire

Vous devez créer une fonction `tester_collision()` qui :
1. Pour chaque obstacle, calcule la distance avec le joueur
2. Vérifie si `distance < XXX` (somme des rayons)
3. Si oui, réduit le score de 1

### Indications

**Structure générale** :
```processing
void tester_collision() {
    // Vérifier la collision avec l'obstacle
    float distance;
    distance = ... à compléter ...
    
    if (distance < XXX) {  // XXX = rayon_joueur + rayon_obstacle
        // Faire quelque chose (on verra après)
    }
}
```

**Indices pour calculer la distance** :
- Utilisez la fonction `dist()` 
- Le premier point est la position du joueur
- Le second point est la position de l'obstacle

**Points importants** :
- La variable `distance` est une **variable locale** (créée dans la fonction, utilisée une fois)
- Cette variable va disparaitre à la fin de la fonction
- Vous pouvez créer des variables locales pour organiser votre code

---

## Phase 2 : Affichage du score

### Objectif

Afficher le score à l'écran avec la fonction `text()`.

### La fonction `text()`

```processing
textSize(40);          // Taille du texte
fill(255);             // Couleur du texte (blanc)
text("Score : " + score, 180, 380);  // Afficher le texte à la position (180, 380)
```

**Paramètres de `text()` :**
- Premier argument : le texte à afficher (utilisez `+` pour concaténer du texte et des variables)
- Deuxième argument : position X
- Troisième argument : position Y


---

## Phase 3 : Collision avec le bonus

### Objectif

Détecter quand le joueur touche le bonus et augmenter le score de 1.

### Ce que vous devez faire

Dans la fonction `tester_collision()`, après avoir vérifié la collision avec l'obstacle :
1. Calculez la distance entre le joueur et le bonus
2. Vérifiez si `distance < XXX` (somme des rayons)
3. Si oui, augmentez le score de 1

### Indications

```processing
void tester_collision() {
    //  Collision1 avec obstacle
    float distance_obstacle = dist(...);
    if (...) {
        // Réduire le score
    }
    
    //  Collision2 avec bonus
    float distance_bonus = dist(...);
    if (...) {
        // Augmenter le score
    }
}
```