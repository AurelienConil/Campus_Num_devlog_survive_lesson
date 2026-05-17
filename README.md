
# Survive Processing Lesson

## Présentation du projet

Ce projet pédagogique a pour objectif de faire découvrir les premières lignes de code à des apprenants à travers la création d'un mini-jeu en Processing. Le jeu consiste à déplacer un joueur (une boule blanche) pour éviter des obstacles et attraper des bonus afin d'augmenter son score.

L'approche est progressive : chaque fonctionnalité du jeu sera développée étape par étape, pour permettre une compréhension claire des bases de la programmation (variables, conditions, boucles, fonctions, gestion des entrées clavier, etc.).

## Format d'écriture
Par convention tout est écrit en snake_case ( limiter la présence de bug récurrente de débutant avec un oubli de majuscule ) et tout est écrit en français, pour un public peu à l'aise avec l'anglais.

## Objectifs pédagogiques

- Comprendre la structure d'un programme Processing (setup, draw, fonctions)
- Manipuler des variables et des tableaux
- Gérer les entrées clavier
- Détecter des collisions
- Afficher des éléments graphiques simples
- Structurer son code en fonctions

## Déroulé des étapes

Chaque étape se trouve dans une branche : etape1, etape2

1. Obstacle : Dessiner et animer un obstacle qui se déplace
2. Joueur : Créer un joueur contrôlable au clavier
3. Limite joueur : Empêcher le joueur de sortir de l'écran
4. Bonus : Ajouter un bonus qui change de position aléatoirement
5. Collisions & Score : Détecter les collisions et gérer le score
6. Tableaux : Utiliser des tableaux pour gérer plusieurs obstacles (copier-coller)
7. Boucles For : Remplacer le copier-coller par des boucles (puissance des boucles démontrée)
8. Game Over : Afficher un écran de fin quand le score atteint 0

Chaque étape sera accompagnée d'explications et d'exercices pour expérimenter et modifier le code.



## Améliorations possible

Le principe est que les élèves améliorent le jeu le jeu une fois qu'ils l'ont fini.
 Plusieurs améliorations sont possibles, l'idéal étant que chaque apprenant implémente sont amélioration.

- Utiliser des images, améliorer le graphisme
- Améliorer la collision ( voir MEMO_COLLISION)
- Déplacement aléatoire les obstacles sur Y
- Accelerer la vitesse de jeu, soit linéairement en fonction du temps, soit par des niveaux.
- Version 2 joueurs
- Amélioration de la gestion des touches, à l'aide d'un tableau de touche appuyées


