use sakila;

select * from customer;
/**1. dentify if there are duplicates in Customer table. Don't use customer id to check the duplicates**/
Select first_name, last_name, email, count(*)
from customer 
group by first_name, last_name, email
having count(*)>1;

select * from film;
/**2. Number of times letter 'a' is repeated in film descriptions**/
Select title, description,
char_length(description) - char_length(replace(replace(description, 'a', ''), 'A', '')) AS a_count
from film;

select * from film;
/**3. Number of times each vowel is repeated in film descriptions **/
Select title,description,
length(description) - length(replace(lower(description), 'a', '')) as a_count,
length(description) - length(replace(lower(description), 'e', '')) as e_count,
length(description) - length(replace(lower(description), 'i', '')) as i_count,
length(description) - length(replace(lower(description), 'o', '')) as o_count,
length(description) - length(replace(lower(description), 'u', '')) as u_count
from film;

select * from payment;
/**4. Display the payments made by each customer
        1. Month wise
        2. Year wise
        3. Week wise**/
Select customer_id,
       year(payment_date) AS year,
       month(payment_date) AS month,
       week(payment_date) AS week,
       sum(amount) AS total_payment
from payment
group by customer_id,
         year(payment_date),
         month(payment_date),
         week(payment_date)
order by customer_id, year, month, week;

/**5. Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date**/
Select day(last_day('2024-02-01')) = 29
 `1 = leap Year, 0 = not a leap Year`;

/**6. Display number of days remaining in the current year from today.**/
Select  datediff(concat(year(curdate()), '-12-31'), curdate()) AS days_remaining;

/**7. Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.**/
select payment_date, 
concat('Q', quarter(payment_date)) AS quarter_number
from payment;