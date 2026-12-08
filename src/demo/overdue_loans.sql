USE library_db;

-- Set to one client ID, or leave NULL to show all overdue loans.
SET @client_id = NULL;

-- Overdue Loans:
-- LoanID, Client Name, Email, Membership Type, Item Title,
--  Due Date, Days Overdue, Current Fine

SELECT l.LoanID,
  CONCAT(c.FirstName, ' ', c.LastName) AS client,
  c.Email, c.MembershipType, i.Title, l.DueDate,
  DATEDIFF(CURDATE(), l.DueDate) AS days_overdue,
  l.FineAmount AS current_fine
FROM LOAN_WITH_FINES l
JOIN CLIENT c ON c.ClientID = l.ClientID
JOIN ITEM i ON i.ItemID = l.ItemID
WHERE l.ReturnDate IS NULL
  AND l.DueDate < CURDATE()
  AND (@client_id IS NULL OR l.ClientID = @client_id)
ORDER BY days_overdue DESC;
