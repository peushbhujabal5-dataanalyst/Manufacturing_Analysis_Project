create database manufacture;
use manufacture;
# 1.TotalValue 
select sum(totalvalue) as total_value from manufacturing_data;

#2.Total Produced quantity
select sum(producedqty) as produced_qty from manufacturing_data;

# 3.Total processed quantity
select sum(processedqty) as processed_qty from manufacturing_data;

#4.Total rejected quantity 
select sum(rejectedqty) as rejected_qty from manufacturing_data;

#5.Production by buyer 
select buyer,sum(producedqty) as total_production from manufacturing_data group by buyer;

#6.Production by dept
select departmentname,sum(producedqty) as dept_production from manufacturing_data group by departmentname;

#7.Rejection by dept 
select departmentname,sum(rejectedqty) as dept_rejected from manufacturing_data group by departmentname;

#8.Top 4 employees by production 
select empname,sum(producedqty) as emp_production from manufacturing_data group by empname order by emp_production 
desc limit 4;

#9.Production vs Processed 
select sum(producedqty) as total_produced , sum(processedqty) as total_processed from manufacturing_data;

#10.Rejection percentage 
select (sum(rejectedqty)*100/sum(producedqty)) as rejection_percent from manufacturing_data;
