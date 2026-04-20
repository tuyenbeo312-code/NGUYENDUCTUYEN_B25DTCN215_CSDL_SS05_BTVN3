create database bai3_ss5;
use bai3_ss5;


CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(50),
    status VARCHAR(20),      
    trust_score INT,          
    distance_km DECIMAL(3,1)  
);

INSERT INTO Drivers (driver_id, driver_name, status, trust_score, distance_km) VALUES
(1, 'Tài xế A', 'AVAILABLE', 95, 0.5),
(2, 'Tài xế B', 'LOCKED', 99, 0.2), 
(3, 'Tài xế C', 'AVAILABLE', 45, 0.8), 
(4, 'Tài xế D', 'AVAILABLE', 82, 1.5),
(5, 'Tài xế E', 'AVAILABLE', 88, 1.5), 
(6, 'Tài xế F)', 'AVAILABLE', 90, 2.0),
(7, 'Tài xế G)', 'BUSY', 85, 1.0); 

-- truy vấn 
select * from Drivers 
-- chỉ lấy trạng thái 'AVAILABLE'
where status = 'AVAILABLE'
-- điểm tin cậy phải trên 80
and trust_score > 80 
-- sắp xếp có khoảng cách tới quán gần nhất
order by 
-- xếp những tài xế có distance_km gần nhất lên trên
distance_km ASC,
-- nếu chung distance_km sẽ xếp ai có điểm tín nhiệm cao hơn lên trên
trust_score DESC;