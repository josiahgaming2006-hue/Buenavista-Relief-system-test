-- Smart Disaster Relief Distribution System Database Schema
-- Database: relief_distribution

DROP DATABASE IF EXISTS `relief_distribution`;
CREATE DATABASE `relief_distribution` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `relief_distribution`;

-- Users table for role-based authentication
CREATE TABLE `users` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `full_name` VARCHAR(150) NOT NULL,
  `role` ENUM('Administrator', 'Encoder', 'Distribution Staff') NOT NULL DEFAULT 'Encoder',
  `barangay_id` INT UNSIGNED DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `users` (`username`, `password`, `full_name`, `role`, `created_at`) VALUES
('admin', '$2y$10$J7YJZtawmGenrDk6/lPYZO8Q.8qGEowehaPKINXmfWcc2DZ4nBmWW', 'System Administrator', 'Administrator', NOW()),
('encoder', '$2y$10$rsOZUZOgiD6TuFdRh.ZPt.2eFd4I305VDT5Ro45P1iSW3w4wRQCIe', 'Encoder User', 'Encoder', NOW()),
('staff', '$2y$10$sjc1bGT8V42GGVA8KrOxPuw3uHBtJI9M2st26T7cBd/YO7Jcvotwq', 'Distribution Staff', 'Distribution Staff', NOW());

-- Barangays table
CREATE TABLE `barangays` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(120) NOT NULL UNIQUE,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `barangays` (`name`) VALUES
('Abilan'),
('Agong-ong'),
('Alubijid'),
('Guinabsan'),
('Lower Olave'),
('Macalang'),
('Malapong'),
('Malpoc'),
('Manapa'),
('Matabao'),
('Poblacion 1'),
('Poblacion 2'),
('Poblacion 3'),
('Poblacion 4'),
('Poblacion 5'),
('Poblacion 6'),
('Poblacion 7'),
('Poblacion 8'),
('Poblacion 9'),
('Poblacion 10'),
('Rizal'),
('Sacol'),
('Sangay'),
('Simbalan'),
('Talo-ao');

-- Beneficiaries table
CREATE TABLE `beneficiaries` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `household_id` VARCHAR(20) NOT NULL UNIQUE,
  `barangay_id` INT UNSIGNED NOT NULL,
  `head_name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(25) DEFAULT NULL,
  `address` VARCHAR(255) DEFAULT NULL,
  `household_size` INT UNSIGNED DEFAULT 0,
  `qr_code` VARCHAR(255) DEFAULT NULL,
  `status` VARCHAR(20) DEFAULT 'Active',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY (`household_id`),
  INDEX (`barangay_id`),
  INDEX (`deleted_at`),
  FOREIGN KEY (`barangay_id`) REFERENCES `barangays`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Family members table
CREATE TABLE `family_members` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `beneficiary_id` INT UNSIGNED NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `age` INT UNSIGNED DEFAULT NULL,
  `relationship` VARCHAR(80) DEFAULT NULL,
  `health_info` VARCHAR(255) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX (`beneficiary_id`),
  FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiaries`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Relief packages table
CREATE TABLE `relief_packages` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `package_name` VARCHAR(150) NOT NULL,
  `description` TEXT DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Package items table
CREATE TABLE `package_items` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `package_id` INT UNSIGNED NOT NULL,
  `item_name` VARCHAR(150) NOT NULL,
  `quantity` INT UNSIGNED NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX (`package_id`),
  FOREIGN KEY (`package_id`) REFERENCES `relief_packages`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inventory table
CREATE TABLE `inventory` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `item_name` VARCHAR(150) NOT NULL,
  `stock` INT UNSIGNED NOT NULL DEFAULT 0,
  `unit` VARCHAR(50) DEFAULT 'pcs',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Distributions table
CREATE TABLE `distributions` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `beneficiary_id` INT UNSIGNED NOT NULL,
  `package_id` INT UNSIGNED NOT NULL,
  `distributed_by` INT UNSIGNED NOT NULL,
  `distribution_date` DATE NOT NULL,
  `status` VARCHAR(50) NOT NULL DEFAULT 'Pending',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX (`beneficiary_id`),
  INDEX (`package_id`),
  INDEX (`distributed_by`),
  FOREIGN KEY (`beneficiary_id`) REFERENCES `beneficiaries`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (`package_id`) REFERENCES `relief_packages`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  FOREIGN KEY (`distributed_by`) REFERENCES `users`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Distribution items table
CREATE TABLE `distribution_items` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `distribution_id` INT UNSIGNED NOT NULL,
  `item_name` VARCHAR(150) NOT NULL,
  `quantity` INT UNSIGNED NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX (`distribution_id`),
  FOREIGN KEY (`distribution_id`) REFERENCES `distributions`(`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Activity logs table
CREATE TABLE `activity_logs` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` INT UNSIGNED DEFAULT NULL,
  `action` VARCHAR(255) NOT NULL,
  `ip_address` VARCHAR(45) DEFAULT NULL,
  `user_agent` VARCHAR(255) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  INDEX (`user_id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
