USE library_db;

-- Set to 'Book', 'Digital Media', or 'Magazine'; NULL shows all types.
SET @item_type = NULL;

-- Item Summary:
-- Item Type, Total Items, Available, Checked Out, Restricted, Percent Available to check out

SELECT item_types.ItemType,
  COUNT(*) AS total_items,
  SUM(i.AvailabilityStatus = 'Available') AS available,
  SUM(i.AvailabilityStatus = 'Checked Out') AS checked_out,
  SUM(i.Restricted = 'Restricted') AS restricted,
  ROUND(100 * SUM(i.AvailabilityStatus = 'Available') / COUNT(*), 1) AS pct_available
FROM ITEM i

JOIN (
  -- Get the item type for each item by checking which table it belongs to.
  SELECT ItemID, 'Book' AS ItemType FROM BOOK
  UNION ALL SELECT ItemID, 'Digital Media' FROM DIGITAL_MEDIA
  UNION ALL SELECT ItemID, 'Magazine' FROM MAGAZINE
) item_types ON item_types.ItemID = i.ItemID
WHERE @item_type IS NULL OR item_types.ItemType = @item_type
GROUP BY item_types.ItemType;
