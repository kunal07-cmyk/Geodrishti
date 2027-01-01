-- GeoDrishti-NER database schema
-- The sample readings below are SIMULATED demonstration data, not live sensor observations.
-- Import this file into the hosted MySQL-compatible database before starting the API.

CREATE TABLE IF NOT EXISTS locations (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  state VARCHAR(100) NOT NULL,
  slope_angle DECIMAL(6,2) DEFAULT NULL,
  latitude DECIMAL(10,7) DEFAULT NULL,
  longitude DECIMAL(10,7) DEFAULT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS sensor_readings (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  location_id INT NOT NULL,
  rainfall DECIMAL(8,2) NOT NULL DEFAULT 0,
  soil_moisture DECIMAL(8,2) NOT NULL DEFAULT 0,
  pore_pressure DECIMAL(8,2) NOT NULL DEFAULT 0,
  tilt DECIMAL(8,2) NOT NULL DEFAULT 0,
  reading_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_sensor_location
    FOREIGN KEY (location_id) REFERENCES locations(id)
    ON DELETE CASCADE,
  INDEX idx_sensor_location_time (location_id, reading_time)
);

CREATE TABLE IF NOT EXISTS predictions (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  location_id INT NOT NULL,
  factor_of_safety DECIMAL(8,3) NOT NULL,
  ml_probability DECIMAL(6,3) NOT NULL,
  rainfall DECIMAL(8,2) NOT NULL,
  risk_score DECIMAL(6,2) NOT NULL,
  risk_level VARCHAR(20) NOT NULL,
  prediction_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_prediction_location
    FOREIGN KEY (location_id) REFERENCES locations(id)
    ON DELETE CASCADE,
  INDEX idx_prediction_time (prediction_time)
);

CREATE TABLE IF NOT EXISTS alerts (
  id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  location_id INT NOT NULL,
  risk_level VARCHAR(20) NOT NULL,
  message TEXT NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_alert_location
    FOREIGN KEY (location_id) REFERENCES locations(id)
    ON DELETE CASCADE,
  INDEX idx_alert_status_time (status, created_at)
);

INSERT INTO locations (id, name, state, slope_angle, latitude, longitude)
VALUES
  (1, 'Guwahati Hill Zone', 'Assam', 32.00, 26.1445, 91.7362),
  (2, 'Shillong Hill Zone', 'Meghalaya', 38.00, 25.5788, 91.8933),
  (3, 'Gangtok Hill Zone', 'Sikkim', 42.00, 27.3389, 88.6065),
  (4, 'Aizawl Hill Zone', 'Mizoram', 36.00, 23.7271, 92.7176)
ON DUPLICATE KEY UPDATE
  name = VALUES(name),
  state = VALUES(state),
  slope_angle = VALUES(slope_angle),
  latitude = VALUES(latitude),
  longitude = VALUES(longitude);

INSERT INTO sensor_readings
  (location_id, rainfall, soil_moisture, pore_pressure, tilt)
SELECT 1, 120.00, 90.00, 80.00, 5.00
WHERE NOT EXISTS (SELECT 1 FROM sensor_readings WHERE location_id = 1);

INSERT INTO sensor_readings
  (location_id, rainfall, soil_moisture, pore_pressure, tilt)
SELECT 2, 85.00, 72.00, 60.00, 3.20
WHERE NOT EXISTS (SELECT 1 FROM sensor_readings WHERE location_id = 2);

INSERT INTO sensor_readings
  (location_id, rainfall, soil_moisture, pore_pressure, tilt)
SELECT 3, 95.00, 78.00, 68.00, 4.10
WHERE NOT EXISTS (SELECT 1 FROM sensor_readings WHERE location_id = 3);

INSERT INTO sensor_readings
  (location_id, rainfall, soil_moisture, pore_pressure, tilt)
SELECT 4, 70.00, 65.00, 55.00, 2.80
WHERE NOT EXISTS (SELECT 1 FROM sensor_readings WHERE location_id = 4);
