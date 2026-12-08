USE library_db;

-- Change these values before running the script.
SET @title = 'COOL DATABASES';
SET @issue_num = 'Vol. 1 Issue 1';
SET @pub_date = '2026-12-08';
SET @publisher = 'THE Media Group';

-- Before
SELECT i.ItemID, i.Title, m.IssueNum, m.PubDate, m.Publisher,
       i.AvailabilityStatus
FROM ITEM i
JOIN MAGAZINE m ON m.ItemID = i.ItemID
WHERE i.Title = @title
  AND m.IssueNum = @issue_num;

-- Insert a new magazine item into ITEM and MAGAZINE.
START TRANSACTION;

INSERT INTO ITEM (Title) VALUES (@title);
SET @item_id = LAST_INSERT_ID();
INSERT INTO MAGAZINE (ItemID, IssueNum, PubDate, Publisher)
VALUES (@item_id, @issue_num, @pub_date, @publisher);

COMMIT;

-- After
SELECT i.ItemID, i.Title, m.IssueNum, m.PubDate, m.Publisher,
  i.AvailabilityStatus
FROM ITEM i
JOIN MAGAZINE m ON m.ItemID = i.ItemID
WHERE i.ItemID = @item_id;
