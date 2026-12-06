-- mysql -u root < library_schema.sql
-- mysql -u root < library_data.sql
-- mysql -u root
-- mysql> source library_test.sql;

USE library_db;

-- Print table contents
SELECT * FROM MEMBERSHIP;
SELECT * FROM CLIENT_WITH_FEES;
SELECT * FROM ITEM;
SELECT * FROM BOOK;
SELECT * FROM DIGITAL_MEDIA;
SELECT * FROM MAGAZINE;
SELECT * FROM LOAN_WITH_FINES;
SELECT * FROM RESERVATION;