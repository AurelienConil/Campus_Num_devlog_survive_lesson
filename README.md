# Survive Processing Lesson

## Étape 8 : Écran de fin de jeu (Game Over)

### Objectif

Ajouter une logique de fin de jeu : quand le score atteint 0 (ou moins), afficher un écran "FIN DU JEU" au lieu de continuer le jeu.

---

## Ce que vous devez faire

Modifiez la fonction `draw()` pour **arrêter le jeu quand le score est épuisé**.

### Structure de draw()

La structure doit ressembler à :

```processing
void draw() {
    background(...);
    
    if (score > 0) {
        // Tout le code du jeu (joueur, bonus, obstacles, collision, score)
        ...
    } else {
        // Affichage de l'écran de fin
        // Fond noir
        // "FIN DU JEU" en blanc
        // Le score final
    }
}
```

### Indications

**Partie 1 : Vérifier si le jeu est encore actif**
- Mettez tout votre code de jeu dans un bloc `if (score > 0)`

**Partie 2 : Écran de fin**
- Quand `score <= 0`, affichez un écran noir avec :
  - Le texte "FIN DU JEU" au centre
  - Le score final (nombre de points perdus, nombre de bonus gagnés, etc.)

**Fonctions utiles** :
- `background(0)` pour un fond noir
- `fill(255)` pour du texte blanc
- `textSize(40)` pour la taille
- `text("texte", x, y)` pour afficher

---
