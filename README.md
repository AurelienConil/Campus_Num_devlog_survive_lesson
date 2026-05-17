# Survive Processing Lesson

## Étape 2 : Afficher et contrôler le joueur

### Structure de la fonction `draw()`

Voici à quoi ressemblera votre fonction `draw()` une fois complétée :

```processing
void draw() {
    background(250);
    
    // JOUEUR : Mise à jour, affichage
    mise_a_jour_joueur();
    afficher_joueur();
    
    // OBSTACLES
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();
}
```

### Objectif de l'étape 2

Créer un joueur (cercle blanc) qui se déplace avec les touches flèches du clavier. Le joueur ne sera pas limité par les bords de l'écran (ce sera l'étape 3).

### Ce que vous devez faire

#### 1. Créer les variables du joueur

Vous devez créer trois nouvelles variables pour le joueur (comme vous l'avez fait pour l'obstacle) :
- Position horizontale du joueur
- Position verticale du joueur
- Diamètre du joueur

**Indices** :
- Placez ces variables au début du fichier, avant `setup()`
- Inspirez-vous des variables de l'obstacle
- Choisissez une position de départ au centre ou à droite de l'écran
- Vous pouvez donner des noms plus clairs : par exemple `pos_joueur_x`, `pos_joueur_y`, `diametre_joueur`

#### 2. Compléter `mise_a_jour_joueur()`

Cette fonction doit déplacer le joueur en fonction des touches flèches appuyées.

**Ce qu'il faut faire** :
- Vérifier si une touche est appuyée : `if (keyPressed)`
- Vérifier quelle touche : utiliser `keyCode` et les constantes `LEFT`, `RIGHT`, `UP`, `DOWN`
- Modifier la position du joueur en conséquence

**Exemple d'approche** :
- Si flèche gauche appuyée → réduire `pos_joueur_x`
- Si flèche droite appuyée → augmenter `pos_joueur_x`
- Si flèche haut appuyée → réduire `pos_joueur_y`
- Si flèche bas appuyée → augmenter `pos_joueur_y`

#### Mini exemple : Tester les touches du clavier

Pour comprendre comment fonctionnent `keyPressed` et `keyCode`, voici un mini exemple que vous pouvez tester :

```processing
void mise_a_jour_joueur() {
    // Affiche dans la console quand une touche est appuyée
    if (keyPressed) {
        println("Une touche est appuyée !");
        println("Code de la touche : " + keyCode);
        
        if (keyCode == LEFT) {
            println("Flèche GAUCHE appuyée");
        }
        if (keyCode == RIGHT) {
            println("Flèche DROITE appuyée");
        }
    }
}
```

**Comment ça fonctionne :**
1. `if (keyPressed)` vérifie si une touche est appuyée
2. `println()` affiche des messages dans la console pour déboguer
3. `keyCode == LEFT` vérifie si c'est la flèche gauche

Vous pouvez ajouter les flèches `UP` et `DOWN` de la même façon !

#### 3. Compléter `afficher_joueur()`

Cette fonction doit dessiner le joueur à l'écran.

**Ce qu'il faut faire** :
- Définir la couleur du joueur avec `fill()` (blanc: 255, 255, 255)
- Dessiner un cercle avec `circle()` en utilisant vos variables

**Aide théorique** : Voir [MEMO_SHAPE.md](MEMO_SHAPE.md) pour apprendre à dessiner les formes

### Fonctions et variables Processing à utiliser

- `keyPressed` : booléen qui indique si une touche est appuyée
- `keyCode` : code de la touche appuyée
- Constantes de touches : `LEFT`, `RIGHT`, `UP`, `DOWN`
- `circle(x, y, diamètre)` - Dessine un cercle
- `fill(red, green, blue)` - Définit la couleur de remplissage
