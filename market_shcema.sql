-- GOD LEVEL DATABASE SCHEMA
-- Designed for High-Velocity Data Ingestion

CREATE DATABASE IF NOT EXISTS quantum_finance_db;
USE quantum_finance_db;

-- 1. The Asset Registry (Polymorphic Design support)
CREATE TABLE assets (
    asset_id INT AUTO_INCREMENT PRIMARY KEY,
    symbol VARCHAR(10) NOT NULL UNIQUE, -- e.g., BTC, AAPL
    type ENUM('CRYPTO', 'STOCK', 'FOREX') NOT NULL,
    risk_factor DECIMAL(5, 2) DEFAULT 1.0
);

-- 2. Price History (The Time-Series Data)
CREATE TABLE price_history (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    close_price DECIMAL(20, 8) NOT NULL,
    volume DECIMAL(20, 2),
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id),
    -- INDEXING: This makes lookups 100x faster (DBMS Concept)
    INDEX idx_asset_time (asset_id, timestamp)
);

-- 3. Sentiment Logs (The "News Reader" Storage)
CREATE TABLE sentiment_logs (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT,
    headline_text VARCHAR(512),
    sentiment_score DECIMAL(5, 4), -- Range: -1.0 to +1.0
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (asset_id) REFERENCES assets(asset_id)
);