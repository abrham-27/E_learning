-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: elearningdb
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_non_expired` bit(1) DEFAULT NULL,
  `account_non_locked` bit(1) DEFAULT NULL,
  `active` bit(1) DEFAULT NULL,
  `campus` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `credentials_non_expired` bit(1) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified` bit(1) DEFAULT NULL,
  `employee_id` varchar(255) DEFAULT NULL,
  `enabled` bit(1) DEFAULT NULL,
  `faculty` varchar(255) DEFAULT NULL,
  `failed_login_attempts` int DEFAULT NULL,
  `first_name` varchar(255) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `last_name` varchar(255) NOT NULL,
  `locked_at` datetime(6) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `password_change_required` bit(1) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `program` varchar(255) DEFAULT NULL,
  `role` varchar(255) NOT NULL,
  `student_id` varchar(255) DEFAULT NULL,
  `university` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` varchar(255) NOT NULL,
  `verification_token` varchar(255) DEFAULT NULL,
  `course` varchar(255) DEFAULT NULL,
  `batch` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKob8kqyqqgmefl0aco34akdtpe` (`email`),
  UNIQUE KEY `UKa3imlf41l37utmxiquukk8ajc` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (15,_binary '',_binary '',_binary '',NULL,'2025-12-27 05:35:49.000000',_binary '',NULL,'admin@elearning.com',NULL,NULL,_binary '',NULL,NULL,'Abrham','2026-01-22 20:03:37.420939','tesfa',NULL,'abrham123',NULL,NULL,NULL,NULL,'ADMIN',NULL,NULL,'2026-01-22 20:03:37.423462','ADMIN001',NULL,NULL,NULL),(19,_binary '',_binary '',_binary '','poly','2025-12-27 05:45:38.000000',_binary '','Computer Science','abera@elearning.com',NULL,NULL,_binary '','computing',NULL,'abenezer','2026-01-22 19:39:20.938400','abera',NULL,'teacher123',NULL,'tesfaabrham299@gmail.com',NULL,'bsc','TEACHER',NULL,'bahirdar university','2026-01-22 19:39:20.943460','TEACHER002',NULL,'AP',NULL),(25,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-27 19:52:55.987790',_binary '','Electrical Engineering','beti@gmail.com',_binary '\0',NULL,_binary '','Electrical & Computer Engineering',0,'beti','2026-01-22 13:13:58.691068','adane',NULL,'beti12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 13:13:58.696957','be12',NULL,NULL,NULL),(26,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-27 19:54:07.605492',_binary '','Computer Science','alemnew@gmail.com',_binary '\0',NULL,_binary '','Computing',0,'beti','2026-01-22 18:40:06.303784','alemnew',NULL,'alemnew',_binary '\0',NULL,'http://localhost:8080/uploads/1e5c06ec-50d2-4f34-bb25-3b838f10f973_photo_2026-01-15_04-14-25.jpg','BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 18:40:06.303784','al12',NULL,NULL,NULL),(27,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-27 20:21:42.510493',_binary '','Software Engineering','aweke@gmail.com',_binary '\0',NULL,_binary '','Computing',0,'aweke','2025-12-27 21:17:41.304492','tigab',NULL,'aweke12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2025-12-27 21:17:41.306706','aw12',NULL,NULL,NULL),(28,_binary '',_binary '',_binary '','Zenzelima','2025-12-28 10:40:03.718226',_binary '','Plant Protection','geleta@gmail.com',_binary '\0',NULL,_binary '','Plant Science',0,'geleta','2025-12-28 12:10:13.278630','tamene',NULL,'geleta12',_binary '\0',NULL,NULL,'PhD','STUDENT',NULL,'Bahir Dar University','2025-12-28 12:10:13.291953','BDU1504859',NULL,NULL,NULL),(29,_binary '',_binary '',_binary '',NULL,'2025-12-28 01:05:16.000000',_binary '',NULL,'dagne@elearning.com',NULL,NULL,_binary '',NULL,NULL,'dagne','2026-01-22 20:18:19.309771','abathun',NULL,'abathun123',NULL,NULL,NULL,NULL,'ADMIN',NULL,NULL,'2026-01-22 20:18:19.312238','ADMIN002',NULL,NULL,NULL),(30,_binary '',_binary '',_binary '','Selam','2025-12-28 12:22:15.703233',_binary '','Textile Production','alem@gmail.com',_binary '\0',NULL,_binary '','Textile Engineering',0,'alem','2025-12-28 12:22:38.836900','seged',NULL,'alem12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2025-12-28 12:22:38.836900','bdu12345',NULL,NULL,NULL),(32,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-28 12:35:20.251527',_binary '','Computer Science','atrsaw@gmail.com',_binary '\0',NULL,_binary '','Computing',0,'atrsaw','2026-01-22 13:00:42.235325','aweke',NULL,'atrsaw12',_binary '\0',NULL,NULL,'BSc','TEACHER',NULL,'Bahir Dar University','2026-01-22 13:00:42.239933','bdu321',NULL,'AP',NULL),(33,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-28 13:12:45.318018',_binary '','Computer Science','dagne@gmail.com',_binary '\0',NULL,_binary '','Computing',0,'dagne','2026-01-22 19:42:31.956247','abathun',NULL,'dagne12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 19:42:31.957665','bdu4321',NULL,NULL,NULL),(36,_binary '',_binary '',_binary '','Main Campus','2025-12-28 07:58:42.000000',_binary '','Administration','abrham@elearning.com',_binary '\0',NULL,_binary '','Administration',0,'System',NULL,'Administrator',NULL,'$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',_binary '\0',NULL,NULL,NULL,'ADMIN',NULL,'E-Learning University','2025-12-28 07:58:42.000000','ADMIN003',NULL,NULL,NULL),(37,_binary '',_binary '',_binary '','Selam','2025-12-28 21:32:09.651770',_binary '','Garment Design','selam1@gmail.com',_binary '\0',NULL,_binary '','Fashion Design',0,'gebre ','2026-01-22 13:02:16.334949','selam',NULL,'selam123',_binary '\0',NULL,NULL,'BSc','TEACHER',NULL,'Bahir Dar University','2026-01-22 13:02:16.369779','bdu001',NULL,'introduction to garment ',NULL),(38,_binary '',_binary '',_binary '','Selam','2025-12-28 21:37:45.136008',_binary '','Garment','keneni@gmail.com',_binary '\0',NULL,_binary '','Fashion Design',0,'nahom','2025-12-28 21:38:08.949398','keneni',NULL,'nahom123',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 18:02:18.020414','bdu002',NULL,NULL,NULL),(39,_binary '',_binary '',_binary '','Poly(BiT)','2025-12-28 21:39:43.191457',_binary '','Civil Engineering','verbal@gmail.com',_binary '\0',NULL,_binary '','Civil & Water Resource Engineering',0,'verbal','2026-01-22 19:25:04.738422','colmun',NULL,'verbal123',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 19:25:04.741299','bdu003',NULL,NULL,NULL),(41,_binary '',_binary '',_binary '','Poly(BiT)','2026-01-22 19:15:37.004657',_binary '','Electrical Engineering','hagere@gmail.com',_binary '\0',NULL,_binary '','Electrical & Computer Engineering',0,'hagere','2026-01-22 19:41:10.722429','selam',NULL,'hagere12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 19:41:10.724824','bdu3452',NULL,NULL,NULL),(42,_binary '',_binary '',_binary '','Poly(BiT)','2026-01-22 19:44:15.189026',_binary '','Mechanical Engineering','nigusu@gmail.com',_binary '\0',NULL,_binary '','Mechanical & Industrial Engineering',0,'ngusu','2026-01-22 19:49:33.489343','minale',NULL,'nigusu12',_binary '\0',NULL,NULL,'BSc','STUDENT',NULL,'Bahir Dar University','2026-01-22 19:49:33.490348','BDU15048593',NULL,NULL,NULL),(43,_binary '',_binary '',_binary '','Poly(BiT)','2026-01-22 19:46:58.332038',_binary '','Mechanical Engineering','siraneshe@gmail.com',_binary '\0',NULL,_binary '','Mechanical & Industrial Engineering',0,'sraneshe','2026-01-22 19:47:41.480293','m',NULL,'siraneshe12',_binary '\0',NULL,NULL,'BSc','TEACHER',NULL,'Bahir Dar University','2026-01-22 19:47:41.482334','siraneshe12',NULL,'machine',NULL);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22 10:37:49
