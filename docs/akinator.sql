-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : mar. 28 jan. 2025 à 16:27
-- Version du serveur : 5.7.31
-- Version de PHP : 8.1.3

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `akinator`
--

-- --------------------------------------------------------

--
-- Structure de la table `answer`
--

CREATE TABLE `answer` (
  `id` int(10) NOT NULL,
  `content` varchar(255) NOT NULL,
  `question_id` int(10) NOT NULL,
  `next_question_id` int(10) DEFAULT NULL,
  `result_id` int(10) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `answer`
--

INSERT INTO `answer` (`id`, `content`, `question_id`, `next_question_id`, `result_id`) VALUES
(33, 'Oui', 22, 23, NULL),
(34, 'Oui', 24, 25, NULL),
(36, 'Oui', 25, NULL, 13),
(37, 'Non', 25, NULL, 19),
(38, 'Oui', 27, 28, NULL),
(39, 'Non', 27, NULL, 20),
(40, 'Oui', 28, NULL, 21),
(41, 'Non', 28, NULL, 22),
(42, 'Oui', 29, 30, NULL),
(43, 'Non', 29, NULL, 1),
(44, 'Oui', 30, NULL, 8),
(45, 'Non', 30, NULL, 23),
(46, 'Non', 22, 29, NULL),
(47, 'Oui', 23, 27, NULL),
(49, 'Non', 23, 27, NULL),
(50, 'Non', 24, 31, NULL),
(51, 'Oui', 31, NULL, 24),
(52, 'Non', 31, NULL, 25);

-- --------------------------------------------------------

--
-- Structure de la table `game`
--

CREATE TABLE `game` (
  `id` int(10) NOT NULL,
  `date` date NOT NULL,
  `user_id` int(10) NOT NULL,
  `result_id` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `game`
--

INSERT INTO `game` (`id`, `date`, `user_id`, `result_id`) VALUES
(1, '2025-01-28', 6, 23),
(2, '2025-01-28', 6, 21);

-- --------------------------------------------------------

--
-- Structure de la table `question`
--

CREATE TABLE `question` (
  `id` int(10) NOT NULL,
  `content` varchar(255) DEFAULT NULL,
  `is_first` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `question`
--

INSERT INTO `question` (`id`, `content`, `is_first`) VALUES
(22, 'L\'animal auquel tu penses est-il un mammifère ?', 1),
(23, 'L\'animal auquel tu penses vit-il principalement sur la terre ?', 0),
(24, 'L\'animal auquel tu penses est-il domestique ?', 0),
(25, 'L\'animal auquel tu penses est-il un animal de compagnie courant ?', 0),
(27, 'L\'animal auquel tu penses est-il grand ?', 0),
(28, 'L\'animal auquel tu penses a-t-il mangé Geppetto ?', 0),
(29, 'L\'animal auquel tu penses est-il un insecte ?', 0),
(30, 'L\'animal auquel tu penses sait-il voler ?', 0),
(31, 'L\'animal auquel tu penses est-il herbivore ?', 0);

-- --------------------------------------------------------

--
-- Structure de la table `result`
--

CREATE TABLE `result` (
  `id` int(10) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `description` mediumtext,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `result`
--

INSERT INTO `result` (`id`, `name`, `description`, `image`) VALUES
(1, 'aucun animal', '', NULL),
(2, 'une huître', 'Les huîtres jouent un rôle crucial dans l\'écosystème marin en filtrant l\'eau. Une seule huître peut purifier jusqu\'à 50 litres d\'eau par jour. De plus, elles produisent parfois des perles, bien que cela soit un mécanisme de défense contre les corps étrangers. Les huîtres sont également un mets raffiné apprécié dans de nombreuses cultures, mais saviez-vous qu\'elles peuvent changer de sexe plusieurs fois au cours de leur vie?', 'oyster.jpg'),
(3, 'un escargot', 'Ces petits mollusques sont bien plus fascinants qu\'il n\'y paraît. Avec plus de 43 000 espèces dans le monde, les escargots peuvent vivre dans presque tous les habitats, des déserts aux forêts tropicales. Leur coquille en spirale est un chef-d\'œuvre naturel d\'ingénierie. Ils se déplacent en sécrétant une bave qui les aide à glisser sur des surfaces rugueuses et même verticales. Et oui, certains escargots peuvent même hiberner pendant plusieurs années pour survivre à des conditions difficiles.', 'snail.jpg'),
(4, 'un ver de terre', 'Bien qu\'ils soient souvent sous-estimés, les vers de terre sont essentiels à la santé des sols. Ils creusent des galeries qui permettent à l\'air et à l\'eau de circuler, et leur digestion enrichit le sol en nutriments essentiels. Certains vers de terre peuvent atteindre une longueur de plus de 2 mètres, comme en Australie. Leur contribution à l\'agriculture est si importante que certains les appellent les \"ingénieurs du sol\".', 'worm.jpg'),
(5, 'une méduse', 'Les méduses, apparues il y a plus de 500 millions d\'années, sont parmi les plus anciennes créatures vivantes de la planète. Elles n\'ont ni cerveau, ni cœur, ni os, mais elles possèdent des cellules urticantes extrêmement sophistiquées pour capturer leurs proies. Certaines espèces, comme la Turritopsis dohrnii, sont biologiquement immortelles : elles peuvent revenir à un stade juvénile après avoir atteint l\'âge adulte, échappant ainsi à la mort naturelle.', 'jellowfish.jpg'),
(6, 'une crevette', 'Les crevettes sont bien plus qu\'un plat savoureux. Ces crustacés jouent un rôle clé dans les écosystèmes marins, nettoyant les fonds marins et servant de nourriture à une grande variété de prédateurs. Leurs yeux, composés de milliers de lentilles, leur offrent une vision exceptionnelle. Fait amusant&nbsp;: certaines espèces, comme la crevette-pistolet, peuvent produire des bruits si puissants qu\'ils peuvent assommer leurs proies.', 'shrimp.jpg'),
(7, 'une araignée', 'Les araignées sont des prédateurs incroyables et jouent un rôle vital dans le contrôle des populations d\'insectes. Leur soie est un matériau fascinant&nbsp;: elle est plus résistante que l\'acier à poids égal et pourtant incroyablement flexible. Certaines araignées, comme la Dolomedes, sont capables de marcher sur l\'eau et même de plonger pour attraper des proies aquatiques. Bien qu\'elles soient souvent redoutées, très peu d\'espèces sont dangereuses pour l\'homme.', 'spider.jpg'),
(8, 'un papillon', 'Les papillons ne sont pas seulement beaux, ils sont aussi d\'importants pollinisateurs. Leur métamorphose, qui transforme une chenille en un être délicat aux ailes colorées, est l\'une des merveilles les plus impressionnantes de la nature. Certains papillons, comme le Monarque, parcourent des milliers de kilomètres lors de leur migration, défiant les vents et les intempéries.', 'butterfly.jpg'),
(9, 'un requin', 'Les requins sont des prédateurs souvent mal compris. Avec plus de 500 espèces, ils varient du minuscule requin-lanterne (moins de 20 cm) au gigantesque requin-baleine, qui peut atteindre 18 mètres. Contrairement à leur réputation, la plupart des requins ne sont pas dangereux pour l\'homme. Certains, comme le requin du Groenland, peuvent vivre plus de 400 ans, ce qui en fait l\'un des vertébrés les plus âgés.', 'shark.jpg'),
(10, 'un fugu', 'Le fugu, ou poisson-globe, est une délicatesse japonaise connue pour son danger potentiel. Ce poisson contient une toxine, la tétrodotoxine, qui est mortelle si elle est mal préparée. Les chefs qui cuisinent le fugu doivent suivre une formation rigoureuse pour garantir la sécurité des consommateurs. Malgré son danger, le fugu est un symbole de rareté et de prestige dans la cuisine japonaise.', 'fugu.jpg'),
(11, 'un coq', 'Symbole de vigilance et de fierté, le coq est l\'un des animaux les plus reconnaissables grâce à son chant matinal. En France, il est également un emblème national. Mais saviez-vous que les coqs ont une membrane spéciale qui protège leurs oreilles des sons puissants de leur propre chant?', 'rooster.jpg'),
(12, 'un crocodile', 'Les crocodiles sont des prédateurs préhistoriques qui ont survécu depuis l\'ère des dinosaures. Leur mâchoire exerce une pression incroyable, capable de broyer des os. Pourtant, ils ont des mouvements délicats lorsqu\'ils transportent leurs petits dans leur gueule. Ils peuvent rester immergés pendant une heure grâce à leur capacité à ralentir leur rythme cardiaque.', 'crocodile.jpg'),
(13, 'un chat', 'Les chats sont des compagnons mystérieux et indépendants. Leur ronronnement est non seulement apaisant, mais pourrait aussi avoir des propriétés thérapeutiques pour les humains. Ils sont également de redoutables chasseurs, capables de détecter des mouvements imperceptibles grâce à leurs moustaches hypersensibles.', 'cat.jpg'),
(14, 'une tortue', 'Les tortues marines sont des migratrices hors pair, parcourant des milliers de kilomètres pour retourner pondre sur la plage où elles sont nées. Leur carapace, bien que rigide, est vivante et sensible. Certaines espèces, comme la tortue des Galápagos, peuvent vivre plus de 150 ans.', 'tortoise.jpg'),
(15, 'une grenouille', 'Les grenouilles ont une peau incroyablement versatile qui leur permet de respirer et d\'absorber de l\'eau. Certaines espèces tropicales, aux couleurs éclatantes, sécrètent des toxines si puissantes qu\'elles peuvent tuer plusieurs prédateurs.', 'frog.jpg'),
(16, 'un lézard', 'Les lézards sont des maîtres de l\'adaptation. Certains peuvent changer de couleur pour se camoufler, tandis que d\'autres, comme les geckos, utilisent des microstructures sur leurs pattes pour grimper sur n\'importe quelle surface.', 'lizard.jpg'),
(19, 'un cochon d\'inde', 'Le cochon d\'Inde est un petit rongeur domestique, connu pour sa douceur et sa nature amicale. Originaire d\'Amérique du Sud, cet animal est apprécié comme compagnon idéal pour les enfants et les adultes. Il possède un pelage souvent multicolore, combinant des nuances de brun, blanc et noir, et des poils doux au toucher.', 'cochon-inde.webp'),
(20, 'un phoque', 'Le phoque est un mammifère marin gracieux, appartenant à la famille des pinnipèdes. Il est connu pour son corps fuselé, adapté à la nage, et sa capacité à se déplacer aussi bien dans l\'eau que sur la terre. Les phoques vivent principalement dans les régions côtières du monde entier, souvent dans des eaux froides.', 'phoque.webp'),
(21, 'une baleine', 'La baleine est le plus grand animal connu de la planète. Majestueuse et impressionnante, elle évolue dans les vastes océans du globe, souvent symbolisant la puissance et la sérénité. Les baleines sont des cétacés, des mammifères marins qui respirent à l\'aide de poumons et donnent naissance à des petits vivants.', 'baleine.webp'),
(22, 'un dauphin', 'Le dauphin est un mammifère marin connu pour son intelligence, sa sociabilité et son agilité exceptionnelle. Souvent vu en groupe, il incarne la grâce et la vivacité dans les océans du monde entier. Les dauphins jouent un rôle clé dans les écosystèmes marins et fascinent les humains depuis des siècles.', 'dauphin.webp'),
(23, 'une fourmi', 'La fourmi est un petit insecte social, connu pour sa force relative et son organisation en colonies hautement structurées. Présentes presque partout sur la planète, les fourmis jouent un rôle crucial dans l\'écosystème, notamment en aidant à décomposer la matière organique.', 'fourmi.webp'),
(24, 'une vache', 'La vache est un mammifère herbivore domestique, largement reconnu pour son rôle essentiel dans l\'agriculture et la production de lait. Elle est un symbole de vie rurale et de tranquillité dans de nombreuses cultures à travers le monde.', 'vache.webp'),
(25, 'un lion', 'Le lion, souvent surnommé \"le roi de la savane\", est un grand carnivore majestueux qui incarne la puissance et la royauté dans la faune africaine. Reconnaissable à sa crinière imposante, il est un symbole de force et de courage.', 'lion.webp');

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` int(10) NOT NULL,
  `username` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(60) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `username`, `email`, `password`, `created_at`, `updated_at`) VALUES
(2, 'admin', 'admin@admin.fr', '$2y$10$3/CEBQAWgKnGcNnzHPr20.dXxFfvsmhUDd2Wi7HNP90bZcQJtBYsK', '2025-01-20 14:52:03', '2025-01-20 14:56:13'),
(3, 'Testons', 'test@test.com', '$2y$10$YD0lJ5tJ12xigsGh4IpB0uZv/j6mtP7GiesHXcRGA7HMp.zyp33NC', '2025-01-27 05:35:52', '2025-01-27 05:36:45'),
(6, 'cecile', 'cecile@gmail.com', '$2y$10$eGv.o40EhR.AtWBT2Kw3qeO16VgtyRpfnUtz34J/PRY3Y5fD6WoX.', '2025-01-28 17:11:52', '2025-01-28 17:11:52');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `answer`
--
ALTER TABLE `answer`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`),
  ADD KEY `next_question_id` (`next_question_id`),
  ADD KEY `result_id` (`result_id`);

--
-- Index pour la table `game`
--
ALTER TABLE `game`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `result_id` (`result_id`);

--
-- Index pour la table `question`
--
ALTER TABLE `question`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `result`
--
ALTER TABLE `result`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `answer`
--
ALTER TABLE `answer`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT pour la table `game`
--
ALTER TABLE `game`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `question`
--
ALTER TABLE `question`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT pour la table `result`
--
ALTER TABLE `result`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `answer`
--
ALTER TABLE `answer`
  ADD CONSTRAINT `answer_ibfk_1` FOREIGN KEY (`result_id`) REFERENCES `result` (`id`),
  ADD CONSTRAINT `answer_ibfk_2` FOREIGN KEY (`question_id`) REFERENCES `question` (`id`),
  ADD CONSTRAINT `answer_ibfk_3` FOREIGN KEY (`next_question_id`) REFERENCES `question` (`id`);

--
-- Contraintes pour la table `game`
--
ALTER TABLE `game`
  ADD CONSTRAINT `game_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `game_ibfk_2` FOREIGN KEY (`result_id`) REFERENCES `result` (`id`) ON DELETE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
