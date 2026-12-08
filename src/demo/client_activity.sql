USE library_db;

-- Set @client_id to one client, or leave NULL to show all clients.
SET @client_id = 1;

-- Client activity report:
-- Profile - Name, Email, Account Status, Fees Owed, Membership Type
-- Loans - Total Loans, Active Loans, Overdue Loans, Total Fines
-- Reservations - Open Reservations

SELECT c.ClientID,
  CONCAT(c.FirstName, ' ', c.LastName) AS client,
  c.Email, c.MembershipType, c.AccountStatus, c.FeesOwed,
  COALESCE(ln.total_loans, 0) AS total_loans,
  COALESCE(ln.active_loans, 0) AS active_loans,
  COALESCE(ln.overdue_loans, 0) AS overdue_loans,
  COALESCE(ln.total_fines, 0) AS total_fines,
  COALESCE(rs.open_reservations, 0) AS open_reservations
FROM CLIENT_WITH_FEES c

-- Join with loan information: number of loans, active loans, overdue loans, and total fines.
LEFT JOIN (
  SELECT ClientID,
    COUNT(*) AS total_loans,
    SUM(ReturnDate IS NULL) AS active_loans,
    SUM(ReturnDate IS NULL AND DueDate < CURDATE()) AS overdue_loans,
    SUM(FineAmount) AS total_fines
  FROM LOAN_WITH_FINES GROUP BY ClientID
) ln ON ln.ClientID = c.ClientID

-- Join with reservation information: number of open reservations.
LEFT JOIN (
  SELECT ClientID, SUM(ReservationStatus IN ('Pending', 'Ready')) AS open_reservations
  FROM RESERVATION GROUP BY ClientID
) rs ON rs.ClientID = c.ClientID

WHERE @client_id IS NULL OR c.ClientID = @client_id
ORDER BY overdue_loans DESC, total_fines DESC;
