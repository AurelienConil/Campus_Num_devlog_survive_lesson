# Survive Processing Lesson

## Étape 4 : Afficher et animer un bonus

### Structure de la fonction `draw()`

Voici à quoi ressemblera votre fonction `draw()` une fois complétée :

```processing
void draw() {
    background(250);
    
    // JOUEUR : Mise à jour, limitation, affichage
    mise_a_jour_joueur();
    bloquer_joueur_hors_ecran();
    afficher_joueur();
    
    // BONUS : Mise à jour, limitation, affichage
    mise_a_jour_bonus();
    bloquer_bonus_hors_ecran();
    afficher_bonus();
    
    // OBSTACLES
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();
}
```

### Objectif de l'étape 4

Créer un bonus (petit cercle foncé) qui se déplace horizontalement de gauche à droite, plus vite que l'obstacle. Quand il sort de l'écran à droite, il réapparaît à gauche **mais à une position Y différente et aléatoire**.

### Ce que vous devez faire

#### 1. Créer les variables du bonus

Vous devez créer trois variables pour le bonus (comme pour le joueur et l'obstacle) :
- Position horizontale du bonus
- Position verticale du bonus
- Diamètre du bonus

**Indices** :
- Le bonus est plus petit que le joueur (diamètre de 10 environ)
- La position X de départ peut être au centre ou à droite
- La position Y de départ peut être quelque part au milieu

#### 2. Compléter `mise_a_jour_bonus()`

Cette fonction doit faire avancer le bonus horizontalement vers la droite.

**Indice** : Le bonus se déplace plus vite que l'obstacle. Essayez une valeur un peu plus grande que 5.

#### 3. Compléter `bloquer_bonus_hors_ecran()`

Cette fonction doit ramener le bonus à gauche quand il sort à droite.

**Particularité** : Quand le bonus réapparaît, sa position Y doit être **aléatoire** !

**Indice** : 
- Vérifiez si `pos_bonus_x > 640`
- Si oui, remettez `pos_bonus_x = 0`
- Et modifiez `pos_bonus_y` avec la fonction `random()`

##### Comprendre la fonction `random()`

La fonction `random()` génère un nombre aléatoire. C'est parfait pour créer de la variabilité !

**Syntaxe :**
```processing
random(max)           // Génère un nombre entre 0 et max
random(min, max)      // Génère un nombre entre min et max
```

**Exemples :**
```processing
float nombre1 = random(100);      // Nombre entre 0 et 100
float nombre2 = random(50, 150);  // Nombre entre 50 et 150
float position_y = random(height); // Nombre entre 0 et la hauteur de l'écran
```

**Pour le bonus** :
- `random(height)` génère une position Y aléatoire à chaque retour
- Ça rend le jeu plus intéressant car on ne sait pas où va réapparaître le bonus !

#### 4. Compléter `afficher_bonus()`

Cette fonction doit dessiner le bonus à l'écran.

**Indice** : 
- Utilisez une couleur verde foncé : `fill(0, 100, 0)` ou une autre nuance de vert
- Dessinez un petit cercle avec les variables du bonus

**Aide théorique** : Voir [MEMO_SHAPE.md](MEMO_SHAPE.md)



### Fonctions et variables Processing à utiliser

- `random(max)` - Génère un nombre aléatoire
- `circle(x, y, diamètre)` - Dessine un cercle
- `fill(red, green, blue)` - Définit la couleur de remplissage
- `width` et `height` - Dimensions de l'écran

