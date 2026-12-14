alter table 1759924698862_grocery_store rename grocery_store;
alter table grocery_store rename grocery_sales;

select * from grocery_sales;



-- Write an SQL query to show all Item_Identifier
select item_identifier from grocery_sales;

-- Write an SQL query to show count of total Item_Identifier.
select count(item_identifier) 'total item_identifier' from grocery_sales;

-- Write an SQL query to show maximum Item Weight.
select max(item_weight) 'maximum item_weight' from grocery_sales;

-- Write an SQL query to show minimum Item Weight.
select min(item_weight) 'maximum item_weight' from grocery_sales;

-- Write an SQL query to show average Item_Weight.
select avg(item_weight) 'maximum item_weight' from grocery_sales;

-- Write an SQL query to show count of Item_Fat_Content WHERE Item_Fat_Content is Low Fat.
select count(item_fat_content) 'low fat count' from grocery_sales where item_fat_content = 'low fat';

-- Write an SQL query to show count of Item_Fat_Content WHERE Item_Fat_Content is Regular.
select count(item_fat_content) 'regular count' from grocery_sales where item_fat_content = 'regular';

-- Write an SQL query to show maximum Item_MRP 
select max(item_mrp) 'maximum item_mrp' from grocery_sales;

-- Write an SQL query to show minimum Item_MRP
select min(item_mrp) 'maximum item_mrp' from grocery_sales;

-- Write an SQL query to show Item_Identifier , Item_Fat_Content ,Item_Type, Item_MRP whose Item_MRP is greater than 200.
select item_identifier,item_fat_content,item_type,item_mrp from grocery_sales where item_mrp > 200;

-- Write an SQL query to show maximum Item_MRP WHERE Item_Fat_Content is Low Fat 
select max(item_mrp) 'maximum item_mrp' from grocery_sales where item_fat_content = 'low fat';

-- Write an SQL query to show minimum Item_MRP whose Item_Fat_Content is Low Fat
select min(item_mrp) 'maximum item_mrp' from grocery_sales where item_fat_content = 'low fat';
 
-- Write an SQL query to show ALL DATA WHERE item MRP is BETWEEN 50 to 100
select * from grocery_sales where item_mrp between 50 and 100;


select * from grocery_sales;


-- Write an SQL query to show ALL UNIQUE value of Item_Fat_Content
select distinct item_fat_content from grocery_sales;

-- Write an SQL query to show ALL UNIQUE value of  Item_Type 
select distinct item_type from grocery_sales;

-- Write an SQL query to show ALL DATA in descending ORDER by Item MRP 
select * from grocery_sales order by item_mrp desc;

-- Write an SQL query to show ALL DATA in ascending ORDER by Item_Outlet_Sales
select * from grocery_sales order by item_outlet_sales asc;

-- Write an SQL query to show ALL DATA in ascending by Item_Type
select * from grocery_sales order by item_type asc;
 
-- Write an SQL query to show DATA of item_type dairy & Meat
select * from grocery_sales where item_type in ('dairy','meat');

-- Write an SQL query to show ALL UNIQUE value of Outlet_Size
select distinct outlet_size from grocery_sales;
 
-- Write an SQL query to show ALL UNIQUE value of Outlet_Location_Type
select distinct outlet_location_type from grocery_sales;

-- Write an SQL query to show ALL UNIQUE value of Outlet_Type 
select distinct outlet_type from grocery_sales;


select * from grocery_sales;


-- write an sql query to show count of number of items by item_type and order it in descending order
select item_type,count(item_identifier) 'total items' from grocery_sales group by item_type order by count(item_identifier) desc;

-- write an sql query to show count of number of items by outlet_size and order it in ascending order
select outlet_size,count(item_identifier) 'total items' from grocery_sales group by outlet_size order by count(item_identifier) asc;

-- write an sql query to show count of number of items by outlet_type and order it in descending order
select outlet_type,count(item_identifier) 'total items' from grocery_sales group by outlet_type order by count(item_identifier) desc;

-- write an sql query to show count of items by outlet_location_type and order it in descending order
select outlet_location_type,count(item_identifier) 'total items' from grocery_sales group by outlet_location_type order by count(item_identifier) desc;

-- write an sql query to show maximum mrp by item_type
select item_type,max(item_mrp) 'maximum item_mrp' from grocery_sales group by item_type;

-- write an sql query to show minimum mrp by item_type
select item_type,min(item_mrp) 'minimum item_mrp' from grocery_sales group by item_type;

-- write an sql query to show minimum mrp by outlet_establishment_year and order it in descending order
select outlet_establishment_year,min(item_mrp) 'minimum item_mrp' from grocery_sales group by outlet_establishment_year order by min(item_mrp) desc;

