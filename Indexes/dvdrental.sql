-- Поиск дисков арендованных пользователями

select f.title, c.first_name, c.last_name 
from public.customer c
join public.rental r on c.customer_id = r.customer_id
join public.inventory i on i.inventory_id = r.inventory_id
join public.film f on f.film_id = i.film_id
order by f.title