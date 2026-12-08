USE library_db;

-- Change these values before running the script.
SET @client_id = 8;
SET @item_id = 30;

-- Before
SELECT ItemID, Title, AvailabilityStatus, Restricted
FROM ITEM
WHERE ItemID = @item_id;

SELECT LoanID, ItemID, CheckoutDate, DueDate, ReturnDate, FineAmount
FROM LOAN_WITH_FINES
WHERE ClientID = @client_id
ORDER BY LoanID;

-- Checkout requires an active client and an unrestricted available item that is
-- not reserved by another client.
START TRANSACTION;

INSERT INTO LOAN (ClientID, ItemID, CheckoutDate, DueDate)
SELECT c.ClientID, @item_id, CURDATE(), DATE_ADD(CURDATE(), INTERVAL m.LoanPeriod DAY)
FROM CLIENT c
JOIN MEMBERSHIP m ON m.MembershipType = c.MembershipType
WHERE c.ClientID = @client_id
  -- The client must be active to checkout an item.
  AND c.AccountStatus = 'Active'
  -- The item must be available and not restricted.
  AND EXISTS (
      SELECT 1
      FROM ITEM i
      WHERE i.ItemID = @item_id
        AND i.Restricted = 'None'
        AND i.AvailabilityStatus = 'Available'
  )
  -- The item must not have a reservation from another client.
  AND NOT EXISTS (
      SELECT 1
      FROM RESERVATION r
      WHERE r.ItemID = @item_id
        AND r.ClientID <> @client_id
        AND r.ReservationStatus IN ('Pending', 'Ready')
  );

SET @loan_created = ROW_COUNT();

-- Update the item's availability status to 'Checked Out' if the loan was created.
UPDATE ITEM
SET AvailabilityStatus = 'Checked Out'
WHERE ItemID = @item_id
  AND @loan_created = 1;

COMMIT;

-- After
SELECT @loan_created AS loan_created; -- 1 = created, 0 = rejected

SELECT ItemID, Title, AvailabilityStatus, Restricted
FROM ITEM
WHERE ItemID = @item_id;

SELECT LoanID, ClientID, ItemID, CheckoutDate, DueDate, ReturnDate, FineAmount
FROM LOAN_WITH_FINES
WHERE ClientID = @client_id
ORDER BY LoanID;