-- Write an SQL query to show maximum MRP by Outlet_Establishment_Year and order it in descending order.
select outlet_establishment_year,max(item_mrp) 'maximum item_mrp' from grocery_sales group by outlet_establishment_year order by max(item_mrp) desc;

-- Write an SQL query to show average MRP by Outlet_Size and order it in descending order.
select outlet_size,avg(item_mrp) 'average item_mrp' from grocery_sales group by outlet_size order by avg(item_mrp) desc;

-- Write an SQL query to Average MRP by Outlet_Type and ordered in ascending order.
select outlet_type,avg(item_mrp) 'average item_mrp' from grocery_sales group by outlet_type order by avg(item_mrp) asc;


select * from grocery_sales;


-- Write an SQL query to show maximum MRP by Outlet_Type
select outlet_type,max(item_mrp) 'maximum item_mrp' from grocery_sales group by outlet_type;

-- Write an SQL query to show maximum Item_Weight by Item_Type 
select item_type,max(item_weight) 'maximum item_weight' from grocery_sales group by item_type;

-- Write an SQL query to show maximum Item_Weight by Outlet_Establishment_Year 
select outlet_establishment_year,max(item_weight) 'maximum item_weight' from grocery_sales group by outlet_establishment_year;

-- Write an SQL query to show minimum Item_Weight by Outlet_Type 
select outlet_type,min(item_weight) 'minimum item_weight' from grocery_sales group by outlet_type;

-- Write an SQL query to show average Item_Weight by Outlet_Location_Type and arrange it by descending order
select outlet_location_type,avg(item_weight) 'average item_weight' from grocery_sales group by outlet_location_type order by avg(item_weight) desc;

-- Write an SQL query to show maximum Item_Outlet_Sales by Item_Type
select item_type,max(item_outlet_sales) 'maximum item_outlet_sales' from grocery_sales group by item_type;

-- Write an SQL query to show minimum Item_Outlet_Sales by Item_Type 
select item_type,min(item_outlet_sales) 'minimum item_outlet_sales' from grocery_sales group by item_type;

-- Write an SQL query to show minimum Item_Outlet_Sales by Outlet_Establishment_Year 
select outlet_establishment_year,min(item_outlet_sales) 'minimum item_outlet_sales' from grocery_sales group by outlet_establishment_year;


select * from grocery_sales;


-- Write an SQL query to show maximum Item_Outlet_Sales by Outlet_Establishment_Year and order it by descending order
select outlet_establishment_year,max(item_outlet_sales) 'maximum item_outlet_sales' from grocery_sales group by outlet_establishment_year order by max(item_outlet_sales) desc;

-- Write an SQL query to show average Item_Outlet_Sales by Outlet_Size and order it it descending order
select outlet_size,avg(item_outlet_sales) 'average item_outlet_sales' from grocery_sales group by outlet_size order by avg(item_outlet_sales) desc;

-- Write an SQL query to show average Item_Outlet_Sales by Outlet_Type
select outlet_type,avg(item_outlet_sales) 'average item_outlet_sales' from grocery_sales group by outlet_type;

-- Write an SQL query to show maximum Item_Outlet_Sales by Outlet_Type 
select outlet_type,max(item_outlet_sales) 'maximum item_outlet_sales' from grocery_sales group by outlet_type;

-- Write an SQL query to show total Item_Outlet_Sales by Item_Type 
select item_type,sum(item_outlet_sales) 'total item_outlet_sales' from grocery_sales group by item_type;

-- Write an SQL query to show total Item_Outlet_Sales by Item_Fat_Content 
select item_fat_content,sum(item_outlet_sales) 'total item_outlet_sales' from grocery_sales group by item_fat_content;


select * from grocery_sales;


-- write an sql query to show maximum item_visibility by item_type
select item_type,max(item_visibility) 'maximum item_visibility' from grocery_sales group by item_type;

-- write an sql query to show minimum item_visibility by item_type
select item_type,min(item_visibility) 'minimum item_visibility' from grocery_sales group by item_type;

-- Write an SQL query to show total Item_Outlet_Sales by Item_Type but only WHERE Outlet_Location_Type is Tier 1 
select item_type,sum(item_outlet_sales) 'total item_outlet_sales' from grocery_sales where outlet_location_type = 'tier 1' group by item_type;

-- Write an SQL query to show total Item_Outlet_Sales by Item_Type WHERE Item_Fat_Content is ONLY Low Fat & LF
select item_type,sum(item_outlet_sales) 'total item_outlet_sales' from grocery_sales where item_fat_content in ('low fat','lf') group by item_type;










