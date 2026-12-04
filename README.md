
<h1 align="center">🔐 Password Generator v1.0</h1>

<p align="center">
  <img src="https://img.shields.io/badge/Linux-Bash-FCC624?logo=linux&logoColor=black">
  <img src="https://img.shields.io/badge/Windows-PowerShell-0078D4?logo=powershell">
  <img src="https://img.shields.io/badge/Confidentialité-100%25%20Local-success">
  <img src="https://img.shields.io/badge/Version-1.0-blue">
</p>

<p align="center">
  <strong>Générateur de mots de passe local, sécurisé et multiplateforme.</strong>
</p>

<p align="center">
  <img src="images/password-generator-windows.png" width="50%" alt="Password Generator">
</p>

---

## 📑 Sommaire

- [Présentation](#-présentation)
- [Objectif principal](#-objectif-principal)
- [Fonctionnalités](#-fonctionnalités)
- [Niveaux de sécurité](#-niveaux-de-sécurité)
- [Alphabets et caractères](#-alphabets-et-caractères)
- [Installation sous Linux](#-installation-sous-linux)
- [Installation sous Windows](#-installation-sous-windows)
- [Utilisation](#-utilisation)
- [Sécurité](#-sécurité)
- [Tests de robustesse](#-tests-de-robustesse)
- [Confidentialité](#-confidentialité)
- [Documentation](#-documentation)
- [Évolutions futures](#-évolutions-futures)

---

## 📖 Présentation

**Password Generator** est un générateur de mots de passe conçu pour fonctionner entièrement en local, sans connexion Internet, sans service cloud et sans bibliothèque externe supplémentaire.

Le programme est disponible dans deux langages de programmation afin de privilégier la compatibilité native avec les systèmes d'exploitation :

- **Bash** pour Linux.
- **PowerShell** pour Windows.

L'objectif est de proposer un outil simple, rapide, léger et sécurisé, accessible directement depuis un terminal.

Ce projet s'inscrit également dans une démarche d'apprentissage et de perfectionnement des langages de scripting utilisés dans l'administration des systèmes informatiques.

---

## 🎯 Objectif principal

### Résister aux attaques par force brute

L'objectif principal de Password Generator est de maximiser la résistance des mots de passe aux **attaques par force brute (Brute Force Attack)**.

Une attaque par force brute consiste à tester systématiquement différentes combinaisons de caractères jusqu'à découvrir le mot de passe recherché.

Pour rendre cette recherche aussi coûteuse que possible, Password Generator combine trois éléments essentiels :

- Une longueur importante.
- Une grande diversité de caractères.
- Une génération aléatoire cryptographiquement sécurisée.

Contrairement à de nombreux générateurs qui utilisent principalement les caractères ASCII classiques, Password Generator exploite plusieurs alphabets ainsi que des caractères Unicode et des symboles mathématiques.

L'utilisation d'un ensemble de caractères plus vaste permet d'augmenter le nombre de combinaisons possibles, à longueur et méthode de génération comparables.

> [!IMPORTANT]
> La longueur du mot de passe et la qualité de sa génération aléatoire restent des facteurs essentiels de sa résistance aux attaques par force brute.

---

## ✨ Fonctionnalités

- [x] Fonctionnement 100 % local.
- [x] Aucune connexion Internet nécessaire.
- [x] Génération aléatoire cryptographiquement sécurisée.
- [x] Trois niveaux de complexité.
- [x] Longueurs aléatoires.
- [x] Huit familles de caractères.
- [x] Prise en charge des caractères Unicode.
- [x] Mélange aléatoire des caractères.
- [x] Interface terminal colorée.
- [x] Régénération instantanée.
- [x] Restauration du terminal à la fermeture.
- [x] Aucune bibliothèque externe supplémentaire.
- [x] Compatibilité Linux et Windows.
- [x] Lancement par double-clic sous Windows.

---

## 🔑 Niveaux de sécurité

Le programme génère simultanément trois mots de passe.

| Niveau | Longueur | Couleur |
| :--- | :---: | :---: |
| 🟢 **Easy** | 10 à 15 caractères | Vert |
| 🟡 **Medium** | 20 à 25 caractères | Jaune |
| 🔴 **Secure** | 30 à 35 caractères | Rouge |

La longueur de chaque mot de passe est déterminée aléatoirement au démarrage du programme.

Lors d'une régénération, les caractères sont renouvelés, mais les longueurs initialement définies sont conservées.

> [!TIP]
> Privilégiez le niveau **Secure** lorsque le service utilisé accepte la longueur et les caractères proposés.

---

## 🔤 Alphabets et caractères

Password Generator utilise huit familles de caractères.

| Famille | Exemples |
| :--- | :--- |
| Lettres latines minuscules | `a b c d e f` |
| Lettres latines majuscules | `A B C D E F` |
| Chiffres | `0 1 2 3 4 5` |
| Lettres accentuées minuscules | `é à ç œ ü ñ` |
| Lettres accentuées majuscules | `É À Ç Œ Ü Ñ` |
| Lettres cyrilliques et grecques minuscules | `ж щ ю α β γ` |
| Lettres cyrilliques et grecques majuscules | `Ж Щ Ю Α Β Γ` |
| Symboles spéciaux et mathématiques | `@ # € ∞ √ ≠` |

Cette diversité permet d'élargir l'espace de recherche qu'un attaquant doit explorer.

> [!WARNING]
> Certains sites Internet et logiciels n'acceptent pas tous les caractères Unicode ou imposent une longueur maximale aux mots de passe.

---

## 🐧 Installation sous Linux

### Prérequis

- Bash.
- GNU Coreutils.
- GNU grep.
- Accès à `/dev/urandom`.
- Terminal compatible UTF-8.

Ces composants sont généralement disponibles par défaut sur les distributions Linux classiques.

### Lancement du programme

Télécharger le fichier `passwd.sh`.

Ouvrir un terminal dans le dossier contenant le fichier.

Rendre le fichier exécutable :

```bash
chmod +x passwd.sh
```

Lancer le programme :

```bash
./passwd.sh
```

Il est également possible de lancer directement le programme avec Bash :

```bash
bash passwd.sh
```

---

## 🪟 Installation sous Windows

### Prérequis

- Windows 10 ou Windows 11.
- Windows PowerShell 5.1.
- Terminal compatible Unicode.

Aucune installation de logiciel supplémentaire n'est normalement nécessaire.

### Lancement du programme

1. Télécharger le fichier `passwd.ps1`.
2. Télécharger le fichier `passwd.bat`.
3. Placer les deux fichiers dans le même dossier.
4. Double-cliquer sur le fichier `passwd.bat`.

**Le générateur démarre automatiquement.**

Le fichier Batch permet de lancer le script PowerShell sans modifier durablement la politique d'exécution de Windows.

> [!NOTE]
> Aucun droit administrateur n'est normalement nécessaire. Une politique de sécurité imposée par une organisation peut cependant empêcher son exécution.

> [!TIP]
> Windows Terminal est recommandé pour bénéficier d'un meilleur affichage des couleurs et des caractères Unicode.

---

## ⌨️ Utilisation

Le programme affiche automatiquement trois mots de passe dès son lancement.

| Touche | Action |
| :---: | :--- |
| **R** | Régénérer les trois mots de passe |
| **Q** | Quitter le programme |
| **Ctrl + C** | Interrompre le programme |

Il n'est pas nécessaire d'appuyer sur Entrée.

---

## 🛡️ Sécurité

### Version Linux — Bash

La sélection aléatoire des caractères repose sur :

```bash
/dev/urandom
```

Cette interface fournie par le noyau Linux permet d'obtenir des données pseudo-aléatoires adaptées aux usages cryptographiques.

La commande `shuf` est utilisée pour sélectionner les caractères et mélanger le mot de passe final.

### Version Windows — PowerShell

La version Windows utilise la classe .NET suivante :

```powershell
System.Security.Cryptography.RandomNumberGenerator
```

Cette classe permet de générer des nombres aléatoires adaptés aux usages cryptographiques.

Une méthode de rejet permet d'éviter le biais modulo lors de la sélection des caractères.

Le mélange final utilise l'algorithme **Fisher-Yates**, alimenté par le générateur cryptographique.

### Comparatif technique

| Fonctionnalité | Linux | Windows |
| :--- | :--- | :--- |
| Langage | Bash | PowerShell |
| Source aléatoire pour la sélection des caractères | `/dev/urandom` | `RandomNumberGenerator` |
| Mélange des caractères | `shuf` | Fisher-Yates |
| Unicode | Oui | Oui |
| Fonctionnement hors ligne | Oui | Oui |
| Bibliothèque externe supplémentaire | Non | Non |

---

## 🧪 Tests de robustesse

Afin d'évaluer la résistance des mots de passe générés, un exemple de mot de passe de **31 caractères**, correspondant au niveau Secure, a été soumis à plusieurs outils de vérification de robustesse.

### Résultats obtenus

| Outil | Robustesse | Temps estimé |
| :--- | :---: | :--- |
| Académie de Bordeaux | 🟢 Très fort | Plusieurs siècles |
| Bitwarden | 🟢 Fort | Des siècles |
| Kaspersky | 🟢 Bon mot de passe | Non indiqué |
| Mailinblack | 🟢 Très fort | Bien au-delà de l'âge de l'univers |
| NordPass | 🟢 Fort | Des siècles |
| PasswordMonster | 🟢 Très fort | 7 millions de billions de billions de billions d'années |

Les six outils ont attribué une évaluation positive au mot de passe testé.

### Captures des résultats

<details>
<summary><strong>🎓 Académie de Bordeaux</strong></summary>

<br>

<p align="center">
  <img src="images/tests/academie-bordeaux.png" width="100%" alt="Test Académie de Bordeaux">
</p>

</details>

<details>
<summary><strong>🔐 Bitwarden</strong></summary>

<br>

<p align="center">
  <img src="images/tests/bitwarden.png" width="100%" alt="Test Bitwarden">
</p>

</details>

<details>
<summary><strong>🛡️ Kaspersky</strong></summary>

<br>

<p align="center">
  <img src="images/tests/kaspersky.png" width="100%" alt="Test Kaspersky">
</p>

</details>

<details>
<summary><strong>📧 Mailinblack</strong></summary>

<br>

<p align="center">
  <img src="images/tests/mailinblack.png" width="100%" alt="Test Mailinblack">
</p>

</details>

<details>
<summary><strong>🔑 NordPass</strong></summary>

<br>

<p align="center">
  <img src="images/tests/nordpass.png" width="100%" alt="Test NordPass">
</p>

</details>

<details>
<summary><strong>🔒 PasswordMonster</strong></summary>

<br>

<p align="center">
  <img src="images/tests/passwordmonster.png" width="100%" alt="Test PasswordMonster">
</p>

</details>

> [!IMPORTANT]
> Les durées annoncées par ces outils sont des estimations théoriques. Elles dépendent notamment de la puissance de calcul, de la méthode d'attaque et de l'algorithme de stockage des mots de passe.
>
> Ces résultats ne constituent pas une certification de sécurité ni un audit indépendant du programme.

> [!CAUTION]
> Ne soumettez jamais un mot de passe réellement utilisé à un outil de vérification en ligne. Utilisez exclusivement des mots de passe générés pour les tests, puis abandonnez-les.

---

## 🔏 Confidentialité

Password Generator a été conçu pour respecter la confidentialité de ses utilisateurs.

- Aucun compte utilisateur.
- Aucun serveur distant.
- Aucune API externe.
- Aucune connexion Internet.
- Aucun service cloud.
- Aucune publicité.
- Aucune télémétrie intégrée.
- Aucun enregistrement volontaire des mots de passe dans un fichier.

Les mots de passe sont générés directement sur l'ordinateur de l'utilisateur.

---

## 📚 Documentation

Une documentation technique détaillée est disponible dans le Wiki du projet.

<p align="center">
  <a href="https://github.com/GuillaumePois/password-generator/wiki">
    <img src="https://img.shields.io/badge/Documentation-GitHub%20Wiki-blue?logo=github&style=for-the-badge">
  </a>
</p>

---

## 🚀 Évolutions futures

- [ ] Interface graphique Windows en C#.
- [ ] Personnalisation de la longueur des mots de passe.
- [ ] Sélection des familles de caractères.
- [ ] Mode de compatibilité ASCII.
- [ ] Copie dans le presse-papiers.
- [ ] Interface multilingue.
- [ ] Estimation de l'entropie.
- [ ] Tests automatisés.

---

## 💡 Philosophie du projet

<p align="center">
  <strong>Simplicité • Sécurité • Confidentialité • Autonomie</strong>
</p>

<p align="center">
  <em>Your passwords. Your computer. Your privacy.</em>
</p>

---

<p align="center">
  Développé par <a href="https://github.com/GuillaumePois">Guillaume Pois</a>
</p>

<p align="center">
  ⭐ Si ce projet vous plaît, n'hésitez pas à lui attribuer une étoile sur GitHub !
</p>
