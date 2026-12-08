USE library_db;

-- Change this keyword before running the search.
SET @keyword = 'silent';
SET @search_term = LOWER(TRIM(@keyword));

-- Search for items by title, author/creator/publisher, or genre.
SELECT i.ItemID, i.Title, s.ItemType, s.Creator, s.Genre, i.AvailabilityStatus
FROM ITEM i
JOIN (
  SELECT ItemID, 'Book' AS ItemType, Author AS Creator, Genre FROM BOOK
  UNION ALL
  SELECT ItemID, 'Digital Media', Creator, Genre FROM DIGITAL_MEDIA
  UNION ALL
  SELECT ItemID, 'Magazine', Publisher, NULL FROM MAGAZINE
) s ON s.ItemID = i.ItemID
WHERE @search_term <> ''
  AND (LOCATE(@search_term, LOWER(i.Title)) > 0
    OR LOCATE(@search_term, LOWER(s.Creator)) > 0
    OR LOCATE(@search_term, LOWER(IFNULL(s.Genre, ''))) > 0)
ORDER BY i.Title;
