CREATE TABLE restaurant (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    pseudo_gerant VARCHAR(100) NOT NULL,

    type_cuisine VARCHAR(50) NOT NULL
        CHECK (type_cuisine IN (
            'marocaine',
            'italienne',
            'streetfood',
            'healthy',
            'dessert'
        )),

    ouvert BOOLEAN DEFAULT TRUE,
    date_inscription DATE DEFAULT CURRENT_DATE
);




CREATE TABLE plat (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    categorie VARCHAR(50) NOT NULL,
    prix NUMERIC(10,2) NOT NULL CHECK (prix > 0),
    temps_preparation INTEGER NOT NULL CHECK (temps_preparation > 0),
    calories INTEGER,
    nombre_commandes INTEGER DEFAULT 0 CHECK (nombre_commandes >= 0),
    date_ajout DATE DEFAULT CURRENT_DATE,

    restaurant_id INTEGER NOT NULL,

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurant(id)
        ON DELETE CASCADE
);


