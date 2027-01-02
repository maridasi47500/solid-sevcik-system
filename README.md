# README

Ce type de conception s'appelle la **modélisation du domaine** (ou *Domain Modeling* / *Domain-Driven Design* - DDD), et plus particulièrement un **schéma sémantique** ou **expressif**.

Au lieu de tomber dans l'anti-patron de conception (anti-pattern) des **tables fourre-tout** ou **tables génériques** (comme une table unique `subcategorie` avec une colonne fourre-tout `type`), tu fais exactement l'inverse : tu fais correspondre ton schéma de base de données directement à la réalité du terrain et au vocabulaire du métier (ici, la pédagogie musicale du violon).

Voici comment on nomme ces concepts en architecture de données :

### 1. Le bon design (ce que tu veux faire) :

* **Modélisation orientée domaine (Domain Modeling) :** Les tables et les relations portent les noms exacts des entités du monde réel (`Halbtonsystem`, `Scales`, `Intervals`, `Chords`, `Tonalities`).
* **Langage omniprésent (Ubiquitous Language) :** C'est un concept clé du *Domain-Driven Design* qui consiste à utiliser le même vocabulaire exact entre le code/la base de données et les experts du domaine (dans ton cas, la méthode de violon de Ševčík).
* **Schéma sémantique (Semantic Schema) :** Un schéma où le sens de chaque table et relation est immédiatement évident rien qu'en lisant son nom, sans avoir besoin de regarder le contenu d'une colonne `type`.

### 2. Le mauvais design (ce que tu veux éviter) :

* **Tables fourre-tout (Generic Tables / God Tables) :** Créer une seule table générique (ex: `categories` ou `subcategories`) avec une colonne `type` (où l'on met "scale", "chord", "interval" en texte). Cela oblige à faire des requêtes complexes et perd la structure rigoureuse des données.
* **Anti-patran du polymorphisme de table (Polymorphic Association / EAV - Entity-Attribute-Value) :** Utiliser des structures génériques pour contourner une vraie modélisation relationnelle.

### Exemple de ce que donne ton modèle de domaine en SQL :

En appliquant cette approche "propre", tes tables reflètent directement la hiérarchie logique de la musique :

```sql
-- Le système global
CREATE TABLE halbtonsystem (
    id INT PRIMARY KEY,
    name VARCHAR(100)
);

-- Les gammes liées au système
CREATE TABLE scales (
    id INT PRIMARY KEY,
    halbtonsystem_id INT,
    name VARCHAR(100),
    FOREIGN KEY (halbtonsystem_id) REFERENCES halbtonsystem(id)
);

-- Les intervalles liés aux gammes
CREATE TABLE intervals (
    id INT PRIMARY KEY,
    scale_id INT,
    interval_type VARCHAR(50), -- ex: 'terzen', 'quarten', 'sixth'
    FOREIGN KEY (scale_id) REFERENCES scales(id)
);

-- Les accords / arpèges brisés
CREATE TABLE broken_chords (
    id INT PRIMARY KEY,
    halbtonsystem_id INT,
    name VARCHAR(100),
    FOREIGN KEY (halbtonsystem_id) REFERENCES halbtonsystem(id)
);

-- Les tonalités associées aux accords
CREATE TABLE tonalities (
    id INT PRIMARY KEY,
    broken_chord_id INT,
    tonality_name VARCHAR(50), -- ex: 'C major', 'D major'
    FOREIGN KEY (broken_chord_id) REFERENCES broken_chords(id)
);

```

C'est une excellente approche, car elle rend la base de données beaucoup plus facile à maintenir, à interroger et à comprendre sur le long terme.
