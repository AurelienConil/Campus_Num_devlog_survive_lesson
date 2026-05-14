# Le signe =

Il permet d’attribuer une valeur à une variable. Il peut être vu comme :

nom_de_variable = valeur

équivaut à :

nom_de_variable ← valeur

### Que peut-on trouver à droite de =

```java
int score = 3; // Une valeur fixe
int nombre_de_choix = 5; // Une autre variable
int resultat = 16 * 364; // Une opération mathématique
int total = (nombre_de_reponses * 4) + 4; // Opération avec variable
int valeur_retour = ma_fonction(); // Le résultat d'une fonction
int difference = ma_fonction() - 255; // Opération avec résultat de fonction
```

> Chronologiquement, la partie de droite est calculée en premier, enregistrée dans une variable temporaire, puis assignée à la variable à gauche dans un second temps.

```java
int compteur = compteur + 1; // Cela ne pose aucun problème
```

---

## Le double égal == dans un if

Le double égal `==` permet de comparer deux valeurs pour savoir si elles sont égales. Il s’utilise souvent dans une condition, par exemple dans un if.

```java
int score = 10;
if (score == 10) {
	println("Bravo, tu as 10 points !");
}

```

> Attention :
> - `=` sert à l’affectation (donner une valeur à une variable)
> - `==` sert à la comparaison (tester l’égalité)

