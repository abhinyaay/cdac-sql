CREATE TABLE cost_analysis(
company_id INT PRIMARY KEY,
company_name VARCHAR(100) NOT NULL,
export_cost INT,
import_cost INT,
CHECK(import_cost >= export_cost*0.40)
);
