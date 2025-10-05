-- Пользователи, живущие в Москве
SELECT name,
       surname
FROM user_storage.persons p
WHERE upper(p.city_of_living) = 'MOSCOW';

-- Пользователи старше 27 лет, отсортированы по возрасту
SELECT *
FROM user_storage.persons
WHERE age > 27
ORDER BY age DESC;
