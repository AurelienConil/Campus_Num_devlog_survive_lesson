# Survive Processing Lesson

## Étape 7 : Boucles for et la puissance des tableaux


---

## Ce que vous devez faire

Convertissez votre copier-coller de l'étape 6 en **boucles for**.

### Indications générales

Pour chaque fonction qui traite tous les obstacles, remplacez les **4 (ou 8) lignes répétées** par une **boucle for** :

```processing
for (int index = 0; index < pos_obstacles_x.length; index++) {
    // Code qui s'exécute pour chaque obstacle
    // Utilisez 'index' pour accéder à l'obstacle courant
}
```

**Aide théorique** : Voir [MEMO_ARRAY.md](MEMO_ARRAY.md) pour comprendre les boucles for

### Les 4 fonctions à converter

1. **`mise_a_jour_obstacles()`** : Boucle + modification de `pos_obstacles_x[index]`
2. **`bloquer_obstacles_hors_ecran()`** : Boucle + condition `if` dedans
3. **`afficher_obstacles()`** : Boucle + appel `circle()` dedans
4. **`tester_collision()`** : Boucle + calcul distance et vérification collision

---

## Test 1 : Vérifiez que ça fonctionne avec 8 obstacles

1. Lancez le sketch
2. Vérifiez que vous voyez **8 cercles rouges** (et non 4)
3. Vérifiez que tout fonctionne (mouvement, collision, etc.)

---

### La révolution : Passer de 4 à 8 obstacles en 2 lignes

À l'étape 6, ajouter 4 obstacles supplémentaires aurait signifié **réécrire 12 lignes** dans chaque fonction.

Maintenant que vous utiliser des boucles for,  vous changez juste **2 lignes** - les tableaux initiaux :

```processing
// Avant (4 obstacles)
float[] pos_obstacles_x = {80, 300, 200, 120};
float[] pos_obstacles_y = {100, 200, 300, 400};

// Après (8 obstacles)
float[] pos_obstacles_x = {80, 300, 200, 120, 400, 50, 350, 150};
float[] pos_obstacles_y = {100, 200, 300, 400, 150, 350, 50, 250};
```

**Tout le reste du code fonctionne sans modification !**

---

## La puissance de `.length`

La magic : `pos_obstacles_x.length` = le nombre d'éléments du tableau.

Vous pouvez avoir **4, 8, 12, 100 obstacles** - la boucle s'adapte automatiquement !
