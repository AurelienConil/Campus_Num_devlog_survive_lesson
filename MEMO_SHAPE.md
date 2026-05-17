# Memo : Dessiner des formes dans Processing

## Formes de base

Processing permet de dessiner facilement des formes géométriques. Voici les principales :

### 1. Cercle : `circle(x, y, diamètre)`

```processing
circle(200, 150, 50);  // Cercle à la position (200, 150) avec un diamètre de 50
```

**Paramètres :**
- `x` : position horizontale du centre
- `y` : position verticale du centre
- `diamètre` : taille du cercle

### 2. Rectangle : `rect(x, y, largeur, hauteur)`

```processing
rect(100, 100, 150, 75);  // Rectangle en haut à gauche à (100, 100), largeur 150, hauteur 75
```

**Paramètres :**
- `x` : position horizontale du coin haut-gauche
- `y` : position verticale du coin haut-gauche
- `largeur` : largeur du rectangle
- `hauteur` : hauteur du rectangle

### 3. Ligne : `line(x1, y1, x2, y2)`

```processing
line(50, 50, 300, 200);  // Ligne du point (50, 50) au point (300, 200)
```

**Paramètres :**
- `x1, y1` : point de départ
- `x2, y2` : point d'arrivée

### 4. Triangle : `triangle(x1, y1, x2, y2, x3, y3)`

```processing
triangle(200, 50, 350, 250, 50, 250);  // Triangle avec 3 sommets
```

**Paramètres :**
- `x1, y1`, `x2, y2`, `x3, y3` : les trois sommets du triangle

### 5. Point : `point(x, y)`

```processing
point(150, 100);  // Un petit point à la position (150, 100)
```

## Couleurs et styles

### Couleur de remplissage : `fill(r, g, b)`

```processing
fill(255, 0, 0);   // Rouge
circle(200, 150, 50);

fill(0, 255, 0);   // Vert
rect(100, 100, 100, 100);

fill(0, 0, 255);   // Bleu
triangle(200, 50, 350, 250, 50, 250);
```

**Paramètres :**
- `r` : quantité de rouge (0-255)
- `g` : quantité de vert (0-255)
- `b` : quantité de bleu (0-255)

### Couleur du contour : `stroke(r, g, b)`

```processing
stroke(255, 0, 0);  // Contour rouge
strokeWeight(3);    // Épaisseur du contour
circle(200, 150, 50);
```

### Pas de remplissage : `noFill()`

```processing
noFill();
stroke(0);
circle(200, 150, 50);  // Cercle vide avec un contour noir
```

### Pas de contour : `noStroke()`

```processing
fill(255, 0, 0);
noStroke();
circle(200, 150, 50);  // Cercle rouge sans contour
```

## Exemple complet

```processing
void setup() {
  size(400, 400);
}

void draw() {
  background(200);  // Fond gris
  
  // Cercle rouge
  fill(255, 0, 0);
  circle(100, 100, 50);
  
  // Rectangle bleu
  fill(0, 0, 255);
  rect(200, 100, 100, 50);
  
  // Triangle vert
  fill(0, 255, 0);
  triangle(150, 250, 250, 250, 200, 300);
  
  // Ligne noire
  stroke(0);
  strokeWeight(2);
  line(0, 200, 400, 200);
}
```
