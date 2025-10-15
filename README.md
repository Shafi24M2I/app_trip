# World Trip — Projet App (Flutter)

## 1️⃣ Description
**World Trip** est une application mobile pour les passionnés de voyage.  
Elle permet de découvrir des **villes touristiques** et d’enregistrer des **commentaires** et **notes**.

- La session est gérée par **Firebase Auth** (connexion persistante + onboarding).
- Les données personnelles (notes/commentaires) sont stockées dans **Firestore**, avec un **mode hors ligne (cache)**.

---

## 2️⃣ Parcours utilisateur
- **Onboarding & Connexion** → via Firebase Auth
- **Accueil** → liste de villes
- **Détails du pays** → informations détaillées (via API externe)
- **Créer un enregistrement** → ajouter un commentaire et une note (enregistrées dans Firestore/Storage)
- **Profil** → consulter/modifier les informations
- **Hors ligne** → affichage des derniers résultats mis en cache

---

## 3️⃣ Pages de l’app
- 🏠 **Page d’accueil** → liste des villes
- 🗺️ **Page de détails** → informations sur une ville
- ✍️ **Page de création** → enregistrer un commentaire et une note

---

## 4️⃣ Technologies principales
- **Framework** : Flutter (3.x+)
- **Backend** : Firebase (Auth & Firestore)

---

## 5️⃣ Prérequis
- Flutter SDK **3.x+** (Dart inclus)
- Android Studio (**SDK / émulateur**)
- Xcode (pour iOS)
- Compte **Firebase** + projet configuré

---

## 6️⃣ Installation & configuration (rapide)

1. **Cloner le dépôt**
   ```bash
   git clone <url-du-repo>
   cd app-trip

2. **Installer les dépendances**

flutter pub get

3. **Configurer Firebase**

Créez un projet sur Firebase.

Activez Authentication (E-mail/Mot de passe).

Activez Firestore.

4**Lancer l’application**

flutter run

---

## Resources

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
