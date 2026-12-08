USE library_db;

-- Change these values before running the script.
SET @client_id = 8;
SET @item_id = 22;

-- Before
SELECT ItemID, Title, AvailabilityStatus, Restricted
FROM ITEM
WHERE ItemID = @item_id;

SELECT ReservationID, ItemID, ReservationDate, ReservationStatus
FROM RESERVATION
WHERE ClientID = @client_id
  AND ReservationStatus IN ('Pending', 'Ready')
ORDER BY ReservationDate, ReservationID;


-- Add only for an active client when the unavailable item is not restricted,
-- the client is within their reservation limit, and no open duplicate exists.

START TRANSACTION;

INSERT INTO RESERVATION (ClientID, ItemID, ReservationDate, ReservationStatus)
SELECT c.ClientID, i.ItemID, CURDATE(), 'Pending'
FROM CLIENT c
JOIN MEMBERSHIP m ON m.MembershipType = c.MembershipType
JOIN ITEM i ON i.ItemID = @item_id
WHERE c.ClientID = @client_id
  AND c.AccountStatus = 'Active'
  AND i.AvailabilityStatus IN ('Checked Out', 'Reserved')
  AND i.Restricted = 'None'
  -- Check reservation limit
  AND (
      SELECT COUNT(*)
      FROM RESERVATION r
      WHERE r.ClientID = c.ClientID
        AND r.ReservationStatus IN ('Pending', 'Ready')
  ) < m.ReserveLimit
  -- Check duplicate reservation for the same item
  AND NOT EXISTS (
      SELECT 1
      FROM RESERVATION r
      WHERE r.ClientID = c.ClientID
        AND r.ItemID = i.ItemID
        AND r.ReservationStatus IN ('Pending', 'Ready')
  );

SET @reservation_created = ROW_COUNT(); -- 1 = created, 0 = rejected
COMMIT;

-- After
SELECT @reservation_created AS reservation_created;

SELECT ReservationID, ItemID, ReservationDate, ReservationStatus
FROM RESERVATION
WHERE ClientID = @client_id
  AND ReservationStatus IN ('Pending', 'Ready')
ORDER BY ReservationDate, ReservationID;
