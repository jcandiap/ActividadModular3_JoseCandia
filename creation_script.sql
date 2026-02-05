CREATE SCHEMA veterinary_clinic;

USE veterinary_clinic;

CREATE TABLE `owner` (
  `owner_id` int PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `address` varchar(200) NOT NULL,
  `phone` varchar(20) UNIQUE NOT NULL
);

CREATE TABLE `pet_type` (
  `pet_type_id` int PRIMARY KEY AUTO_INCREMENT,
  `description` varchar(100) NOT NULL
);

CREATE TABLE `pet` (
  `pet_id` int PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `type` int,
  `birthdate` date NOT NULL,
  `owner_id` int
);

CREATE TABLE `specialty` (
  `specialty_id` int PRIMARY KEY AUTO_INCREMENT,
  `description` varchar(50) NOT NULL
);

CREATE TABLE `professional` (
  `professional_id` int PRIMARY KEY AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `specialty_id` int
);

CREATE TABLE `attention` (
  `attention_id` int PRIMARY KEY AUTO_INCREMENT,
  `attention_date` date NOT NULL,
  `description` text NOT NULL,
  `pet_id` int,
  `professional_id` int
);

ALTER TABLE `pet` ADD FOREIGN KEY (`type`) REFERENCES `pet_type` (`pet_type_id`);

ALTER TABLE `pet` ADD FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`);

ALTER TABLE `professional` ADD FOREIGN KEY (`specialty_id`) REFERENCES `specialty` (`specialty_id`);

ALTER TABLE `attention` ADD FOREIGN KEY (`pet_id`) REFERENCES `pet` (`pet_id`);

ALTER TABLE `attention` ADD FOREIGN KEY (`professional_id`) REFERENCES `professional` (`professional_id`);