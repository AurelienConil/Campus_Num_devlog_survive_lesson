# Que met-on dans un if()

A l’intérieur des parenthèses du **if** doit être placée une **expression booléenne**.

C’est-à-dire une question à laquelle il n’existe que deux réponses possibles : vrai ou faux.

A l'intérieur des accolades se trouve le code à exécuter si, et uniquement si, la question est vraie.

### Différents types d’expressions possibles (en Processing/Java)

```java
boolean jour_est_lumineux = true;
boolean nuit_est_sombre = true;
int lumiere = 20;

if (true) { // true ou false directement. Peu utile à part en debug
   // faire quelque chose
}
if (jour_est_lumineux) { // Variable booléenne
   // faire quelque chose
}
if (lumiere > 10) { // Opérateur de comparaison entre 2 nombres
   // faire quelque chose
}
if (est_le_jour()) { // Retour de fonction renvoyant un booléen
   // faire quelque chose
}
if (jour_est_lumineux && nuit_est_sombre) { // Opérateur booléen entre 2 variables booléennes
   // faire quelque chose
}
```

### Opérateurs de comparaison

- \>
- <
- ==   ⚠️ différent du signe =
- !=


### Opérateur booléen

- &&  ( ET logique )
- || ( OU logique )
- ! ( inversion logique, NON logique )

