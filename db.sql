CREATE DATABASE articlemanager CHARACTER SET utf8mb4;

USE articlemanager;


-- =========tabel createion===========
CREATE TABLE categories (
   id INT AUTO_INCREMENT PRIMARY KEY,
   name VARCHAR(50) UNIQUE NOT NULL,
   description VARCHAR(100) NOT NULL
);


-- =================products creation=========
CREATE TABLE articals (
   id INT AUTO_INCREMENT PRIMARY KEY,
   reference VARCHAR(20) UNIQUE NOT NULL,
   name VARCHAR(100)NOT NULL,
   description VARCHAR(100) NOT NULL,
   price DECIMAL(10,2) NOT NULL,
   quantity INT NOT NULL,	
   creation_date DATE NOT NULL,
   categorie_id INT NOT NULL,
   FOREIGN KEY (categories_id) REFERENCES categories(id)
);


-- =================adding catergories =========
INSERT INTO categories (name, description) VALUES
  ('Ordinateurs', 'Ordinateurs portables, de bureau et stations de travail pour le travail, les études et le gaming.'),
  ('Accessoires', 'Câbles, adaptateurs, housses, chargeurs et équipements complémentaires du quotidien.'),
  ('Ecrans', 'Moniteurs PC, écrans haute résolution et affichages adaptés à la bureautique ou au jeu.'),
  ('Smartphones', 'Téléphones intelligents, modèles récents et appareils mobiles pour la communication et la mobilité.'),
  ('Claviers', 'Claviers mécaniques, à membrane, filaires ou sans fil pour la saisie et le gaming.');


-- =================adding new products =========
INSERT INTO articals (reference, name, description, price, quantity, categorie_id) VALUES
  ('REF-ORD-001', 'MacBook Air M3 13"', 'Ordinateur portable léger avec puce Apple M3, 16 Go RAM et SSD 512 Go.', 13900.00, 8, 1),
  ('REF-ORD-002', 'Dell XPS 15', 'PC portable haute performance avec écran OLED, Intel Core i7 et 16 Go RAM.', 16500.00, 5, 1),
  ('REF-ORD-003', 'Lenovo ThinkPad X1 Carbon', 'Ultrabook professionnel robuste avec clavier rétroéclairé et SSD 512 Go.', 14200.00, 10, 1),
  ('REF-ORD-004', 'ASUS ROG Strix G16', 'PC portable gaming équipé d’une RTX 4060 et d’un écran 165 Hz.', 15800.00, 6, 1),
  ('REF-ACC-001', 'Chargeur Rapide USB-C 65W', 'Adaptateur secteur compact compatible ordinateurs portables et smartphones.', 290.00, 35, 2),
  ('REF-ACC-002', 'Hub USB-C 7-en-1', 'Adaptateur multiport avec HDMI 4K, ports USB 3.0 et lecteur de carte SD.', 450.00, 22, 2),
  ('REF-ACC-003', 'Housse PC Portable 15.6"', 'Pochette de protection rembourrée et résistante à l’eau.', 180.00, 40, 2),
  ('REF-ACC-004', 'Souris Sans Fil Ergonomique', 'Souris optique silencieuse avec récepteur USB et Bluetooth.', 250.00, 28, 2),
  ('REF-ECR-001', 'Dell UltraSharp 27" 4K', 'Moniteur IPS UHD avec couleurs calibrées et connectivité USB-C.', 4800.00, 7, 3),
  ('REF-ECR-002', 'LG UltraGear 24" 144Hz', 'Écran gaming Full HD avec temps de réponse de 1 ms et FreeSync.', 2100.00, 14, 3),
  ('REF-ECR-003', 'Samsung Odyssey G5 32"', 'Moniteur incurvé QHD 165 Hz idéal pour le jeu immersif.', 3400.00, 9, 3),
  ('REF-ECR-004', 'HP E24 G5 FHD', 'Écran bureautique 24 pouces réglable en hauteur avec filtre lumière bleue.', 1750.00, 18, 3),
  ('REF-SMT-001', 'iPhone 15 128 Go', 'Smartphone Apple avec écran Super Retina XDR, puce A16 et port USB-C.', 9800.00, 12, 4),
  ('REF-SMT-002', 'Samsung Galaxy S24 256 Go', 'Smartphone Android compact avec écran AMOLED 120 Hz et triple capteur photo.', 8900.00, 11, 4),
  ('REF-SMT-003', 'Xiaomi Redmi Note 13 Pro', 'Smartphone milieu de gamme avec capteur 200 MP et charge rapide 67W.', 3100.00, 25, 4),
  ('REF-SMT-004', 'Google Pixel 8 128 Go', 'Smartphone avec appareil photo avancé par IA et écran OLED fluide.', 7400.00, 6, 4),
  ('REF-CLA-001', 'Logitech MX Keys S', 'Clavier sans fil rétroéclairé profil bas conçu pour la productivité.', 1150.00, 15, 5),
  ('REF-CLA-002', 'Keychron K2 V2', 'Clavier mécanique compact 75% sans fil compatible Mac et Windows.', 980.00, 13, 5),
  ('REF-CLA-003', 'Razer BlackWidow V4', 'Clavier mécanique gaming filaire avec switches tactiles et éclairage RGB.', 1650.00, 8, 5),
  ('REF-CLA-004', 'Clavier Filaire Standard USB', 'Clavier AZERTY silencieux et résistant aux éclaboussures pour le bureau.', 140.00, 50, 5);



-- ================updating new catergorie=========

INSERT INTO categories (name , description) VALUES 
('tv' , 'full hd, plus eye protection features');


-- =============select an article===============
SELECT  name, price FROM articles WHERE id = 1 ;



-- =============Modifier le nom et la description d'une catégorie.=========
UPDATE categories SET name = 'iPhoneMax', description = 'UltrabookUltrabookUltrabookUltrabook' WHERE id = 1;


-- =================suprimer category contenant============
DELETE FROM categories WHERE quantity = 0 ;


-- Gestion des articles (CRUD)
-- Ajouter un nouvel article en l'associant à une catégorie existante.

INSERT INTO articals (reference, name, description,  price, quantity, categorie_id)
VALUES  ('REF-ORD-444', 'MacBook Air M3 13"', 'Ordinateur portable léger avec puce Apple M3, 16 Go RAM et SSD 512 Go.', 13900.00, 8, 2),

-- ==========View an article's information by its identifier===========
SELECT name , description , price FROM articals where id = 2;


-- Modify the information, price, quantity or category of an item.========

UPDATE articals SET name = 'newname' WHERE id = 1;

-- Delete an article using its ID.=========

DELELTE FROM articals WHERE id = 1 ;