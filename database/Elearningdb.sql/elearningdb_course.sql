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
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `course_id` bigint NOT NULL AUTO_INCREMENT,
  `active` bit(1) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `credit` int NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `semester` int NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `program_id` bigint DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `file_url` varchar(255) DEFAULT NULL,
  `cover_page` varchar(255) DEFAULT NULL,
  `teacher_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`course_id`),
  KEY `FK20bxj7wdumcxexsd372porou2` (`program_id`),
  CONSTRAINT `FK20bxj7wdumcxexsd372porou2` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (1,_binary '','sof123','2025-12-27 19:08:45.938052',6,'internate programing ',2,'ip','2025-12-27 19:08:45.938052',NULL,'software',NULL,NULL,NULL),(3,_binary '','cao23','2025-12-28 11:46:20.337554',5,'computer organazation and architecture ',1,'CAO','2025-12-28 11:46:20.337554',NULL,'Computer Science','http://localhost:8080/uploads/35585022-9b5c-44fc-a8f8-c4986dcad83b_Computer%20and%20network%20security%20Assignment.pdf',NULL,NULL),(4,_binary '','ap1234','2025-12-28 13:34:17.576216',5,'about advancded network',2,'advanced network','2025-12-28 13:34:17.576216',NULL,'','http://localhost:8080/uploads/3f311f4a-ee9d-4e79-94ac-465aa82ecfae_Security-3%20(1).pdf',NULL,NULL),(6,_binary '','GART123','2025-12-28 21:34:50.517235',3,'introduction to garment design',2,'IGART','2025-12-28 21:34:50.517235',NULL,'Garment Design','http://localhost:8080/uploads/993474ed-2d34-4573-90ac-08d669545765_ALU_Design_Document2.pdf',NULL,NULL),(8,_binary '','ap2344_VID_1769086314846','2026-01-22 12:55:31.183258',6,'advanced programing ',2,'ap - Video','2026-01-22 12:55:31.183258',NULL,'Computer Science','http://localhost:8080/uploads/fbb39146-d927-4bbd-ac95-f202d0ae36a5_MissionImpossible1.mp4',NULL,NULL),(11,_binary '','GART123_VID_1769086983813','2026-01-22 13:04:12.630129',3,'introduction to garment design',2,'IGART - Video','2026-01-22 13:04:12.630129',NULL,'Garment Design','http://localhost:8080/uploads/02ac813f-1e33-4e00-8dc6-21d2638f1e15_The%20Last%20Kingdom%20S05E02%20HDTV%20x264%20-%20ProLover.mp4',NULL,NULL),(15,_binary '','sof11234','2026-01-22 18:38:01.125411',4,'introduction to software development ',1,'software  development','2026-01-22 18:38:01.125411',NULL,'Computer Science','http://localhost:8080/uploads/2e537d0c-3d8e-4599-a1ad-ca45edb4e8ca_cs%20exam%20reference.pdf',NULL,NULL),(16,_binary '','sof11234_VID_1769107115135','2026-01-22 18:38:43.481115',4,'introduction to software development ',1,'software  development - Video','2026-01-22 18:38:43.481115',NULL,'Computer Science','http://localhost:8080/uploads/7e7eaf33-76cb-4e5c-b22c-3d775afc0c5e_The%20Last%20Kingdom%20S05E02%20HDTV%20x264%20-%20ProLover.mp4',NULL,NULL),(17,_binary '','GART1233','2026-01-22 19:40:30.501962',4,'garment for coputer scince ',2,'garment ','2026-01-22 19:40:30.501962',NULL,'Computer Science','http://localhost:8080/uploads/c1d6b7b8-0011-472f-a46b-906dc70c35d3_CH_1.pdf',NULL,NULL),(18,_binary '','mach','2026-01-22 19:48:41.403787',4,'machine for mechanical enginnering ',2,'machine','2026-01-22 19:48:41.403787',NULL,'Mechanical Engineering','http://localhost:8080/uploads/b1658555-463f-4395-a876-ccff128aaf84_cs%20exam%20reference.pdf',NULL,NULL),(19,_binary '','mach_VID_1769111337253','2026-01-22 19:49:12.244991',4,'machine for mechanical enginnering ',2,'machine - Video','2026-01-22 19:49:12.244991',NULL,'Mechanical Engineering','http://localhost:8080/uploads/62e6b11b-dbb4-4563-aba9-f653b9ecede3_MissionImpossible2.mp4',NULL,NULL);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-22 10:37:51
