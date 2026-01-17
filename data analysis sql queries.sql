-- create database data_analysis;
use data_analysis;
-- show tables;
-- drop table orders;
-- drop table order_details;

-- create table orders(
-- order_id int not null,
-- order_date datetime not null,
-- order_time time not null,
-- primary key(order_id));


-- create table order_details(
-- order_detail_id int not null,
-- order_id int not null,
-- pizza_id text not null,
-- quantity int not null,
-- primary key(order_detail_id));

-- ques1 Retrieve the total number of orders placed.
-- select  count(order_id) as total_order from orders ;


-- q2 Calculate the total revenue generated from pizza sales.
-- select * from order_details limit 20;
-- select * from pizzas limit 20;

-- select sum(order_details.quantity * pizzas.price ) as total_revenue
-- from order_details
-- join pizzas
-- on pizzas.pizza_id = order_details.pizza_id;


-- q3 Identify the highest-priced pizza.
-- SELECT 
--     pizza_types.name, pizzas.price
-- FROM
-- pizza_types

--         JOIN
--          pizzas
--     ON pizzas.pizza_type_id = pizza_types.pizza_type_id
--     order by pizzas.price desc limit 1;






-- q5Identify the most common pizza size ordered.
-- select pizzas.size, count(order_details.quantity)as total_quantity
-- from pizzas
-- join order_details
-- on pizzas.pizza_id= order_details.pizza_id
-- group by pizzas.size
-- order by total_quantity desc limit 1 ;


-- q6 List the top 5 most ordered pizza types along with their quantities.

-- select pizza_types.name, sum(order_details.quantity) as total_orders
-- from pizza_types join pizzas
-- on pizza_types.pizza_type_id= pizzas.pizza_type_id
-- join order_details
-- on order_details.pizza_id= pizzas.pizza_id
-- group by pizza_types.name
-- order by total_orders desc limit 1  ;


-- intermediate
-- q6 Join the necessary tables to find the total quantity of each pizza category ordered.
-- select pizza_types.category, count(order_details.quantity) as total_orders
-- from pizza_types join pizzas
-- on pizza_types.pizza_type_id= pizzas.pizza_type_id
-- join order_details
-- on order_details.pizza_id= pizzas.pizza_id
-- group by pizza_types.category;


-- q7 Determine the distribution of orders by hour of the day.
-- select hour(order_time)as hours, count(order_id) from orders
-- group by hours;


-- q8 Join relevant tables to find the category-wise distribution of pizzas.
-- select category, count(name) from pizza_types 
-- group by category;

-- q9 Group the orders by date and calculate the average number of pizzas ordered per day.
-- select avg(total_orders) from (
-- select orders.order_date, sum(order_details.quantity) as total_orders
-- from orders
-- join order_details
-- on orders.order_id= order_details.order_id
-- group by orders.order_date) as avg_order; 

-- q10 Determine the top 3 most ordered pizza types based on revenue.
-- select pizza_types.name, 
-- sum(order_details.quantity * pizzas.price) as rev_pizza
-- from pizza_types
-- join pizzas 
-- on pizza_types.pizza_type_id = pizzas.pizza_type_id
-- join order_details
-- on order_details.pizza_id = pizzas.pizza_id 
-- group by pizza_types.name
-- order by rev_pizza desc limit 3;

-- q11 Calculate the percentage contribution of each pizza type to total revenue.
-- select name,rev_pizza ,
-- round(rev_pizza * 100.0 /sum(rev_pizza) over(),2) as percentage from(
-- select pizza_types.name, 
-- sum(order_details.quantity * pizzas.price) as rev_pizza
-- from pizza_types
-- join pizzas 
-- on pizza_types.pizza_type_id = pizzas.pizza_type_id
-- join order_details
-- on order_details.pizza_id = pizzas.pizza_id 
-- group by pizza_types.name ) as part_in_rev ;


-- q12 Analyze the cumulative revenue generated over time.
-- select order_date, revenue,
-- round(
-- sum(revenue) over(order by order_date),2) as cumu_rev from(
-- select orders.order_date, 
-- round(sum(order_details.quantity * pizzas.price),2) as revenue
-- from orders join order_details
-- on orders.order_id = order_details.order_id
-- join pizzas
-- on order_details.pizza_id = pizzas.pizza_id
-- group by orders.order_date) t 
-- order by order_date;























