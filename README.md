# Kari — Base de données relationnelle

## 1. Analyse du besoin

### Contexte du projet

Kari est une agence de location de voitures située à Nador. Elle dispose de six véhicules et utilise actuellement un cahier pour gérer ses clients, ses réservations, ses paiements et ses entretiens.

### Problématique

La gestion manuelle présente plusieurs problèmes :

- Risque de perte des informations.
- Doublons et chevauchements des réservations.
- Difficulté de suivi des paiements.
- Difficulté de recherche des réservations.
- Difficulté de suivi des entretiens des véhicules.

### Objectif du projet

Concevoir et implémenter une base de données relationnelle fiable permettant de centraliser les informations, garantir l'intégrité des données et répondre aux besoins métier de l'agence.

### Périmètre du projet

Le projet couvre la gestion de cinq entités principales :

- Clients.
- Véhicules.
- Réservations.
- Paiements.
- Entretiens.

Le développement d'une application web, les formulaires et l'authentification ne font pas partie de ce brief.

### Technologies utilisées

- MySQL 8.0.46
- SQL
- Windows CMD
- Visual Studio Code
- Draw.io
- Git et GitHub

## 2. Analyse des fichiers CSV

### Anomalies identifiées et corrections

| Fichier | Anomalie | Décision | Justification |
|---|---|---|---|
| clients_brut.csv | C03b en double avec C03 | Écartée | Éviter les doublons de clients |
| clients_brut.csv | Téléphone de C03b contenant des espaces | Corrigée par conservation de C03 | Respecter le format 06XXXXXXXX |
| vehicules_brut.csv | Aucune anomalie détectée | Conservées | Les six lignes sont cohérentes |
| reservations_brut.csv | R023 en double avec R014 | Écartée | Respecter l'unicité du couple client_id et date_debut |
| reservations_brut.csv | Chevauchement entre R016 et R024 | R024 écartée | Éviter la double réservation d'un véhicule |
| reservations_brut.csv | Format de date incorrect et dates incohérentes dans R025 | Écartée | Impossible de déterminer les dates correctes |
| paiements_brut.csv | Montant de P018 exprimé en dirhams (400 DH) | Corrigée en 40000 centimes | Respecter le format monétaire imposé |
| entretiens_brut.csv | E10 correspond à une assurance | Écartée | L'assurance ne fait pas partie du périmètre des entretiens |

### Organisation des données

Les fichiers CSV d'origine sont conservés dans le dossier `data/raw/`.

Les fichiers nettoyés sont disponibles dans le dossier `data/clean/`.

Les dates de réalisation manquantes dans les entretiens sont conservées vides, car elles correspondent à des entretiens non réalisés. Elles seront représentées par NULL dans la base de données.

### Résultat du nettoyage

| Entité | Données brutes | Données nettoyées |
|---|---:|---:|
| Clients | 11 | 10 |
| Véhicules | 6 | 6 |
| Réservations | 25 | 22 |
| Paiements | 18 | 18 |
| Entretiens | 10 | 9 |
| Total | 70 | 65 |

Les données nettoyées respectent les volumes minimaux demandés et seront utilisées pour alimenter la base de données dans seed.sql.

## 3. Règles de gestion

### Clients

| Référence | Règle de gestion | Solution technique |
|---|---|---|
| RG-01 | Le téléphone du client est unique. L'e-mail est facultatif. | UNIQUE, NULL |
| RG-02 | Le nom, le prénom et le téléphone sont obligatoires. | NOT NULL |

### Véhicules

| Référence | Règle de gestion | Solution technique |
|---|---|---|
| RG-03 | L'immatriculation est unique. | UNIQUE |
| RG-04 | Le prix journalier est compris entre 20000 et 80000 centimes. | CHECK |
| RG-05 | L'historique des locations doit être conservé lors de la suppression d'un véhicule. | ON DELETE RESTRICT |

### Réservations

| Référence | Règle de gestion | Solution technique |
|---|---|---|
| RG-06 | Une réservation concerne exactement un client et un véhicule. | FOREIGN KEY, NOT NULL |
| RG-07 | La date de fin est strictement postérieure à la date de début. | CHECK |
| RG-08 | Le prix journalier de la réservation est conservé indépendamment du tarif actuel du véhicule et reste compris entre 20000 et 80000 centimes. | Attribut indépendant, CHECK |
| RG-09 | La caution est comprise entre 0 et 500000 centimes. | CHECK |
| RG-10 | Les statuts autorisés sont en_attente, confirmee, en_cours, terminee et annulee. Le statut par défaut est en_attente. | CHECK, DEFAULT |
| RG-11 | Un client ne peut pas avoir deux réservations commençant le même jour. | UNIQUE (client_id, date_debut) |
| RG-12 | Deux réservations non annulées d'un même véhicule ne doivent pas se chevaucher. | Requête SQL de contrôle |

### Paiements

| Référence | Règle de gestion | Solution technique |
|---|---|---|
| RG-13 | Un paiement appartient à une réservation existante. | FOREIGN KEY, NOT NULL |
| RG-14 | Une réservation peut recevoir plusieurs paiements. Chaque montant est strictement positif. | Relation 1:N, CHECK |
| RG-15 | La suppression d'une réservation entraîne la suppression de ses paiements. | ON DELETE CASCADE |
| RG-16 | Les modes de paiement autorisés sont especes, carte et virement. | CHECK |

### Entretiens

| Référence | Règle de gestion | Solution technique |
|---|---|---|
| RG-17 | Chaque entretien est rattaché à un véhicule. | FOREIGN KEY, NOT NULL |
| RG-18 | La date de réalisation est facultative et le coût est positif ou nul. | NULL, CHECK |

### Formats des données

| Donnée | Format |
|---|---|
| Dates | AAAA-MM-JJ |
| Montants | Centimes entiers |
| Téléphones | 06XXXXXXXX |
| Immatriculations | 12345-A-6 |

### Chiffre d'affaires

Le chiffre d'affaires mensuel correspond à 
la somme des paiements encaissés pendant le mois, selon la date de paiement.

## 4. Choix de modélisation

- **Table pivot :** La table reservations représente la relation N:N entre les clients et les véhicules. Elle permet de conserver les informations propres à chaque location.
- **Clés étrangères :** Les clés étrangères garantissent l'intégrité référentielle entre les différentes tables et évitent la duplication des informations.
- **Contraintes CHECK :** Elles permettent de contrôler la validité des dates, des prix et des montants.
- **Clés primaires :** Chaque table possède un identifiant unique de type INT.
- **Prix de réservation :** Le prix journalier est conservé dans la réservation afin de préserver le tarif initial, même si le prix du véhicule change.
