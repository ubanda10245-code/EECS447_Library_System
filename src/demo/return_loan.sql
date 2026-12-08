USE library_db;

-- Change this loan ID before running the script.
SET @loan_id = 14;

-- Before
SELECT l.LoanID, l.ClientID, l.ItemID, i.Title, l.DueDate, l.ReturnDate,
       l.FineAmount, i.AvailabilityStatus
FROM LOAN_WITH_FINES l
JOIN ITEM i ON i.ItemID = l.ItemID
WHERE l.LoanID = @loan_id;


-- Return the loan and mark the item Reserved if it has an open reservation;
-- otherwise mark it Available.
-- Update the loan's ReturnDate to the current date.

START TRANSACTION;

UPDATE ITEM i
JOIN LOAN l ON l.ItemID = i.ItemID
SET i.AvailabilityStatus = CASE
WHEN
-- Check if the item has an open reservation from any client.
  EXISTS (
    SELECT 1
    FROM RESERVATION r
    WHERE r.ItemID = i.ItemID
      AND r.ReservationStatus IN ('Pending', 'Ready')
    ) THEN 'Reserved'
  ELSE 'Available'
END
WHERE l.LoanID = @loan_id AND l.ReturnDate IS NULL;

UPDATE LOAN
SET ReturnDate = CURDATE()
WHERE LoanID = @loan_id AND ReturnDate IS NULL;
COMMIT;


-- After
SELECT l.LoanID, l.ClientID, l.ItemID, i.Title, l.DueDate, l.ReturnDate,
       l.FineAmount, i.AvailabilityStatus
FROM LOAN_WITH_FINES l
JOIN ITEM i ON i.ItemID = l.ItemID
WHERE l.LoanID = @loan_id;