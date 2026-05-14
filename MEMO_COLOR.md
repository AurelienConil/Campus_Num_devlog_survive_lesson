# La couleur avec fill()

`fill()` c'est comme **choisir la couleur du pinceau** avant de dessiner.

Une fois que tu as appelé `fill()`, toutes les formes que tu dessines après (circle, rect, etc.) auront cette couleur, jusqu'à ce que tu appelles `fill()` à nouveau avec une autre couleur.

---

## Les nuances de gris

Avec **un seul paramètre**, tu obtiens une teinte de gris.


```java
fill(0);      // Noir
fill(128);    // Gris moyen
fill(255);    // Blanc
```

<div style="display: flex; gap: 10px; margin: 15px 0;">
  <div style="width: 50px; height: 50px; background-color: #000000; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #808080; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #FFFFFF; border: 1px solid #333;"></div>
</div>

---

## Les couleurs RGB

Avec **trois paramètres**, tu définis la couleur en RGB (Rouge, Vert, Bleu).

Chaque composante va de **0 à 255** :

```java
fill(255, 0, 0);    // Rouge pur
fill(0, 255, 0);    // Vert pur
fill(0, 0, 255);    // Bleu pur
fill(255, 255, 0);  // Jaune (Rouge + Vert)
fill(0, 20, 20);    // Bleu très foncé
```

<div style="display: flex; gap: 10px; margin: 15px 0;">
  <div style="width: 50px; height: 50px; background-color: #FF0000; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #00FF00; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #0000FF; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #FFFF00; border: 1px solid #333;"></div>
  <div style="width: 50px; height: 50px; background-color: #001414; border: 1px solid #333;"></div>
</div>

---

## Exemple générique

Voici comment structurer une fonction pour afficher des éléments avec des couleurs différentes :

```java
void afficher_ennemis() {
  fill(255, 100, 100);  // Rose/rouge pâle
  circle(100, 100, 20);
  circle(300, 150, 20);
}

void afficher_obstacles() {
  fill(255, 255, 0);  // Jaune
  rect(50, 50, 30, 30);
  rect(400, 200, 30, 30);
}

void afficher_joueur_danger() {
  fill(200, 0, 0);  // Rouge foncé
  circle(320, 240, 40);
}
```

---

## L'ordre importe !

Le code s'execute toujours ligne par ligne.
 **fill() change la couleur pour toutes les formes qui viennent APRÈS**

```java
fill(255, 0, 0);     // Rouge
circle(100, 100, 30);  // Cette boule est ROUGE

fill(0, 0, 255);     // Bleu
circle(200, 100, 30);  // Cette boule est BLEUE
circle(300, 100, 30);  // Cette boule est aussi BLEUE
```

