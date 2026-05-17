# Survive Processing Lesson

## Étape 3 : Limiter le joueur aux bords de l'écran

### Structure de la fonction `draw()`

Voici à quoi ressemblera votre fonction `draw()` une fois complétée :

```processing
void draw() {
    background(250);
    
    // JOUEUR : Mise à jour, limitation, affichage
    mise_a_jour_joueur();
    bloquer_joueur_hors_ecran();
    afficher_joueur();
    
    // OBSTACLES
    mise_a_jour_obstacle();
    bloquer_obstacle_hors_ecran();
    afficher_obstacle();
}
```

### Objectif de l'étape 3

Empêcher le joueur de sortir de l'écran. À l'étape 2, le joueur pouvait disparaître des bords. Maintenant, il faut vérifier que le joueur reste toujours à l'intérieur de la fenêtre.

### Ce que vous devez faire

Vous devez compléter la fonction `bloquer_joueur_hors_ecran()` qui vérifie les limites du joueur et l'empêche de sortir.

#### Comment fonctionne le blocage

Imaginez les 4 bords de l'écran :
- **Bord gauche** : position x = 0
- **Bord droit** : position x = largeur de l'écran 
- **Bord haut** : position y = 0
- **Bord bas** : position y = hauteur de l'écran

Vous devez vérifier que le joueur ne sort pas de ces limites.

#### Indications pour coder

**Pour chaque bord, vous devez** :
1. Vérifier si la position du joueur dépasse la limite avec une condition `if`
2. Si oui, replacer le joueur à la limite

**Exemple d'approche** :
- Si `pos_joueur_x < 0` (sort à gauche), remettez-le à 0
- Si `pos_joueur_x > 640` (sort à droite), remettez-le à 640
- Si `pos_joueur_y < 0` (sort en haut), remettez-le à 0
- Si `pos_joueur_y > 480` (sort en bas), remettez-le à 480

**Variables utiles** :
- `width` : largeur de l'écran (640)
- `height` : hauteur de l'écran (480)
- Vous pouvez utiliser `width` et `height` au lieu des chiffres, ça rend le code plus flexible !

**Aide théorique** : Voir [MEMO_IF.md](MEMO_IF.md) pour les conditions
