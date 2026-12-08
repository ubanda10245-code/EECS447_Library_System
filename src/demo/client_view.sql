USE library_db;

-- Change this client ID before running the file.
SET @client_id = 1;

-- Client View:
-- Profile - Name, Email, Account Status, Fees Owed, Membership Type
-- Loans - LoanID, ItemID, Title, CheckoutDate, DueDate, ReturnDate
-- Reservations - ReservationID, ItemID, Title, ReservationDate, ReservationStatus

-- Profile
SELECT ClientID, FirstName, LastName, Email, AccountStatus, FeesOwed, MembershipType
FROM CLIENT_WITH_FEES
WHERE ClientID = @client_id;

-- Loans
SELECT l.LoanID, l.ClientID, l.ItemID, i.Title, l.CheckoutDate, l.DueDate,
  l.ReturnDate,

-- Check if any loans are overdue, on loan, returned late,
-- Else say loans are returned on time.
  CASE
    WHEN l.ReturnDate IS NULL AND l.DueDate < CURDATE() THEN 'Overdue'
    WHEN l.ReturnDate IS NULL THEN 'On loan'
    WHEN l.ReturnDate > l.DueDate THEN 'Returned late'
  ELSE 'Returned' END AS LoanStatus,

-- Calculate the number of days until the loan is due, or NULL if the loan is returned.
  CASE
    WHEN l.ReturnDate IS NULL THEN DATEDIFF(l.DueDate, CURDATE())
  END AS DaysUntilDue,
  l.FineAmount

FROM LOAN_WITH_FINES l
JOIN ITEM i ON i.ItemID = l.ItemID
WHERE l.ClientID = @client_id
ORDER BY l.CheckoutDate DESC, l.LoanID DESC;

-- Reservations
SELECT r.ReservationID, r.ClientID, r.ItemID, i.Title, r.ReservationDate,
  r.ReservationStatus
FROM RESERVATION r
JOIN ITEM i ON i.ItemID = r.ItemID
WHERE r.ClientID = @client_id
ORDER BY r.ReservationDate DESC, r.ReservationID DESC;