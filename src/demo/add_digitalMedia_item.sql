USE library_db;

-- Change these values before running the script.
SET @title = 'Intro to Database Systems EECS 477';
SET @creator = 'Professor Hossein Saiedian';
SET @format = 'Slides';
SET @genre = 'Computer Science';
SET @release_year = 2026;

-- Before
SELECT i.ItemID, i.Title, d.Creator, d.Format, d.Genre, d.ReleaseYear,
       i.AvailabilityStatus
FROM ITEM i
JOIN DIGITAL_MEDIA d ON d.ItemID = i.ItemID
WHERE i.Title = @title
  AND d.Creator = @creator;

-- Insert a new digital media item into ITEM and DIGITAL_MEDIA.
START TRANSACTION;

INSERT INTO ITEM (Title) VALUES (@title);
SET @item_id = LAST_INSERT_ID();
INSERT INTO DIGITAL_MEDIA (ItemID, Creator, Format, Genre, ReleaseYear)
VALUES (@item_id, @creator, @format, @genre, @release_year);

COMMIT;

-- After
SELECT i.ItemID, i.Title, d.Creator, d.Format, d.Genre, d.ReleaseYear,
  i.AvailabilityStatus
FROM ITEM i
JOIN DIGITAL_MEDIA d ON d.ItemID = i.ItemID
WHERE i.ItemID = @item_id;
