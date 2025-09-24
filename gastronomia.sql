-- phpMyAdmin SQL Dump
-- version 5.2.1deb1+deb12u1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Creato il: Set 14, 2025 alle 16:14
-- Versione del server: 10.11.14-MariaDB-0+deb12u2
-- Versione PHP: 8.2.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `nbolzon`
--

-- --------------------------------------------------------

--
-- Struttura della tabella `degustazioni`
--

CREATE TABLE `degustazioni` (
  `id` int(11) NOT NULL,
  `id_prodotto` int(11) NOT NULL,
  `descrizione` text NOT NULL,
  `disponibilita_persone` int(11) NOT NULL,
  `data_inizio` date NOT NULL,
  `data_fine` date NOT NULL,
  `prezzo` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `degustazioni`
--

INSERT INTO `degustazioni` (`id`, `id_prodotto`, `descrizione`, `disponibilita_persone`, `data_inizio`, `data_fine`, `prezzo`) VALUES
(1, 8, 'Lasagna alla Bolognese in degustazione: un assaggio della tradizione emiliana con sfoglia fresca e ragù ricco di sapore. Un piatto che rappresenta la convivialità e il gusto autentico della nostra cucina. Degustazione completa con bevanda inclusa.', 10, '2025-09-27', '2025-10-27', 18.00),
(2, 15, 'Scopri la delicatezza delle Scaloppine al Limone in versione degustazione: carne tenera con un tocco di freschezza agrumata, perfetta per chi ama i sapori semplici e raffinati. Comprende servizio al tavolo e calice di vino.', 3, '2025-09-04', '2025-10-04', 20.00),
(3, 28, 'Un dolce momento con il nostro Tiramis&ugrave;: crema soffice al mascarpone, savoiardi e caffè per una degustazione che chiude in dolcezza la tua esperienza da noi. Bevanda calda o digestivo inclusi.', 9, '2025-08-12', '2025-09-12', 15.00),
(4, 2, 'Tagliere di Salumi in degustazione: un assaggio delle nostre migliori selezioni di salumi nostrani accompagnati da pane fresco. Un incontro tra tradizione e convivialità. Servizio e bevanda inclusi.', 0, '2025-09-10', '2025-10-10', 14.00),
(5, 9, 'Risotto ai Funghi: una degustazione dedicata al gusto autentico dei porcini freschi, servito in porzioni assaggio per apprezzarne cremosità e intensità. Degustazione completa con calice di vino.', 4, '2025-09-15', '2025-10-15', 18.00),
(6, 18, 'Arrosto di Tacchino in degustazione: fettine cotte al forno con erbe aromatiche, leggere ma ricche di sapore. Ideale per chi cerca equilibrio e tradizione, con servizio e bevanda inclusi.', 2, '2025-08-30', '2025-09-30', 20.00),
(7, 29, 'Panna Cotta con frutti di bosco: una degustazione dedicata a chi ama i dolci freschi e delicati, con la possibilità di scoprire abbinamenti sorprendenti. Comprende bevanda calda o fresca.', 0, '2025-07-18', '2025-08-18', 12.00),
(9, 12, 'Un incontro con uno dei capisaldi della cucina romana, preparato secondo la tradizione autentica. Spaghetti al dente avvolti da una crema vellutata di uova e Pecorino Romano, arricchiti dall’intenso profumo e dalla croccantezza del guanciale. Un equilibrio perfetto tra sapidità e cremosit&agrave;, che esalta la semplicit&agrave; degli ingredienti trasformandoli in un’esperienza indimenticabile.', 10, '2025-09-17', '2025-10-17', 20.50);

-- --------------------------------------------------------

--
-- Struttura della tabella `ingredienti`
--

CREATE TABLE `ingredienti` (
  `nome` varchar(100) NOT NULL,
  `isCeliaco` tinyint(1) NOT NULL,
  `isVegano` tinyint(1) NOT NULL,
  `isVegetariano` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `ingredienti`
--

INSERT INTO `ingredienti` (`nome`, `isCeliaco`, `isVegano`, `isVegetariano`) VALUES
('Aceto', 1, 1, 1),
('Aceto balsamico', 1, 1, 1),
('Aglio', 1, 1, 1),
('Asparagi', 1, 1, 1),
('Basilico', 1, 1, 1),
('Besciamella', 0, 0, 1),
('Brodo vegetale', 1, 1, 1),
('Burro', 1, 0, 1),
('Cacao amaro in polvere', 1, 1, 1),
('Caffè espresso', 1, 1, 1),
('Calamari', 1, 0, 0),
('Canditi misti', 1, 0, 1),
('Cannella in polvere', 1, 1, 1),
('Carne di vitello', 1, 0, 0),
('Carne macinata mista', 1, 0, 0),
('Carote', 1, 1, 1),
('Ceci', 1, 1, 1),
('Cetrioli', 1, 1, 1),
('Cioccolato fondente', 1, 0, 1),
('Cipolle', 1, 1, 1),
('Confettura di albicocca', 1, 1, 1),
('Crema pasticcera', 0, 0, 1),
('Crespelle', 0, 0, 1),
('Erbe aromatiche miste', 1, 1, 1),
('Fagiolini', 1, 1, 1),
('Farina 00', 0, 1, 1),
('Farro', 0, 1, 1),
('Fettine di tacchino', 1, 0, 0),
('Fettine di vitello', 1, 0, 0),
('Filetto di baccalà', 1, 0, 0),
('Finocchio', 1, 1, 1),
('Formaggio spalmabile', 1, 0, 1),
('Frolla artigianale', 0, 0, 1),
('Frutti di bosco misti', 1, 1, 1),
('Funghi porcini', 1, 1, 1),
('Gamberi', 1, 0, 0),
('Gelatina in fogli', 1, 0, 0),
('Guanciale', 0, 0, 0),
('Latte intero', 1, 0, 1),
('Lattuga', 1, 1, 1),
('Lievito alimentare', 1, 1, 1),
('Limone', 1, 1, 1),
('Lonza di maiale', 1, 0, 0),
('Maionese', 1, 0, 1),
('Mandorle', 1, 1, 1),
('Mascarpone', 1, 0, 1),
('Melanzane', 1, 1, 1),
('Mele', 1, 1, 1),
('Miele', 1, 0, 1),
('Mortadella', 1, 0, 0),
('Mozzarella', 1, 0, 1),
('Noci', 1, 1, 1),
('Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, 1, 1),
('Olive verdi', 1, 1, 1),
('Origano', 1, 1, 1),
('Pan di spagna', 0, 0, 1),
('Pane casereccio', 0, 1, 1),
('Panna fresca', 1, 0, 1),
('Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 1, 0, 0),
('Passata di pomodoro', 1, 1, 1),
('Pasta senza glutine', 1, 1, 1),
('Patata Rossa', 1, 1, 1),
('Patate', 1, 1, 1),
('Patate novelle', 1, 1, 1),
('Pecorino Romano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 1, 0, 0),
('Pepe nero', 1, 1, 1),
('Peperoni', 1, 1, 1),
('Pesto alla genovese', 1, 0, 1),
('Pinoli', 1, 1, 1),
('Piselli', 1, 1, 1),
('Pollo intero', 1, 0, 0),
('Polpo', 1, 0, 0),
('Pomodori', 1, 1, 1),
('Pomodori pelati', 1, 1, 1),
('Pomodoro fresco', 1, 1, 1),
('Prezzemolo', 1, 1, 1),
('Prosciutto cotto', 1, 0, 0),
('Prosciutto crudo', 1, 0, 0),
('Ragù di carne', 1, 0, 0),
('Ricotta', 1, 0, 1),
('Riso Carnaroli', 1, 1, 1),
('Rosmarino', 1, 1, 1),
('Rucola', 1, 1, 1),
('Salame', 1, 0, 0),
('Sale', 1, 1, 1),
('Sale fino', 1, 1, 1),
('Sale grosso', 1, 1, 1),
('Savoiardi', 0, 0, 1),
('Semi di Sesamo', 1, 1, 1),
('Semola', 0, 1, 1),
('Sfoglia fresca per lasagna', 0, 0, 1),
('Spaghetti', 0, 1, 1),
('Spinaci', 1, 1, 1),
('Succo di Limone', 1, 1, 1),
('Trofie', 0, 1, 1),
('Uova', 1, 0, 1),
('Vaniglia', 1, 1, 1),
('Zenzero', 1, 1, 1),
('Zucchero', 1, 1, 1),
('Zucchine', 1, 1, 1);

-- --------------------------------------------------------

--
-- Struttura della tabella `preferiti`
--

CREATE TABLE `preferiti` (
  `id_utente` int(11) NOT NULL,
  `id_prodotto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `preferiti`
--

INSERT INTO `preferiti` (`id_utente`, `id_prodotto`) VALUES
(1, 1),
(1, 4),
(1, 7),
(1, 8),
(2, 2),
(2, 5),
(2, 8),
(2, 15),
(3, 3),
(3, 6),
(3, 9),
(3, 12),
(4, 6),
(4, 11),
(4, 12),
(4, 38),
(5, 6),
(5, 16),
(5, 22),
(5, 23),
(5, 28),
(6, 17),
(8, 4),
(9, 1),
(9, 31);

-- --------------------------------------------------------

--
-- Struttura della tabella `prenotazioni`
--

CREATE TABLE `prenotazioni` (
  `id` int(11) NOT NULL,
  `id_utente` int(11) NOT NULL,
  `id_prodotto` int(11) NOT NULL,
  `quantita` int(11) NOT NULL,
  `data_ritiro` date NOT NULL,
  `data_prenotazione` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `prenotazioni`
--

INSERT INTO `prenotazioni` (`id`, `id_utente`, `id_prodotto`, `quantita`, `data_ritiro`, `data_prenotazione`) VALUES
(1, 1, 8, 2, '2025-09-20', '2025-09-01'),
(2, 2, 15, 1, '2025-09-20', '2025-09-05'),
(3, 3, 12, 1, '2025-09-20', '2025-09-03'),
(4, 1, 1, 2, '2025-09-20', '2025-08-15'),
(5, 2, 2, 3, '2025-09-20', '2025-08-20'),
(6, 3, 3, 1, '2025-09-20', '2025-08-18'),
(7, 1, 4, 2, '2025-09-20', '2025-07-10'),
(8, 2, 5, 1, '2025-09-20', '2025-07-15'),
(9, 3, 6, 1, '2025-09-20', '2025-07-12'),
(10, 4, 12, 6, '2025-09-23', '2025-09-14'),
(11, 4, 28, 2, '2025-09-26', '2025-09-14'),
(12, 1, 12, 2, '2025-09-22', '2025-09-14'),
(13, 5, 22, 6, '2025-09-26', '2025-09-14'),
(14, 6, 17, 8, '2025-09-20', '2025-09-14'),
(15, 6, 38, 3, '2025-09-28', '2025-09-14'),
(18, 4, 33, 3, '2025-09-26', '2025-09-14');

-- --------------------------------------------------------

--
-- Struttura della tabella `prenotazioni_degustazioni`
--

CREATE TABLE `prenotazioni_degustazioni` (
  `id` int(11) NOT NULL,
  `id_degustazione` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `numero_persone` int(11) NOT NULL,
  `data_prenotazione` date NOT NULL,
  `data_scelta` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `prenotazioni_degustazioni`
--

INSERT INTO `prenotazioni_degustazioni` (`id`, `id_degustazione`, `id_cliente`, `numero_persone`, `data_prenotazione`, `data_scelta`) VALUES
(1, 2, 1, 2, '2025-08-20', '2025-09-20'),
(2, 1, 2, 4, '2025-08-29', '2025-09-18'),
(3, 2, 3, 1, '2025-08-18', '2025-09-15'),
(4, 3, 1, 2, '2025-08-17', '2025-09-16'),
(5, 4, 2, 4, '2025-08-26', '2025-09-25'),
(6, 5, 3, 1, '2025-08-15', '2025-09-13'),
(7, 7, 1, 2, '2025-08-12', '2025-09-11'),
(8, 6, 2, 4, '2025-08-21', '2025-09-21'),
(9, 4, 3, 1, '2025-08-11', '2025-09-09'),
(11, 2, 6, 1, '2025-09-14', '2025-09-30'),
(12, 2, 4, 2, '2025-09-14', '2025-09-30');

-- --------------------------------------------------------

--
-- Struttura della tabella `prodotti`
--

CREATE TABLE `prodotti` (
  `id` int(11) NOT NULL,
  `nome` varchar(50) NOT NULL,
  `categoria` enum('antipasto','primo','secondo','contorno','dolce') NOT NULL,
  `unita` enum('porzione','vaschetta','kg','pezzo') NOT NULL,
  `min_prenotabile` smallint(6) NOT NULL CHECK (`min_prenotabile` > 0),
  `max_prenotabile` smallint(6) NOT NULL CHECK (`max_prenotabile` > `min_prenotabile`),
  `descrizione` text NOT NULL,
  `prezzo` decimal(10,2) NOT NULL,
  `isDisponibile` tinyint(1) NOT NULL,
  `url_immagine` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `prodotti`
--

INSERT INTO `prodotti` (`id`, `nome`, `categoria`, `unita`, `min_prenotabile`, `max_prenotabile`, `descrizione`, `prezzo`, `isDisponibile`, `url_immagine`) VALUES
(1, 'Bruschetta Classica', 'antipasto', 'pezzo', 1, 10, 'Pane casereccio con pomodoro fresco, basilico e olio EVO', 2.50, 1, 'assets/img/prodotti/bruschetta.webp'),
(2, 'Tagliere Salumi', 'antipasto', 'porzione', 1, 5, 'Selezione di salumi nostrani con pane fresco', 8.00, 1, 'assets/img/prodotti/tagliere_salumi.webp'),
(3, 'Insalata di Mare', 'antipasto', 'porzione', 1, 5, 'Gamberi, polpo e calamari conditi con limone e prezzemolo', 9.50, 1, 'assets/img/prodotti/insalata_mare.webp'),
(4, 'Olive Ascolane', 'antipasto', 'pezzo', 3, 20, 'Olive verdi ripiene di carne e fritte dorate', 0.30, 1, 'assets/img/prodotti/olive_ascolane.webp'),
(5, 'Parmigiana Mignon', 'antipasto', 'vaschetta', 1, 5, 'Vaschetta con mini porzioni di parmigiana di melanzane', 4.50, 0, 'assets/img/prodotti/parmigiana.webp'),
(6, 'Frittata di Zucchine', 'antipasto', 'pezzo', 1, 8, 'Frittata morbida alle zucchine fresche', 3.00, 1, 'assets/img/prodotti/frittata_zucchine.webp'),
(7, 'Insalata Russa', 'antipasto', 'kg', 1, 5, 'Insalata russa classica, prezzo al kg', 12.90, 1, 'assets/img/prodotti/insalata_russa.webp'),
(8, 'Lasagna alla Bolognese', 'primo', 'porzione', 1, 6, 'Sfoglia fresca con ragù di carne, besciamella e parmigiano', 7.50, 1, 'assets/img/prodotti/lasagna.webp'),
(9, 'Risotto ai Funghi', 'primo', 'porzione', 1, 6, 'Riso carnaroli con funghi porcini freschi', 8.00, 1, 'assets/img/prodotti/risotto_funghi.webp'),
(10, 'Trofie al Pesto', 'primo', 'porzione', 1, 6, 'Pasta fresca con pesto genovese e patate', 7.00, 1, 'assets/img/prodotti/trofie_pesto.webp'),
(11, 'Canneloni Ricotta e Spinaci', 'primo', 'porzione', 1, 6, 'Crespelle ripiene di ricotta fresca e spinaci', 7.50, 0, 'assets/img/prodotti/cannelloni.webp'),
(12, 'Spaghetti Carbonara', 'primo', 'porzione', 1, 6, 'Pasta con guanciale, uova e pecorino romano', 6.50, 1, 'assets/img/prodotti/carbonara.webp'),
(13, 'Gnocchi alla Sorrentina', 'primo', 'porzione', 1, 6, 'Gnocchi al forno con pomodoro e mozzarella', 7.00, 1, 'assets/img/prodotti/gnocchi_sorrentina.webp'),
(14, 'Pollo Arrosto', 'secondo', 'pezzo', 1, 4, 'Pollo intero arrosto con erbe aromatiche', 12.00, 1, 'assets/img/prodotti/pollo_arrosto.webp'),
(15, 'Scaloppine al Limone', 'secondo', 'porzione', 1, 6, 'Fettine di vitello al limone', 9.00, 1, 'assets/img/prodotti/scaloppine.webp'),
(16, 'Baccalà alla Vicentina', 'secondo', 'porzione', 1, 6, 'Filetto di baccalà stufato con cipolle e latte', 11.00, 0, 'assets/img/prodotti/baccala.webp'),
(17, 'Involtini di Carne', 'secondo', 'pezzo', 1, 8, 'Carne di vitello ripiena e cotta al forno', 4.00, 1, 'assets/img/prodotti/involtini.webp'),
(18, 'Arrosto di Tacchino', 'secondo', 'porzione', 1, 6, 'Fettine di tacchino al forno con erbe aromatiche', 8.50, 1, 'assets/img/prodotti/arrosto_tacchino.webp'),
(19, 'Polpette al Sugo', 'secondo', 'pezzo', 2, 12, 'Polpette di carne in salsa di pomodoro', 1.50, 1, 'assets/img/prodotti/polpette.webp'),
(20, 'Arrosto di Maiale', 'secondo', 'kg', 1, 5, 'Arrosto di maiale cotto lentamente, prezzo al kg', 24.00, 1, 'assets/img/prodotti/arrosto_maiale.webp'),
(21, 'Patate al Forno', 'contorno', 'porzione', 1, 6, 'Patate al forno croccanti con rosmarino', 4.00, 1, 'assets/img/prodotti/patate_forno.webp'),
(22, 'Verdure Grigliate', 'contorno', 'porzione', 1, 6, 'Misto di zucchine, melanzane, pomodori, asparagi e peperoni grigliati', 4.50, 1, 'assets/img/prodotti/verdure_grigliate.webp'),
(23, 'Insalata Mista', 'contorno', 'porzione', 1, 6, 'Insalata fresca con pomodori, cetrioli e lattuga', 3.50, 1, 'assets/img/prodotti/insalata.webp'),
(24, 'Spinaci al Burro', 'contorno', 'porzione', 1, 6, 'Spinaci freschi saltati al burro', 3.50, 1, 'assets/img/prodotti/spinaci.webp'),
(25, 'Caponata Siciliana', 'contorno', 'porzione', 1, 6, 'Melanzane, peperoni e cipolle in agrodolce', 5.00, 1, 'assets/img/prodotti/caponata.webp'),
(26, 'Zucchine Trifolate', 'contorno', 'porzione', 1, 6, 'Zucchine saltate in padella con aglio e prezzemolo', 4.00, 0, 'assets/img/prodotti/zucchine.webp'),
(27, 'Insalata di Farro', 'contorno', 'kg', 1, 4, 'Insalata di farro con verdure di stagione', 15.00, 1, 'assets/img/prodotti/insalata_farro.webp'),
(28, 'Tiramis&ugrave;', 'dolce', 'porzione', 1, 6, 'Classico dolce al cucchiaio con savoiardi, caffè e mascarpone', 4.50, 1, 'assets/img/prodotti/tiramisu.webp'),
(29, 'Panna Cotta', 'dolce', 'porzione', 1, 6, 'Panna cotta con topping di frutti di bosco', 4.00, 1, 'assets/img/prodotti/pannacotta.webp'),
(30, 'Cassata Siciliana', 'dolce', 'porzione', 1, 6, 'Dolce tipico con ricotta, pan di spagna e canditi', 5.00, 0, 'assets/img/prodotti/cassata.webp'),
(31, 'Crostata alla Marmellata', 'dolce', 'pezzo', 1, 8, 'Frolla con confettura di albicocca', 3.00, 1, 'assets/img/prodotti/crostata.webp'),
(32, 'Bign&egrave; alla Crema', 'dolce', 'pezzo', 2, 12, 'Pasta <span lang=\"fr\">choux</span> ripiena di crema pasticcera', 1.50, 1, 'assets/img/prodotti/bigne.webp'),
(33, 'Biscotti Artigianali', 'dolce', 'kg', 1, 3, 'Selezione di biscotti di frolla artigianali', 18.00, 1, 'assets/img/prodotti/biscotti.webp'),
(34, '<span lang=\"en\">Cheesecake</span>', 'dolce', 'porzione', 1, 6, '<span lang=\"en\">Cheesecake</span> con topping ai frutti rossi', 4.50, 1, 'assets/img/prodotti/cheesecake.webp'),
(35, 'Pasta al Pesto', 'primo', 'porzione', 1, 6, 'Pasta senza glutine con pesto genovese e patate', 8.00, 1, 'assets/img/prodotti/pasta_pesto.webp'),
(36, 'Frittata di Patate', 'secondo', 'pezzo', 1, 6, 'Frittata morbida con patate e cipolle', 4.50, 1, 'assets/img/prodotti/frittata_patate.webp'),
(37, 'Polpette di Ceci', 'secondo', 'pezzo', 2, 12, 'Polpette vegane a base di ceci e verdure con salsa di pomodoro', 1.50, 1, 'assets/img/prodotti/polpette_ceci.webp'),
(38, 'Biscotti alle Mandorle', 'dolce', 'kg', 1, 3, 'Biscotti artigianali alle mandorle senza ingredienti di origine animale', 20.00, 1, 'assets/img/prodotti/biscotti_mandorle.webp');

-- --------------------------------------------------------

--
-- Struttura della tabella `prodotto_ingredienti`
--

CREATE TABLE `prodotto_ingredienti` (
  `id_prodotto` int(11) NOT NULL,
  `ingrediente` varchar(100) NOT NULL,
  `quanto_basta` tinyint(1) NOT NULL,
  `quantita` smallint(6) DEFAULT NULL CHECK (`quantita` > 0),
  `unita_misura` enum('g','ml','num_el') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `prodotto_ingredienti`
--

INSERT INTO `prodotto_ingredienti` (`id_prodotto`, `ingrediente`, `quanto_basta`, `quantita`, `unita_misura`) VALUES
(1, 'Aglio', 0, 1, 'num_el'),
(1, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(1, 'Origano', 0, 10, 'g'),
(1, 'Pane casereccio', 0, 250, 'g'),
(1, 'Pomodori', 0, 300, 'g'),
(1, 'Sale', 1, NULL, NULL),
(2, 'Aceto balsamico', 1, NULL, NULL),
(2, 'Mortadella', 0, 100, 'g'),
(2, 'Olive verdi', 0, 50, 'g'),
(2, 'Pane casereccio', 0, 200, 'g'),
(2, 'Prosciutto cotto', 0, 100, 'g'),
(2, 'Prosciutto crudo', 0, 100, 'g'),
(2, 'Rucola', 1, NULL, NULL),
(2, 'Salame', 0, 100, 'g'),
(3, 'Calamari', 0, 150, 'g'),
(3, 'Gamberi', 0, 150, 'g'),
(3, 'Limone', 1, NULL, NULL),
(3, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(3, 'Polpo', 0, 150, 'g'),
(3, 'Prezzemolo', 1, NULL, NULL),
(3, 'Sale fino', 1, NULL, NULL),
(4, 'Carne macinata mista', 0, 100, 'g'),
(4, 'Farina 00', 0, 50, 'g'),
(4, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(4, 'Olive verdi', 0, 150, 'g'),
(4, 'Pane casereccio', 0, 50, 'g'),
(4, 'Pepe nero', 1, NULL, NULL),
(4, 'Sale fino', 1, NULL, NULL),
(4, 'Uova', 0, 1, 'num_el'),
(5, 'Basilico', 1, NULL, NULL),
(5, 'Melanzane', 0, 300, 'g'),
(5, 'Mozzarella', 0, 150, 'g'),
(5, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(5, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 50, 'g'),
(5, 'Passata di pomodoro', 0, 200, 'g'),
(5, 'Sale fino', 1, NULL, NULL),
(6, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(6, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(6, 'Pepe nero', 1, NULL, NULL),
(6, 'Sale fino', 1, NULL, NULL),
(6, 'Uova', 0, 3, 'num_el'),
(6, 'Zucchine', 0, 200, 'g'),
(7, 'Carote', 0, 100, 'g'),
(7, 'Maionese', 0, 150, 'g'),
(7, 'Patate', 0, 200, 'g'),
(7, 'Pepe nero', 1, NULL, NULL),
(7, 'Piselli', 0, 100, 'g'),
(7, 'Sale fino', 1, NULL, NULL),
(8, 'Besciamella', 0, 100, 'g'),
(8, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(8, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 50, 'g'),
(8, 'Pepe nero', 1, NULL, NULL),
(8, 'Ragù di carne', 0, 150, 'g'),
(8, 'Sale fino', 1, NULL, NULL),
(8, 'Sfoglia fresca per lasagna', 0, 200, 'g'),
(9, 'Aglio', 0, 1, 'num_el'),
(9, 'Brodo vegetale', 0, 500, 'ml'),
(9, 'Burro', 0, 20, 'g'),
(9, 'Funghi porcini', 0, 100, 'g'),
(9, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(9, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(9, 'Prezzemolo', 1, NULL, NULL),
(9, 'Riso Carnaroli', 0, 180, 'g'),
(9, 'Sale fino', 1, NULL, NULL),
(10, 'Fagiolini', 0, 100, 'g'),
(10, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(10, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(10, 'Patate', 0, 100, 'g'),
(10, 'Pesto alla genovese', 0, 100, 'g'),
(10, 'Sale fino', 1, NULL, NULL),
(10, 'Trofie', 0, 180, 'g'),
(11, 'Aglio', 0, 1, 'num_el'),
(11, 'Basilico', 1, NULL, NULL),
(11, 'Crespelle', 0, 200, 'g'),
(11, 'Mozzarella', 0, 100, 'g'),
(11, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(11, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 50, 'g'),
(11, 'Passata di pomodoro', 0, 200, 'g'),
(11, 'Ricotta', 0, 150, 'g'),
(11, 'Sale fino', 1, NULL, NULL),
(11, 'Spinaci', 0, 100, 'g'),
(12, 'Guanciale', 0, 100, 'g'),
(12, 'Pecorino Romano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 50, 'g'),
(12, 'Pepe nero', 1, NULL, NULL),
(12, 'Sale fino', 1, NULL, NULL),
(12, 'Spaghetti', 0, 180, 'g'),
(12, 'Uova', 0, 2, 'num_el'),
(13, 'Aglio', 0, 1, 'num_el'),
(13, 'Basilico', 0, 6, 'num_el'),
(13, 'Farina 00', 0, 300, 'g'),
(13, 'Mozzarella', 0, 250, 'g'),
(13, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(13, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 70, 'g'),
(13, 'Passata di pomodoro', 0, 600, 'g'),
(13, 'Patata Rossa', 0, 3000, 'g'),
(13, 'Sale fino', 1, NULL, NULL),
(13, 'Semola', 1, NULL, NULL),
(13, 'Uova', 0, 1, 'num_el'),
(14, 'Erbe aromatiche miste', 1, NULL, NULL),
(14, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(14, 'Pepe nero', 1, NULL, NULL),
(14, 'Pollo intero', 0, 1200, 'g'),
(14, 'Sale grosso', 1, NULL, NULL),
(15, 'Burro', 0, 20, 'g'),
(15, 'Fettine di vitello', 0, 150, 'g'),
(15, 'Limone', 1, NULL, NULL),
(15, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(15, 'Pepe nero', 1, NULL, NULL),
(15, 'Prezzemolo', 1, NULL, NULL),
(15, 'Sale fino', 1, NULL, NULL),
(16, 'Cipolle', 0, 100, 'g'),
(16, 'Filetto di baccalà', 0, 200, 'g'),
(16, 'Latte intero', 0, 200, 'ml'),
(16, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(16, 'Pepe nero', 1, NULL, NULL),
(16, 'Prezzemolo', 1, NULL, NULL),
(16, 'Sale fino', 1, NULL, NULL),
(17, 'Carne di vitello', 0, 150, 'g'),
(17, 'Farina 00', 0, 50, 'g'),
(17, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(17, 'Pane casereccio', 0, 50, 'g'),
(17, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(17, 'Pepe nero', 1, NULL, NULL),
(17, 'Prosciutto crudo', 0, 50, 'g'),
(17, 'Sale fino', 1, NULL, NULL),
(17, 'Uova', 0, 1, 'num_el'),
(18, 'Erbe aromatiche miste', 1, NULL, NULL),
(18, 'Fettine di tacchino', 0, 150, 'g'),
(18, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(18, 'Pepe nero', 1, NULL, NULL),
(18, 'Sale grosso', 1, NULL, NULL),
(19, 'Aglio', 0, 1, 'num_el'),
(19, 'Basilico', 1, NULL, NULL),
(19, 'Carne macinata mista', 0, 100, 'g'),
(19, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(19, 'Pane casereccio', 0, 50, 'g'),
(19, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(19, 'Passata di pomodoro', 0, 200, 'g'),
(19, 'Pepe nero', 1, NULL, NULL),
(19, 'Sale fino', 1, NULL, NULL),
(19, 'Uova', 0, 1, 'num_el'),
(20, 'Erbe aromatiche miste', 1, NULL, NULL),
(20, 'Lonza di maiale', 0, 1000, 'g'),
(20, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(20, 'Pepe nero', 1, NULL, NULL),
(20, 'Sale grosso', 1, NULL, NULL),
(21, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(21, 'Patate novelle', 0, 300, 'g'),
(21, 'Pepe nero', 1, NULL, NULL),
(21, 'Rosmarino', 1, NULL, NULL),
(21, 'Sale grosso', 1, NULL, NULL),
(22, 'Asparagi', 0, 100, 'g'),
(22, 'Melanzane', 0, 100, 'g'),
(22, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(22, 'Pepe nero', 1, NULL, NULL),
(22, 'Peperoni', 0, 100, 'g'),
(22, 'Pomodori', 0, 100, 'g'),
(22, 'Sale fino', 1, NULL, NULL),
(22, 'Zucchine', 0, 100, 'g'),
(23, 'Finocchio', 0, 1, 'num_el'),
(23, 'Mele', 0, 2, 'num_el'),
(23, 'Noci', 0, 8, 'num_el'),
(23, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(23, 'Pepe nero', 1, NULL, NULL),
(23, 'Sale fino', 1, NULL, NULL),
(23, 'Semi di Sesamo', 0, 30, 'g'),
(23, 'Succo di limone', 1, NULL, NULL),
(24, 'Aglio', 0, 1, 'num_el'),
(24, 'Burro', 0, 20, 'g'),
(24, 'Pepe nero', 1, NULL, NULL),
(24, 'Sale fino', 1, NULL, NULL),
(24, 'Spinaci', 0, 200, 'g'),
(25, 'Aceto', 0, 50, 'ml'),
(25, 'Cipolle', 0, 100, 'g'),
(25, 'Melanzane', 0, 200, 'g'),
(25, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(25, 'Pepe nero', 1, NULL, NULL),
(25, 'Peperoni', 0, 100, 'g'),
(25, 'Sale fino', 1, NULL, NULL),
(25, 'Zucchero', 0, 20, 'g'),
(26, 'Aglio', 0, 1, 'num_el'),
(26, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(26, 'Pepe nero', 1, NULL, NULL),
(26, 'Prezzemolo', 1, NULL, NULL),
(26, 'Sale fino', 1, NULL, NULL),
(26, 'Zucchine', 0, 200, 'g'),
(27, 'Cetrioli', 0, 100, 'g'),
(27, 'Farro', 0, 200, 'g'),
(27, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(27, 'Pepe nero', 1, NULL, NULL),
(27, 'Peperoni', 0, 100, 'g'),
(27, 'Pomodori', 0, 100, 'g'),
(27, 'Sale fino', 1, NULL, NULL),
(27, 'Succo di limone', 1, NULL, NULL),
(28, 'Cacao amaro in polvere', 1, NULL, NULL),
(28, 'Caffè espresso', 0, 100, 'ml'),
(28, 'Mascarpone', 0, 150, 'g'),
(28, 'Savoiardi', 0, 100, 'g'),
(28, 'Uova', 0, 2, 'num_el'),
(28, 'Zucchero', 0, 50, 'g'),
(29, 'Frutti di bosco misti', 0, 100, 'g'),
(29, 'Gelatina in fogli', 0, 5, 'g'),
(29, 'Panna fresca', 0, 200, 'ml'),
(29, 'Vaniglia', 1, NULL, NULL),
(29, 'Zucchero', 0, 50, 'g'),
(30, 'Canditi misti', 0, 50, 'g'),
(30, 'Cioccolato fondente', 0, 50, 'g'),
(30, 'Pan di spagna', 0, 150, 'g'),
(30, 'Ricotta', 0, 200, 'g'),
(30, 'Vaniglia', 1, NULL, NULL),
(30, 'Zucchero', 0, 100, 'g'),
(31, 'Burro', 0, 50, 'g'),
(31, 'Confettura di albicocca', 0, 100, 'g'),
(31, 'Frolla artigianale', 0, 200, 'g'),
(31, 'Uova', 0, 1, 'num_el'),
(31, 'Zucchero', 0, 50, 'g'),
(32, 'Burro', 0, 30, 'g'),
(32, 'Crema pasticcera', 0, 150, 'g'),
(32, 'Frolla artigianale', 0, 100, 'g'),
(32, 'Uova', 0, 1, 'num_el'),
(32, 'Zucchero', 0, 20, 'g'),
(33, 'Burro', 0, 100, 'g'),
(33, 'Frolla artigianale', 0, 300, 'g'),
(33, 'Uova', 0, 1, 'num_el'),
(33, 'Vaniglia', 1, NULL, NULL),
(33, 'Zucchero', 0, 100, 'g'),
(34, 'Burro', 0, 50, 'g'),
(34, 'Formaggio spalmabile', 0, 200, 'g'),
(34, 'Frolla artigianale', 0, 300, 'g'),
(34, 'Frutti di bosco misti', 0, 100, 'g'),
(34, 'Panna fresca', 0, 100, 'ml'),
(34, 'Uova', 0, 2, 'num_el'),
(34, 'Vaniglia', 1, NULL, NULL),
(34, 'Zucchero', 0, 100, 'g'),
(35, 'Fagiolini', 0, 100, 'g'),
(35, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(35, 'Parmiggiano Reggiano <abbr title=\"Denominazione di Origine Protetta\">DOP</abbr>', 0, 30, 'g'),
(35, 'Pasta senza glutine', 0, 180, 'g'),
(35, 'Patate', 0, 100, 'g'),
(35, 'Pesto alla genovese', 0, 100, 'g'),
(35, 'Sale fino', 1, NULL, NULL),
(36, 'Cipolle', 0, 50, 'g'),
(36, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(36, 'Patate', 0, 200, 'g'),
(36, 'Pepe nero', 1, NULL, NULL),
(36, 'Sale fino', 1, NULL, NULL),
(36, 'Uova', 0, 3, 'num_el'),
(37, 'Carote', 0, 50, 'g'),
(37, 'Ceci', 0, 150, 'g'),
(37, 'Cipolle', 0, 50, 'g'),
(37, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 1, NULL, NULL),
(37, 'Pane casereccio', 0, 50, 'g'),
(37, 'Passata di pomodoro', 0, 150, 'g'),
(37, 'Pepe nero', 1, NULL, NULL),
(37, 'Prezzemolo', 1, NULL, NULL),
(37, 'Sale fino', 1, NULL, NULL),
(38, 'Farina 00', 0, 300, 'g'),
(38, 'Mandorle', 0, 100, 'g'),
(38, 'Olio <abbr title=\"Extra Vergine di Oliva\">EVO</abbr>', 0, 50, 'ml'),
(38, 'Vaniglia', 1, NULL, NULL),
(38, 'Zucchero', 0, 100, 'g');

-- --------------------------------------------------------

--
-- Struttura della tabella `suggerimenti`
--

CREATE TABLE `suggerimenti` (
  `id_suggerimento` int(11) NOT NULL,
  `id_utente` int(11) DEFAULT NULL,
  `data_inserimento` date NOT NULL,
  `suggerimento` text NOT NULL CHECK (char_length(`suggerimento`) between 30 and 300)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `suggerimenti`
--

INSERT INTO `suggerimenti` (`id_suggerimento`, `id_utente`, `data_inserimento`, `suggerimento`) VALUES
(1, NULL, '2025-08-31', 'Sarebbe utile inserire un menù digitale aggiornato quotidianamente con foto dei piatti disponibili.'),
(2, 1, '2025-08-31', 'Sarebbe interessante aggiungere una funzione carrello online per facilitare gli ordini e renderli più veloci.'),
(3, NULL, '2025-09-05', 'Ottima scelta di salumi e formaggi, sarebbe utile indicare meglio la provenienza.'),
(4, NULL, '2025-07-22', 'Prezzi nella media, ma proporrei offerte o menù combinati per il pranzo.'),
(5, 3, '2025-09-03', 'Ottima varietà di piatti pronti, ma aggiungerei più opzioni vegetariane e vegane'),
(6, 2, '2025-08-16', 'Servizio cordiale e veloce, ma migliorerei l’esposizione dei prodotti al banco.'),
(7, 4, '2025-09-14', 'Il sito di questa gastronomia è ben fatto! Accessibile a molte categorie di utenti!');

-- --------------------------------------------------------

--
-- Struttura della tabella `utenti`
--

CREATE TABLE `utenti` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `username` varchar(16) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nome` varchar(15) NOT NULL,
  `cognome` varchar(15) NOT NULL,
  `data_nascita` date NOT NULL,
  `data_iscrizione` timestamp NOT NULL DEFAULT current_timestamp(),
  `url_immagine` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `utenti`
--

INSERT INTO `utenti` (`id`, `email`, `username`, `password`, `nome`, `cognome`, `data_nascita`, `data_iscrizione`, `url_immagine`) VALUES
(1, 'user@user.com', 'user', '04f8996da763b7a969b1028ee3007569eaf3a635486ddab211d512c85b9df8fb', 'User', 'User', '2000-01-01', '2025-01-31 23:00:00', NULL),
(2, 'Licu@lica.com', 'Lica04', '1bed7160e8125ec75d6fd2abcaa165f0266e4dbea81e42725006967aec0eb5d7', 'Angy', 'Licola', '2004-12-10', '2024-12-31 23:00:00', NULL),
(3, 'gabry@magno.it', 'Gabry', 'e790a542941d6263f18a53159c106a135cf908e8159732f10a7fd7553ab61294', 'Gabriele', 'Magnoni', '2001-12-06', '2024-12-30 23:00:00', 'assets/img/users_logos/3.webp'),
(4, 'nicolo@bolzon.com', 'nicolobolzon', '4d7622b2e92286d3c755312bcfaa4f5059cd21d11d363ac09b23b4ff0a1a5bd1', 'Nicolò', 'Bolzon', '2003-04-24', '2025-09-14 14:12:29', 'assets/img/users_logos/4.webp'),
(5, 'mariorossi@gmail.com', 'andrearossi', 'a78181d2702b290697bac1b6efa85173c9bf8107fb39b51bc177703a09c4b72a', 'Andrea', 'Rossi', '1975-09-15', '2025-09-14 14:54:38', 'assets/img/users_logos/5.webp'),
(6, 'damianolongato@gmail.com', 'damianolongato', '8228d853846024cdf4917efe88fa9adec9e72bdd4a3e116062e8ae7c019a4071', 'Damiano', 'Longato', '2007-02-19', '2025-09-14 14:58:36', 'assets/img/users_logos/6.webp'),
(8, 'amalgeri@gmail.com', 'ariannamalgeri', '89798cc3de32e8194c5e29839781bec91508e3f32b6dce2856a82154d50f7c8b', 'Arianna', 'Malgeri', '2001-02-12', '2025-09-14 15:08:25', 'assets/img/users_logos/8.webp'),
(9, 'susyciv@gmail.com', 'susannaciviero', '4bf0363ddd5b5b795a3ae63f1cd6d7acd89e485a51ef1ef9240cd56a21c766d9', 'Susanna', 'Civiero', '2004-03-04', '2025-09-14 15:57:22', 'assets/img/users_logos/9.webp');

-- --------------------------------------------------------

--
-- Struttura della tabella `valutazioni`
--

CREATE TABLE `valutazioni` (
  `id_utente` int(11) NOT NULL,
  `id_prodotto` int(11) NOT NULL,
  `data` timestamp NOT NULL DEFAULT current_timestamp(),
  `voto` int(11) NOT NULL CHECK (`voto` >= 1 and `voto` <= 5),
  `commento` text NOT NULL CHECK (char_length(`commento`) between 30 and 300)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `valutazioni`
--

INSERT INTO `valutazioni` (`id_utente`, `id_prodotto`, `data`, `voto`, `commento`) VALUES
(1, 2, '2025-09-19 22:00:00', 4, 'Il tagliere di salumi era vario e di buona qualità. Il pane fresco ha fatto la differenza.'),
(1, 8, '2025-09-14 22:00:00', 5, 'La lasagna era deliziosa, con un ragù ricco e saporito. La porzione era abbondante e il servizio eccellente.'),
(1, 12, '2025-09-14 14:51:50', 1, 'Non mi è piaciuta moltissimo questa pasta alla carbonara!'),
(1, 16, '2025-09-14 14:13:04', 3, 'Non mi fa impazzire! Sono sempre stato poco amante del pesce!'),
(1, 17, '2025-09-14 14:13:39', 1, 'Non mi sono piaciuti! Penso di aver avuto un po\' di sfortuna. Carne duretta!'),
(2, 9, '2025-09-17 22:00:00', 5, 'Il risotto ai funghi era eccezionale, con funghi freschi e una consistenza cremosa. Lo consiglio vivamente!'),
(2, 15, '2025-09-09 22:00:00', 4, 'Le scaloppine erano tenere e ben condite, anche se avrei preferito un po\' più di salsa al limone.'),
(3, 12, '2025-09-14 14:50:20', 3, 'Buoni, ma la pasta alla carbonara che fa mia nonna è più buona!'),
(3, 18, '2025-09-21 22:00:00', 3, 'L\'arrosto di tacchino era buono ma un po\' asciutto. Forse un po\' più di salsa avrebbe migliorato il piatto.'),
(3, 28, '2025-09-11 22:00:00', 5, 'Il tiramisù era perfetto: cremoso e con il giusto equilibrio di sapori. Un vero piacere per il palato!'),
(4, 6, '2025-09-14 14:46:54', 5, 'Frittata alle zucchine spaziale! Buonissima!'),
(4, 11, '2025-09-14 15:04:16', 5, 'Questi cannelloni ricotta e spinaci sono fenomenali!'),
(4, 12, '2025-09-14 14:44:31', 5, 'La carbonara è sempre buona! In questa gastronomia la fanno proprio come a Roma!'),
(4, 23, '2025-09-14 14:45:51', 3, 'Buona! Anche se non mi ha fatto molto impazzire!'),
(4, 28, '2025-09-14 14:45:09', 4, 'Tiramisù speciale! Vale la pena provarlo!'),
(4, 32, '2025-09-14 14:46:28', 1, 'Forse meglio pensare ad un dolce differente! La pasta un po\' troppo dura.'),
(4, 33, '2025-09-14 15:06:42', 4, 'Mi sono stati consigliati da un amico. Ora non posso più farne a meno! Ne ordino in continuazione!'),
(4, 36, '2025-09-14 14:48:16', 4, 'Frittata molto buona! Migliorabile, ma buona!'),
(5, 12, '2025-09-14 14:55:35', 4, 'Mi è piaciuta! Non metto 5 stelle perchè migliorabile, ma mi è piaciuta!'),
(5, 16, '2025-09-14 14:57:33', 5, 'Il baccalà è sempre buono! Una cosa da provare subito!'),
(5, 22, '2025-09-14 14:56:19', 5, 'Buonissime queste verdure grigliate! Provatele!'),
(5, 30, '2025-09-14 14:56:56', 1, 'Mi sembra molto chimica dalla foto! Non la proverei!'),
(6, 17, '2025-09-14 14:59:14', 5, 'Involtini di carne molto buoni! Provare per credere!'),
(6, 38, '2025-09-14 14:59:46', 3, 'Buoni questi biscotti alle mandorle! Leggermente migliorabili!'),
(8, 4, '2025-09-14 15:08:53', 5, 'Le olive ascolane sono sempre spaziali!'),
(8, 8, '2025-09-14 15:10:49', 5, 'Lasagne eccezzionali! Superrrrrrr!!!!!'),
(8, 25, '2025-09-14 15:09:59', 1, 'Questa caponata... bah! Sinceramente non mi è piaciuta!'),
(8, 34, '2025-09-14 15:09:37', 1, 'Decisamente migliorabile! Mi aspettavo qualcosa di meglio!'),
(8, 37, '2025-09-14 15:09:18', 5, 'Queste polpette di ceci mi piacciono davvero tanto!'),
(9, 1, '2025-09-14 13:58:50', 5, 'Bruschetta!!! Eccezzionale! Sempre buona! Pomodori dell\'orto!'),
(9, 3, '2025-09-14 13:59:17', 4, 'Buona! Mi è piaciuta! Il pesce abbastanza buono!'),
(9, 20, '2025-09-14 13:58:14', 4, 'Buono! Il costo è accettabile visto il prodotto finale.'),
(9, 27, '2025-09-14 14:01:50', 3, 'Ne ho mangiate troppe durante una gita a Roma! Il mio pancino ne ha risentito!'),
(9, 31, '2025-09-14 13:57:51', 5, 'Buonissima! Come la faceva la mia nonna!');

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `degustazioni`
--
ALTER TABLE `degustazioni`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- Indici per le tabelle `ingredienti`
--
ALTER TABLE `ingredienti`
  ADD PRIMARY KEY (`nome`);

--
-- Indici per le tabelle `preferiti`
--
ALTER TABLE `preferiti`
  ADD PRIMARY KEY (`id_utente`,`id_prodotto`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- Indici per le tabelle `prenotazioni`
--
ALTER TABLE `prenotazioni`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_utente` (`id_utente`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- Indici per le tabelle `prenotazioni_degustazioni`
--
ALTER TABLE `prenotazioni_degustazioni`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_cliente` (`id_cliente`),
  ADD KEY `id_degustazione` (`id_degustazione`);

--
-- Indici per le tabelle `prodotti`
--
ALTER TABLE `prodotti`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nome` (`nome`);

--
-- Indici per le tabelle `prodotto_ingredienti`
--
ALTER TABLE `prodotto_ingredienti`
  ADD PRIMARY KEY (`id_prodotto`,`ingrediente`),
  ADD KEY `ingrediente` (`ingrediente`);

--
-- Indici per le tabelle `suggerimenti`
--
ALTER TABLE `suggerimenti`
  ADD PRIMARY KEY (`id_suggerimento`),
  ADD KEY `id_utente` (`id_utente`);

--
-- Indici per le tabelle `utenti`
--
ALTER TABLE `utenti`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indici per le tabelle `valutazioni`
--
ALTER TABLE `valutazioni`
  ADD PRIMARY KEY (`id_utente`,`id_prodotto`),
  ADD KEY `id_prodotto` (`id_prodotto`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `degustazioni`
--
ALTER TABLE `degustazioni`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT per la tabella `prenotazioni`
--
ALTER TABLE `prenotazioni`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT per la tabella `prenotazioni_degustazioni`
--
ALTER TABLE `prenotazioni_degustazioni`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT per la tabella `prodotti`
--
ALTER TABLE `prodotti`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT per la tabella `suggerimenti`
--
ALTER TABLE `suggerimenti`
  MODIFY `id_suggerimento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT per la tabella `utenti`
--
ALTER TABLE `utenti`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `degustazioni`
--
ALTER TABLE `degustazioni`
  ADD CONSTRAINT `degustazioni_ibfk_1` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `preferiti`
--
ALTER TABLE `preferiti`
  ADD CONSTRAINT `preferiti_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `preferiti_ibfk_2` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `prenotazioni`
--
ALTER TABLE `prenotazioni`
  ADD CONSTRAINT `prenotazioni_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prenotazioni_ibfk_2` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `prenotazioni_degustazioni`
--
ALTER TABLE `prenotazioni_degustazioni`
  ADD CONSTRAINT `prenotazioni_degustazioni_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prenotazioni_degustazioni_ibfk_2` FOREIGN KEY (`id_degustazione`) REFERENCES `degustazioni` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `prodotto_ingredienti`
--
ALTER TABLE `prodotto_ingredienti`
  ADD CONSTRAINT `prodotto_ingredienti_ibfk_1` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `prodotto_ingredienti_ibfk_2` FOREIGN KEY (`ingrediente`) REFERENCES `ingredienti` (`nome`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `suggerimenti`
--
ALTER TABLE `suggerimenti`
  ADD CONSTRAINT `suggerimenti_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Limiti per la tabella `valutazioni`
--
ALTER TABLE `valutazioni`
  ADD CONSTRAINT `valutazioni_ibfk_1` FOREIGN KEY (`id_utente`) REFERENCES `utenti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `valutazioni_ibfk_2` FOREIGN KEY (`id_prodotto`) REFERENCES `prodotti` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
