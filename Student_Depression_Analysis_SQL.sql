create database [Tableau Project 1]

select * from [dbo].[Depression Student Dataset]

select Gender , count(*) from [dbo].[Depression Student Dataset]
group by gender

update [dbo].[Depression Student Dataset]
set gender = 'M' where gender = 'Male'

update [dbo].[Depression Student Dataset]
set gender = 'F' where gender = 'Female'

select age , COUNT(*) [count] from [dbo].[Depression Student Dataset]
group by age 
order by age desc

alter table [dbo].[Depression Student Dataset]
add Age_Group varchar(max)

update [dbo].[Depression Student Dataset]
set Age_Group = 
case when age between 18 and 24 then 'A1'
else case when age between 25 and 30 then 'A2'
else 'A3' end end

select * from [dbo].[Depression Student Dataset]

alter table [dbo].[Depression Student Dataset]
add Index_Column int identity(1,1)

alter table [Depression Student Dataset]
alter column Depression varchar(max)

update [Depression Student Dataset]
set depression = 'No' where depression = 0

update [Depression Student Dataset]
set depression = 'Yes' where depression = 1

select * from [dbo].[Depression Student Dataset]

UPDATE [dbo].[Depression Student Dataset]
SET Depression =
    CASE
        WHEN Depression = 1 THEN 'Yes'
        WHEN Depression = 0 THEN 'No'
        ELSE CAST(Depression AS VARCHAR(20))
    END;