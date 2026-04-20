DROP DATABASE IF EXISTS DeliveryDB;
CREATE DATABASE DeliveryDB;
USE DeliveryDB;

-- TẠO BẢNG Drivers
CREATE TABLE Drivers (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    driver_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(4,1)
);


-- INSERT DATA MẪU
INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Tài xế A', 'AVAILABLE', 90, 1.5),
('Tài xế B', 'AVAILABLE', 85, 2.0),
('Tài xế C', 'BUSY', 95, 1.0),
('Tài xế D', 'AVAILABLE', 70, 1.2),   
('Tài xế E', 'AVAILABLE', 88, 1.5),   
('Tài xế F', 'OFFLINE', 92, 0.8),     
('Tài xế G', 'AVAILABLE', 80, 3.0),
('Tài xế H', 'AVAILABLE', 82, 1.5);


SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;

-- distance_km ASC: sắp xếp khaonrg cách các tài xế tăng dần từ gần đến xa, ưu tiên gần nhất 
-- trust_score DESC: sắp xếp điểm từ cao xuống thấp ưu tiên những tài xế có điểm uy tín cao hơn