# 🛒 VibeShop — App E-Commerce avec Riverpod

Application e-commerce complète réalisée avec Flutter et **Riverpod** dans le cadre de l'évaluation du State Management.

---

## 🎯 Validation des Exigences du Barème

### 1. Fonctionnalités Obligatoires (100% OK)
- **Catalogue de produits** : Grille avec chargement asynchrone et écran de détail.
- **Panier d'achat** : Ajout, modification de quantité, suppression et calcul du prix total en temps réel via `StateNotifierProvider`.
- **Favoris persistés** : Sauvegarde locale permanente grâce à `SharedPreferences`.
- **Filtrage & Tri** : Filtre par mots-clés et tri dynamique des produits.
- **Profil Utilisateur** : Vue mockée exposée via un `Provider`.

### 2. Exigences Techniques Riverpod (5 Providers distincts)
1. `productsProvider` (`FutureProvider`) : Gestion des données asynchrones.
2. `filteredProductsProvider` (`Provider`) : Logique métier de tri/filtrage réactive.
3. `cartProvider` (`StateNotifierProvider`) : Gestion de l'état mutable du panier.
4. `favoritesProvider` (`StateNotifierProvider`) : Stockage local & favoris.
5. `userProvider` (`Provider`) : Injection de l'état profil utilisateur.

### 3. Architecture & AsyncValue
- **Découpage strict en couches** : `models/`, `data/`, `providers/`, `widgets/`, `screens/`.
- **Gestion UI réactive** : Utilisation de `AsyncValue.when()` (`data`, `loading`, `error`) pour un état fluide sans bugs d'affichage.

---

## 🚀 Instructions de Lancement

1. **Installer les dépendances** :
   ```bash
   flutter pub get