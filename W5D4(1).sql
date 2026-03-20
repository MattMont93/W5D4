-- ============================================
-- CREAZIONE DEL DATABASE (opzionale)
-- ============================================

CREATE DATABASE IF NOT EXISTS gestionale_ordini;
USE gestionale_ordini;

-- ============================================
-- TABELLA: Clienti
-- ============================================

CREATE TABLE Clienti (
    ID_Cliente INT PRIMARY KEY,
    Nome VARCHAR(50),
    Cognome VARCHAR(50),
    Email VARCHAR(100),
    Numero_Telefono VARCHAR(20),
    Indirizzo VARCHAR(150)
);

-- ============================================
-- TABELLA: Fornitori
-- ============================================

CREATE TABLE Fornitori (
    ID_Fornitore INT PRIMARY KEY,
    Nome VARCHAR(50),
    Cognome VARCHAR(50),
    Area_di_Competenza VARCHAR(100),
    Email VARCHAR(100),
    Numero_Telefono VARCHAR(20)
);

-- ============================================
-- TABELLA: Prodotti
-- ============================================

CREATE TABLE Prodotti (
    ID_Prodotto INT PRIMARY KEY,
    Descrizione VARCHAR(150),
    Categoria VARCHAR(50),
    ID_Fornitore INT,
    Prezzo DECIMAL(10,2),
    FOREIGN KEY (ID_Fornitore) REFERENCES Fornitori(ID_Fornitore)
);

-- ============================================
-- TABELLA: Ordini
-- ============================================

CREATE TABLE Ordini (
    ID_Ordine INT PRIMARY KEY,
    Data DATE,
    ID_Cliente INT,
    FOREIGN KEY (ID_Cliente) REFERENCES Clienti(ID_Cliente)
);

-- ============================================
-- TABELLA: Dettagli_Ordine
-- ============================================

CREATE TABLE Dettagli_Ordine (
    ID_Ordine INT,
    ID_Prodotto INT,
    Sconti DECIMAL(5,2),
    Dettagli_Aggiuntivi VARCHAR(200),
    Quantita INT,
    PRIMARY KEY (ID_Ordine, ID_Prodotto),
    FOREIGN KEY (ID_Ordine) REFERENCES Ordini(ID_Ordine),
    FOREIGN KEY (ID_Prodotto) REFERENCES Prodotti(ID_Prodotto)
);

-- ============================================
-- POPOLAMENTO DELLE TABELLE
-- ============================================

INSERT INTO Clienti VALUES
(1, 'Luca', 'Rossi', 'luca.rossi@example.com', '3456789012', 'Via Roma 12, Milano'),
(2, 'Giulia', 'Bianchi', 'giulia.bianchi@example.com', '3285567890', 'Corso Italia 45, Torino'),
(3, 'Marco', 'Verdi', 'marco.verdi@example.com', '3391122334', 'Via Garibaldi 8, Venezia');

INSERT INTO Fornitori VALUES
(1, 'Paolo', 'Ferrari', 'Elettronica', 'paolo.ferrari@fornitori.com', '3334455667'),
(2, 'Sara', 'Conti', 'Cancelleria', 'sara.conti@fornitori.com', '3209988776');

INSERT INTO Prodotti VALUES
(1, 'Mouse wireless', 'Elettronica', 1, 19.99),
(2, 'Tastiera meccanica', 'Elettronica', 1, 79.90),
(3, 'Quaderno A4', 'Cancelleria', 2, 2.50),
(4, 'Penna blu', 'Cancelleria', 2, 0.80);

INSERT INTO Ordini VALUES
(1, '2024-03-10', 1),
(2, '2024-03-12', 2),
(3, '2024-03-15', 1);

INSERT INTO Dettagli_Ordine VALUES
(1, 1, 0.00, 'Confezione regalo', 1),
(1, 4, 0.10, 'Richiesta consegna rapida', 5),
(2, 2, 0.00, NULL, 1),
(3, 3, 0.05, 'Cliente abituale', 10);

-- ============================================
-- QUERY DI TEST DELLE RELAZIONI
-- ============================================

SELECT 
    Clienti.Nome AS Cliente,
    Clienti.Cognome AS Cognome,
    Ordini.ID_Ordine,
    Prodotti.Descrizione AS Prodotto,
    Dettagli_Ordine.Quantita,
    Fornitori.Nome AS Fornitore
FROM Dettagli_Ordine
JOIN Ordini ON Dettagli_Ordine.ID_Ordine = Ordini.ID_Ordine
JOIN Clienti ON Ordini.ID_Cliente = Clienti.ID_Cliente
JOIN Prodotti ON Dettagli_Ordine.ID_Prodotto = Prodotti.ID_Prodotto
JOIN Fornitori ON Prodotti.ID_Fornitore = Fornitori.ID_Fornitore;