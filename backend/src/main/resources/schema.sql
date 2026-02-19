CREATE DATABASE IF NOT EXISTS tourdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tourdb;

CREATE TABLE IF NOT EXISTS region (
    id BIGINT NOT NULL AUTO_INCREMENT,
    region_name VARCHAR(40) NOT NULL,
    sort_order INT NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_region_name (region_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS category (
    id BIGINT NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    sort_order INT NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_category_name (category_name)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS content_menu (
    id BIGINT NOT NULL AUTO_INCREMENT,
    menu_key VARCHAR(50) NOT NULL,
    label VARCHAR(100) NOT NULL,
    display_order INT NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_menu_key (menu_key)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tourist_spot (
    id BIGINT NOT NULL AUTO_INCREMENT,
    name VARCHAR(120) NOT NULL,
    region VARCHAR(40) NOT NULL,
    city VARCHAR(120) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    review_count INT NOT NULL DEFAULT 0,
    short_description VARCHAR(300) NOT NULL,
    image_url VARCHAR(255) NULL,
    address VARCHAR(255) NULL,
    category VARCHAR(100) NULL,
    source_url VARCHAR(255) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    INDEX idx_region_rating (region, rating DESC, review_count DESC),
    INDEX idx_category (category),
    INDEX idx_name (name)
) ENGINE=InnoDB;

-- Top 30 관광지 조회 예시
-- SELECT * FROM tourist_spot
-- WHERE region = '서울'
-- ORDER BY rating DESC, review_count DESC
-- LIMIT 30;
