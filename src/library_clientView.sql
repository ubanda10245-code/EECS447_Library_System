-- Set @client_id to the client you want to look up before running this file.
USE library_db;

SET @client_id = 1;

-- Client profile
SELECT ClientID, FirstName, LastName, Email, AccountStatus, FeesOwed, MembershipType
FROM CLIENT_WITH_FEES
WHERE ClientID = @client_id;

-- Loan entries for this client
SELECT l.LoanID, l.ClientID, l.ItemID, i.Title, l.CheckoutDate, l.DueDate,
       l.ReturnDate,
       CASE
         WHEN l.ReturnDate IS NOT NULL AND l.ReturnDate > l.DueDate THEN 'Returned late'
         WHEN l.ReturnDate IS NOT NULL THEN 'Returned'
         WHEN l.DueDate < CURDATE() THEN 'Overdue'
         ELSE 'On loan'
       END AS LoanStatus,
       l.FineAmount
FROM LOAN_WITH_FINES l
JOIN ITEM i ON i.ItemID = l.ItemID
WHERE l.ClientID = @client_id
ORDER BY l.CheckoutDate DESC, l.LoanID DESC;

-- Reservation entries for this client
SELECT r.ReservationID, r.ClientID, r.ItemID, i.Title, r.ReservationDate,
       r.ReservationStatus
FROM RESERVATION r
JOIN ITEM i ON i.ItemID = r.ItemID
WHERE r.ClientID = @client_id
ORDER BY r.ReservationDate DESC, r.ReservationID DESC;