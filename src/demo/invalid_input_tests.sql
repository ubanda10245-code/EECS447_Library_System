USE library_db;

-- Run each standalone failing statement individually; each should raise the indicated error.

-- 3819: invalid membership type
INSERT INTO MEMBERSHIP VALUES ('Premium', 5, 1.00, 7, 3);

-- 3819: due date before checkout date
INSERT INTO LOAN (ClientID, ItemID, CheckoutDate, DueDate)
VALUES (1, 30, '2026-11-20', '2026-11-10');

-- 1452: client doesn't exist
INSERT INTO LOAN (ClientID, ItemID, CheckoutDate, DueDate)
VALUES (999, 30, '2026-11-20', '2026-12-04');

-- 1451: client has loan history
DELETE FROM CLIENT WHERE ClientID = 1;

-- Bad ISBNs; the transaction is rolled back after the constraint checks.
START TRANSACTION;
INSERT INTO ITEM (Title) VALUES ('ISBN Test Item');
SET @t = LAST_INSERT_ID();
INSERT INTO BOOK (ItemID, Author, Genre, ISBN) VALUES (@t, 'A', 'B', '12345');          -- too short
INSERT INTO BOOK (ItemID, Author, Genre, ISBN) VALUES (@t, 'A', 'B', '97812345678AB');  -- has letters
INSERT INTO BOOK (ItemID, Author, Genre, ISBN) VALUES (@t, 'A', 'B', '9781234567890');  -- duplicate
ROLLBACK;
