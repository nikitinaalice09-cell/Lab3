-- если лаборатория не задействована в расписании, оставить пустое поле;
SELECT *
FROM laboratories l
LEFT JOIN schedule s ON l.lab_number = s.lab_number
ORDER BY l.lab_number;

-- если в расписании поставлена лаборатория, которой нет в базе данных, оставить пустое поле.
SELECT *
FROM laboratories l
RIGHT JOIN schedule s ON l.lab_number = s.lab_number
ORDER BY s.lab_number;