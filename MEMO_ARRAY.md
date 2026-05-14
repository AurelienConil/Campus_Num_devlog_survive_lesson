# Les tableaux (Arrays)

Un tableau est un moyen de stocker plusieurs dans un seul objet. On peut imaginer une grande armoire, contenant dans des cases numérotées.

C'est utile quand tu dois stocker plusieurs informations similaires (plusieurs positions, plusieurs scores, etc.) au lieu de créer des dizaines de variables séparées.

---

## Visualiser un tableau

Voici tableau contenant 5 scores, par exemple pour indiquer quel score permet de passer au prochain niveau.

```
Index    0    1    2    3    4
        +----+----+----+----+----+
Valeur  | 50 | 120| 85 | 200| 45 |
        +----+----+----+----+----+
```

- **Index** : la position dans le tableau (commence toujours à 0)
- **Valeur** : ce qui est stocké à cette position

---

## Déclaration avec initialisation "inline"

Tu peux créer et remplir un tableau en une seule ligne :

```java
// Type[] nom_du_tableau = { valeur0, valeur1, valeur2, ... };

float[] temperatures = { 15.5, 18.2, 20.1, 19.8 };
int[] scores = { 100, 250, 150, 320 };
String[] noms_joueurs = { "Alice", "Bob", "Charlie" };
boolean[] portes_ouvertes = { true, false, true, true };
```

Le tableau a automatiquement une **longueur** : le nombre d'éléments entre les accolades.
- `temperatures` a une longueur de 4
- `scores` a une longueur de 4
- `noms_joueurs` a une longueur de 3

---

## Accéder à un élément

Avec l'**index** (la position), tu peux accéder ou modifier une valeur :

```java
float[] temperatures = { 15.5, 18.2, 20.1, 19.8 };

// Accéder (lire)
float temp_debut = temperatures[0];        // 15.5
float temp_milieu = temperatures[2];       // 20.1

// Modifier
temperatures[1] = 25.0;  // Change la 2ème valeur
temperatures[3] = temperatures[3] + 2;    // Augmente la 4ème valeur
```

⚠️ **Attention** : l'index commence à **0**, pas à 1 !
- `temperatures[0]` = première valeur
- `temperatures[1]` = deuxième valeur
- `temperatures[temperatures.length - 1]` = dernière valeur

---

## Parcourir un tableau avec une boucle for

Pour faire quelque chose avec **tous les éléments**, tu utilises une boucle `for` :

```java
int[] points = { 50, 120, 85, 200 };

// Afficher tous les points
for (int index = 0; index < points.length; index++) {
  println("Point " + index + " : " + points[index]);
}

// Résultat :
// Point 0 : 50
// Point 1 : 120
// Point 2 : 85
// Point 3 : 200
```

**Comment ça fonctionne** :
1. `int index = 0` : on commence à l'index 0
2. `index < points.length` : on continue tant que index est inférieur à la longueur
3. `index++` : on augmente index de 1 à chaque itération
4. À chaque itération, on peut utiliser `points[index]` pour accéder à l'élément

---

## Exemple

Voici un exemple d'une structure courante :

```java
// Déclarer et initialiser
float[] positions_x = { 100, 200, 150, 300 };
float[] positions_y = { 50, 75, 60, 80 };

// Parcourir et afficher
for (int i = 0; i < positions_x.length; i++) {
  fill(150);
  circle(positions_x[i], positions_y[i], 20);
  println("Cercle " + i + " à (" + positions_x[i] + ", " + positions_y[i] + ")");
}
```


---

## Résumé

| Concept | Syntaxe |
|---------|---------|
| Déclarer et initialiser | `type[] nom = { val0, val1, val2 };` |
| Accéder à un élément | `nom[index]` |
| Modifier un élément | `nom[index] = nouvelle_valeur;` |
| Longueur du tableau | `nom.length` |
| Boucle simple | `for (int i = 0; i < nom.length; i++)` |
