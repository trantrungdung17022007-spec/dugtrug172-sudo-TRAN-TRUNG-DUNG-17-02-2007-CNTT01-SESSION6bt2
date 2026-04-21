SELECT hotel_id, room_name, price_per_night
FROM (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY hotel_id ORDER BY price_per_night ASC) AS rn
    FROM Rooms
) t
WHERE rn = 1;