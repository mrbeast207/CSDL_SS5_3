create database a;
use a;
create table Drivers (
id int primary key,
status char(10) not null,
trust_score int check (trust_score between 0 and 100),
distance_km float not null
);
INSERT INTO Drivers (id, status, trust_score, distance_km) VALUES
(1, 'active', 85, 1.5),   
(2, 'active', 90, 1.5), 
(3, 'active', 95, 1.9),   
(4, 'active', 60, 4.7),  
(5, 'inactive', 40, 3.2), 
(6, 'active', 78, 8.9),
(7, 'active', 90, 10.0),
(8, 'inactive', 55, 7.4),
(9, 'active', 82, 6.3),
(10, 'active', 99, 9.5);
select * from Drivers 
where status = 'active' and trust_score > 80
order by   distance_km asc, trust_score desc


