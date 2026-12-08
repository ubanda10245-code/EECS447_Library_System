USE library_db;

-- Change these values before running the script.
SET @title = 'The Ember Atlas';
SET @author = 'Rowan Pike';
SET @genre = 'Fantasy';
SET @pub_year = 2026;
SET @isbn = '9781234567901';
SET @format = 'Hardcover';
SET @publisher = 'Silverleaf Publishing';

-- Before
SELECT i.ItemID, i.Title, b.Author, b.ISBN, i.AvailabilityStatus
FROM ITEM i
JOIN BOOK b ON b.ItemID = i.ItemID
WHERE b.ISBN = @isbn;

-- Insert a new book into ITEM and BOOK tables,
-- using LAST_INSERT_ID() to get the new ItemID.
START TRANSACTION;

INSERT INTO ITEM (Title) VALUES (@title);
INSERT INTO BOOK (ItemID, Author, Genre, PubYear, ISBN, Format, Publisher)
VALUES (LAST_INSERT_ID(), @author, @genre, @pub_year, @isbn, @format, @publisher);

COMMIT;

-- After
SELECT i.ItemID, i.Title, b.Author, b.ISBN, i.AvailabilityStatus
FROM ITEM i
JOIN BOOK b ON b.ItemID = i.ItemID
WHERE b.ISBN = @isbn;

