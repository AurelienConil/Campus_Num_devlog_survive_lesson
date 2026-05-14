
# Fonctions en processing

### Déclaration VS Appel


```java
appel_ma_fonction(); // Ceci est un appel de fonction déjà déclarée

void ma_fonction_perso() { // Ceci est une déclaration de fonction
  // instructions ici
}

ma_fonction_perso(); // Ceci est un appel de la fonction déclarée ci-dessus
```

> Peux-t-on uniquement appeler des fonctions que nous avons déclaré ?
> 

→ Non c’est le principe même d’une librairie : pouvoir utiliser ces fonction déja écrite par d’autres. Il faut alors utiliser la documentation pour connaitre l’utilisation précise de chaque fonction.

### Anatomie d’une déclaration
```java
void dire_bonjour() {
	println("Bonjour !");
}

void mission_apollo(int carburant, boolean allumage, String destination) {
	// Faire quelque chose ici
	// Pas de return car void
}

int addition(int a, int b) {
	return a + b;
}

boolean est_pair(int nombre) {
	return nombre % 2 == 0;
}
```

| Élément                | Rôle ou explication                                 |
|------------------------|-----------------------------------------------------|
| void / int / boolean   | Type de retour de la fonction                       |
| mission_apollo         | Nom de la fonction (en snake_case, sans espace)     |
| int carburant, ...     | Liste des paramètres avec leur type                  |
| // instructions        | Code à exécuter dans la fonction                    |
| return ...             | Valeur de retour (si le type n'est pas void)        |


### Exemples



```java
String donne_moi_le_jour() {
	return str(day());
}
```

```java
void mettre_a_jour_date() {
	date_courante = donne_moi_la_date();
}
```

```java
int ajoute_deux(int nombre) {
	return nombre + 2;
}
```

```java
void definir_score(int nouveau_score) {
	score = nouveau_score;
}
```