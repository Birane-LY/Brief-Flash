 Système de Gestion de Stock - "Sama Stock"
 
.Présentation Sama Stock est une application console robuste développée en Python pour la gestion intégrale d'une boutique. Elle permet de gérer le cycle de vie des produits, de suivre les mouvements de stock (achats/ventes) et de gérer les accès utilisateurs avec des niveaux de permissions distincts (Admin et Personnel).L'application communique avec une base de données MySQL pour garantir la persistance et la sécurité des données.

.Fonctionnalités Clés Authentification & SécuritéGestion des Comptes :
 - Inscription des nouveaux utilisateurs avec validation d'email par Regex.
 - Sécurité des Mots de Passe : Les mots de passe ne sont jamais stockés en clair. 
 - Le système utilise le hachage SHA-512 directement via SQL pour la protection des données.
 - Rôles Utilisateurs : 
 * Admin : Accès total (Catégories, Produits, Historique, CRUD complet).
 Personnel : Accès restreint (Consultation, Ventes, Alertes).Suivi de session : - Enregistrement automatique des dates de connexion et de déconnexion.

.Gestion du Catalogue (Inventaire)Catégorisation : 
 - Organisation des produits par catégories pour une meilleure lisibilité.
 - Génération de Code Auto : Création automatique de codes produits uniques (ex: P001, P002).
 - Gestion CRUD : Ajouter, modifier, afficher et supprimer des produits avec des contrôles de saisie rigoureux.
 - Alertes de Stock : Système de détection automatique des produits dont la quantité est inférieure à 5 unités.

.Opérations Commerciales Module de Vente : 
 - Interface de vente avec mise à jour en temps réel des stocks et calcul automatique du montant total.
 - Gestion des Statuts : Passage automatique du statut de "Disponible" à "En rupture" selon le stock.
 - Historique des Mouvements : Journal complet traçant chaque mouvement (Achat/Vente) avec horodatage et quantité.

.Structure de la Base de Données
Le système repose sur quatre tables principales :
 - Utilisateurs : Informations personnelles et rôle.Comptes : Identifiants sécurisés et logs de connexion.
 - Categories : Classification des produits.
 - Produits : Détails des articles, prix, stocks et liens vers catégories.-Mouvements : Journalisation des flux (Entrées/Sorties).

.Prérequis 
 - Python 3.xMySQL 
 - Server  Python :mysql-connector-python 
 - Bibliothèques : re (standard)datetime (standard)

.Utilisation
 - Configurez votre base de données MySQL.
 - Lancez le script : python main.py.
 - Créez un compte via le menu d'authentification.
 - Connectez-vous pour accéder au tableau de bord selon votre rôle.

. Explication de certaines fonctions
generer_code_produit() : Calcule le prochain ID en base de données pour formater un code unique P001.
valider_email(email) : Utilise une expression régulière pour vérifier la conformité de l'adresse mail.
vendre_produit():	Débite le stock, crée une entrée dans la table Mouvements et affiche le prix total.
modifier_produit() : Permet de mettre à jour sélectivement le nom, le prix ou la quantité (avec conservation des anciennes valeurs si entrée vide).
supprimer_produit()	: Supprime un produit et nettoie en cascade son historique de mouvements.
afficher_alertes()	: Filtre et affiche uniquement les produits en situation critique de stock.Fonction	Description
