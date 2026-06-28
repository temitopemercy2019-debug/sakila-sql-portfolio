USE sakila;

-- Q1: List all customers' first name, last name, and email, ordered by last name.
SELECT first_name, last_name, email 
FROM customer 
ORDER BY last_name ASC
;

-- Q2: Find all films with a rental rate greater than $3.
select *
from film
where rental_rate > 3
;

-- Q3: How many customers are there in total?
select count(*)
from customer
;

-- Q4: List all distinct countries customers' addresses are in.
select distinct country.country
from address
join city
   on address.city_id = city.city_id
join country 
   on city.country_id = country.country_id
;

-- Q5: Find the top 5 longest films by length.
select title, length
from film
order by length desc
limit 5
;

-- Q6: How many films does each category have?
select category.name, COUNT(*)
from film
join film_category 
    on film.film_id = film_category.film_id
join category 
    on film_category.category_id = category.category_id
group by category.name
;

-- Q7: List all customers who live in Canada.
select first_name, last_name
from customer
join address 
   on customer.address_id = address.address_id
join city 
   on address.city_id = city. city_id
join country 
   on city.country_id = country.country_id
where country.country = 'canada'
;

-- Q8: What's the average rental rate of all films?
select avg(rental_rate)
from film
;