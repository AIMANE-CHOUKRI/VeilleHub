USE veillehub;

INSERT INTO formateurs (nom, prenom, email) VALUES
('Hadraoui', 'Sami', 'samihadraoui21@gmail.com'),
('Hamza', 'Salah', 'hamsalah43@gmail.com'),
('Mohammadi', 'Ayoub', 'ayoubmoh56@gmail.com');

INSERT INTO sujets (titre, categorie, difficulte, description, date_creation, formateur_id) VALUES
('Introduction à Flexbox et CSS Grid', 'front', 1, 'Maîtriser la mise en page moderne en CSS.', DEFAULT, 1),
('Les Hooks essentiels de React', 'front', 2, 'Comprendre useState, useEffect et les hooks personnalisés.', '2026-12-10', 1),
('Créer une API REST avec Node.js et Express', 'back', 2, 'Structurer les routes, contrôleurs et middlewares.', '2026-12-12', 2),
('Authentification JWT et sécurité', 'back', 3, NULL, DEFAULT, 2),
('Modélisation Merise : MCD et MLD', 'bdd', 1, 'Passer du cahier des charges au schéma relationnel.', '2026-12-15', 3),
('Optimisation des requêtes SQL et Index', 'bdd', 3, 'Analyser les performances avec EXPLAIN.', DEFAULT, 3),
('Git Flow et gestion des conflits', 'outils', 1, 'Bonnes pratiques de travail collaboratif sur GitHub.', '2026-12-18', 1),
('Conteneurisation avec Docker', 'outils', 2, 'Créer un Dockerfile et utiliser Docker Compose.', DEFAULT, 2),
('Gérer son stress lors d''une prise de parole', 'soft_skills', 1, 'Techniques de respiration et posture devant un jury.', '2026-12-20', 3),
('Méthode Agile Scrum en équipe', 'soft_skills', 2, NULL, DEFAULT, 1);

INSERT INTO apprenants (nom, prenom, email, classe) VALUES
('Eddich', 'Zakaria', 'zeddich95@gmail.com', DEFAULT),
('Choukri', 'Aimane', 'aimanechoukri23@gmail.com', DEFAULT),
('Mhaidrat', 'Yassine', 'yassinesaige12@gmail.com', DEFAULT),
('Benazzouz', 'Othmane', 'othmanebowen34@gmail.com', 'A2'),
('Hmaimer', 'Redouane', 'redouaneleighton56@gmail.com', 'A2'),
('Outhmaini', 'Hamza', 'hamzaamelie78@gmail.com', DEFAULT),
('Fraiha', 'Driss', 'drissidris90@gmail.com', DEFAULT),
('Baha', 'Meryem', 'meryemmikayla11@gmail.com', 'A2'),
('Elidrissi', 'Kenza', 'kenzaelidrissi22@gmail.com', DEFAULT),
('Jalal', 'Siham', 'sihamjalal33@gmail.com', DEFAULT),
('Benani', 'Nada', 'nadabenani44@gmail.com', 'A2'),
('Benomar', 'Zineb', 'zinebbenomar55@gmail.com', DEFAULT);

INSERT INTO presentations (apprenant_id, sujet_id, date_presentation, note, feedback) VALUES
(1, 1, '2026-12-15', 16.50, 'Très bonne maîtrise des exemples pratiques.'),
(2, 3, '2026-12-15', 14.00, 'Structure claire, manque un peu de gestion d''erreurs.'),
(3, 5, '2026-12-16', 17.75, 'Schéma Merise impeccable et explications fluides.'),
(4, 2, '2026-12-16', 12.50, 'Bon début mais le cycle de vie de useEffect reste flou.'),
(5, 7, '2026-12-17', 18.00, 'Démonstration live très convaincante.'),
(6, 4, '2026-12-17', 15.25, 'Bonne interaction avec le groupe.'),
(7, 6, '2026-12-18', 11.00, 'Sujet complexe, revoir la partie indexation.'),
(8, 8, '2026-12-18', 16.00, 'Excellente démonstration Docker Compose.'),
(9, 1, '2026-12-19', 15.50, NULL),
(10, 3, '2026-12-19', 14.75, 'Bons exemples de routes Express.'),
(11, 5, '2026-12-20', 17.00, 'Très bonne présentation.'),
(1, 7, '2026-12-20', 13.50, 'Support visuel à améliorer.'),
(2, 2, '2026-12-22', NULL, NULL),
(3, 4, '2026-12-22', NULL, NULL),
(4, 8, '2026-12-23', NULL, NULL);
