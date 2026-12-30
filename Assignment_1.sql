use sakila;

show tables;

describe customer;
select * from customer;


/** 1.Get all customers whose first name starts with 'J' and who are active.**/
Select * from customer
where first_name like 'J%' and active = 1;

/**2. Find all films where the title contains the word 'ACTION' or the description contains 'WAR'.**/
Select * from sakila.film
where title like '%action%' or description like '%war%';

/** 3.List all customers whose last name is not 'SMITH' and whose first name ends with 'a'.**/
Select * from customer
where last_name != 'smith' and first_name like '%a';

/** 4.Get all films where the rental rate is greater than 3.0 and the replacement cost is not null.**/
Select * from film 
where rental_rate > 3.0 and replacement_cost is not null;

/** 5.Count how many customers exist in each store who have active status = 1.**/
Select count(*) from customer
where active = 1
group by store_id;

select * from film;
/** 6.Show distinct film ratings available in the film table.**/
select distinct rating from film;

/** 7.Find the number of films for each rental duration where the average length is more than 100 minutes.**/
Select rental_duration, count(*) as film_count from film
group by rental_duration
having avg(length) > 100;

select * from payment;
/** 8.List payment dates and total amount paid per date, but only include days where more than 100 payments were made.**/
select date(payment_date), sum(amount) from payment
group by date(payment_date) having count(*) >100;

select * from customer;
/** 9.Find customers whose email address is null or ends with '.org'.**/
select * from customer 
where email is null or email like '%.org';

select * from film;
/** 10.List all films with rating 'PG' or 'G', and order them by rental rate in descending order.**/
select * from film
where rating = 'PG' or rating = 'G'
order by rental_rate desc;

/** 11.Count how many films exist for each length where the film title starts with 'T' and the count is more than 5.**/
select length,count(*) from film
where title like 'T%'
group by length having count(*) >5;

select * from actor;
SELECT * FROM film_ACTOR;
/** 12.List all actors who have appeared in more than 10 films.**/
select actor_id, count(*) from film_actor
group by actor_id
having count(*) >10;

select * from film;
/** 13.list the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second.**/
select title, rental_rate, length from film
order by rental_rate desc, length desc
limit 5;

select * from rental;
select * from customer;

/**14. Show all customers along with the total number of rentals they have made, ordered from most to least rentals.**/
select c.first_name, c.last_name, count(r. rental_id)
from customer c
left join rental r
on c. customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name 
order by count(r.rental_id) desc;

select * from film;
select * from inventory;
/**15. List the film titles that have never been rented.**/
Select f.title from film f
left join inventory i on f.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having COUNT(r.rental_id) = 0;