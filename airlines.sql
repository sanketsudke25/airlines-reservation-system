-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: airline_reservation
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
-- Table structure for table `aircraft`
--

DROP TABLE IF EXISTS `aircraft`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aircraft` (
  `aircraft_id` int NOT NULL,
  `registration_number` varchar(20) DEFAULT NULL,
  `model` varchar(30) DEFAULT NULL,
  `seating_capacity` int DEFAULT NULL,
  `airline_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`aircraft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aircraft`
--

LOCK TABLES `aircraft` WRITE;
/*!40000 ALTER TABLE `aircraft` DISABLE KEYS */;
INSERT INTO `aircraft` VALUES (1,'vt-anb','airbus a320',180,'air india'),(2,'vt-alm','boeing 787',256,'air india'),(3,'vt-ixx','airbus a320 neo',186,'indigo'),(4,'vt-itk','airbus a321',220,'indigo'),(5,'vt-vta','boeing 737',189,'vistara'),(6,'vt-vtb','airbus a320',180,'vistara'),(7,'vt-goc','airbus a320',180,'goair'),(8,'vt-goe','airbus a321',220,'goair'),(9,'vt-akq','boeing 737 max',189,'akasa'),(10,'vt-akr','boeing 737 max',189,'akasa'),(11,'vt-anp','airbus a321',220,'air india'),(12,'vt-inq','airbus a319',144,'indigo'),(13,'vt-vtc','airbus a321',221,'vistara'),(14,'vt-anr','boeing 777',300,'air india'),(15,'vt-inx','airbus a320',180,'indigo'),(16,'vt-ana','airbus a350',325,'air india'),(17,'vt-ina','atr 72',70,'indigo'),(18,'vt-vtd','boeing 787',256,'vistara'),(19,'vt-gof','airbus a320 neo',186,'goair'),(20,'vt-akk','boeing 737 max',189,'akasa'),(21,'vt-anx','airbus a319',144,'air india');
/*!40000 ALTER TABLE `aircraft` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int NOT NULL,
  `booking_date` date DEFAULT NULL,
  `seat_number` varchar(5) DEFAULT NULL,
  `booking_status` varchar(20) DEFAULT NULL,
  `passenger_id` int DEFAULT NULL,
  `flight_id` int DEFAULT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `passenger_id` (`passenger_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passenger` (`passenger_id`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (1,'2025-12-24','12A','confirmed',1,1),(2,'2025-12-28','12B','cancelled',2,1),(3,'2026-01-05','14C','confirmed',3,2),(4,'2025-12-30','10A','confirmed',4,3),(5,'2026-01-10','10B','cancelled',5,3),(6,'2025-12-26','8A','confirmed',6,4),(7,'2026-01-12','8B','confirmed',7,4),(8,'2026-01-02','15A','cancelled',8,5),(9,'2026-01-18','15B','confirmed',9,5),(10,'2025-12-27','20A','confirmed',10,6),(11,'2026-01-20','20B','cancelled',11,6),(12,'2026-01-03','18A','confirmed',12,7),(13,'2026-01-22','18B','confirmed',13,7),(14,'2025-12-29','6A','cancelled',14,8),(15,'2026-01-15','6B','confirmed',15,8),(16,'2026-01-04','9A','confirmed',16,9),(17,'2026-01-25','9B','confirmed',17,9),(18,'2025-12-31','2A','confirmed',18,10),(19,'2026-01-17','2B','cancelled',19,10),(20,'2026-01-08','22A','confirmed',20,11),(21,'2026-01-28','22B','confirmed',21,11);
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `crew`
--

DROP TABLE IF EXISTS `crew`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `crew` (
  `crew_id` int NOT NULL,
  `crew_name` varchar(50) DEFAULT NULL,
  `crew_role` varchar(20) DEFAULT NULL,
  `contact` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`crew_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `crew`
--

LOCK TABLES `crew` WRITE;
/*!40000 ALTER TABLE `crew` DISABLE KEYS */;
INSERT INTO `crew` VALUES (1,'Virat Kohli','Pilot','9123000001'),(2,'Rohit Sharma','Pilot','9123000002'),(3,'Ajay Kulkarni','Co-Pilot','9123000003'),(4,'Sandeep Patil','Co-Pilot','9123000004'),(5,'Harish Saxena','Pilot','9123000005'),(6,'Neenal Bhatt','Cabin Crew','9123000006'),(7,'Ishika Roy','Cabin Crew','9123000007'),(8,'Tanvi Shinde','Cabin Crew','9123000008'),(9,'Palavi Desai','Cabin Crew','9123000009'),(10,'Naveen Acharya','Pilot','9123000010'),(11,'Ruchika Sen','Cabin Crew','9123000011'),(12,'Ankit Mehra','Co-Pilot','9123000012'),(13,'Chetan Vora','Co-Pilot','9123000013'),(14,'Bhavesh Rathi','Pilot','9123000014'),(15,'Kunal Joshi','Cabin Crew','9123000015'),(16,'Sanjay Bhosale','Pilot','9123000016'),(17,'Komal Shetty','Cabin Crew','9123000017'),(18,'Deepak Pandey','Co-Pilot','9123000018'),(19,'Aarti Patil','Cabin Crew','9123000019'),(20,'Nikhil More','Co-Pilot','9123000020'),(21,'Rahul Verma','Pilot','9123009831');
/*!40000 ALTER TABLE `crew` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fare`
--

DROP TABLE IF EXISTS `fare`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fare` (
  `fare_id` int NOT NULL,
  `seat_class` varchar(20) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `flight_id` int DEFAULT NULL,
  PRIMARY KEY (`fare_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `fare_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fare`
--

LOCK TABLES `fare` WRITE;
/*!40000 ALTER TABLE `fare` DISABLE KEYS */;
INSERT INTO `fare` VALUES (1,'Economy',4500.00,1),(2,'Business',8500.00,2),(3,'Economy',4800.00,3),(4,'Business',9000.00,4),(5,'Economy',5200.00,5),(6,'Business',9800.00,6),(7,'Economy',5000.00,7),(8,'Business',12000.00,8),(9,'Economy',6500.00,9),(10,'Business',12500.00,10),(11,'Economy',7200.00,11),(12,'Business',13800.00,12),(13,'Economy',7600.00,13),(14,'Business',14200.00,14),(15,'Economy',8000.00,15),(16,'Business',30000.00,16),(17,'Economy',14000.00,17),(18,'Business',32000.00,18),(19,'Economy',15500.00,19),(20,'Business',13500.00,20),(21,'Economy',5800.00,21);
/*!40000 ALTER TABLE `fare` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight`
--

DROP TABLE IF EXISTS `flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight` (
  `flight_id` int NOT NULL,
  `flight_num` varchar(10) DEFAULT NULL,
  `origin` varchar(30) DEFAULT NULL,
  `destination` varchar(30) DEFAULT NULL,
  `departure_time` time DEFAULT NULL,
  `arrival_time` time DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `aircraft_id` int DEFAULT NULL,
  PRIMARY KEY (`flight_id`),
  KEY `aircraft_id` (`aircraft_id`),
  CONSTRAINT `flight_ibfk_1` FOREIGN KEY (`aircraft_id`) REFERENCES `aircraft` (`aircraft_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight`
--

LOCK TABLES `flight` WRITE;
/*!40000 ALTER TABLE `flight` DISABLE KEYS */;
INSERT INTO `flight` VALUES (1,'ai101','delhi','mumbai','06:00:00','08:10:00','on time',1),(2,'6e301','pune','bengaluru','07:30:00','09:00:00','on time',6),(3,'ai201','mumbai','delhi','07:00:00','09:15:00','on time',4),(4,'uk401','delhi','goa','10:00:00','12:30:00','delayed',8),(5,'g8401','mumbai','ahmedabad','06:45:00','08:00:00','on time',10),(6,'ai102','delhi','mumbai','09:00:00','11:10:00','on time',2),(7,'6e910','pune','nagpur','15:20:00','16:50:00','on time',16),(8,'ai303','delhi','chennai','05:50:00','08:40:00','on time',12),(9,'uk999','mumbai','london','01:45:00','11:50:00','on time',18),(10,'ai777','delhi','kolkata','16:30:00','18:45:00','delayed',14),(11,'qp701','delhi','bangalore','21:00:00','23:30:00','on time',20),(12,'g8402','mumbai','ahmedabad','19:15:00','20:30:00','on time',11),(13,'ai202','mumbai','delhi','14:00:00','16:20:00','on time',5),(14,'6e302','pune','bengaluru','13:30:00','15:00:00','on time',7),(15,'ai304','delhi','chennai','20:00:00','22:45:00','on time',13),(16,'ai909','delhi','london','02:00:00','12:30:00','on time',19),(17,'uk402','delhi','goa','16:00:00','18:30:00','on time',9),(18,'ai103','delhi','mumbai','18:00:00','20:15:00','delayed',3),(19,'ai778','delhi','kolkata','21:00:00','23:15:00','on time',15),(20,'6e911','pune','nagpur','18:00:00','19:30:00','on time',17),(21,'ai505','jaipur','delhi','06:10:00','07:05:00','on time',21);
/*!40000 ALTER TABLE `flight` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flight_crew`
--

DROP TABLE IF EXISTS `flight_crew`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flight_crew` (
  `flight_id` int NOT NULL,
  `crew_id` int NOT NULL,
  `duty_type` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`flight_id`,`crew_id`),
  KEY `crew_id` (`crew_id`),
  CONSTRAINT `flight_crew_ibfk_1` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`),
  CONSTRAINT `flight_crew_ibfk_2` FOREIGN KEY (`crew_id`) REFERENCES `crew` (`crew_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flight_crew`
--

LOCK TABLES `flight_crew` WRITE;
/*!40000 ALTER TABLE `flight_crew` DISABLE KEYS */;
INSERT INTO `flight_crew` VALUES (1,1,'1'),(2,2,'2'),(3,3,'3'),(4,4,'4'),(5,5,'5'),(6,6,'6'),(7,7,'7'),(8,8,'8'),(9,9,'9'),(10,10,'10'),(11,11,'11'),(12,12,'12'),(13,13,'13'),(14,14,'14'),(15,15,'15'),(16,16,'16'),(17,17,'17'),(18,18,'18'),(19,19,'19'),(20,20,'20'),(21,21,'21');
/*!40000 ALTER TABLE `flight_crew` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itinerary`
--

DROP TABLE IF EXISTS `itinerary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itinerary` (
  `itinerary_id` int NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `itinerary_status` varchar(20) DEFAULT NULL,
  `passenger_id` int DEFAULT NULL,
  PRIMARY KEY (`itinerary_id`),
  KEY `passenger_id` (`passenger_id`),
  CONSTRAINT `itinerary_ibfk_1` FOREIGN KEY (`passenger_id`) REFERENCES `passenger` (`passenger_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itinerary`
--

LOCK TABLES `itinerary` WRITE;
/*!40000 ALTER TABLE `itinerary` DISABLE KEYS */;
INSERT INTO `itinerary` VALUES (1,'2025-01-05','2025-01-06','confirmed',1),(2,'2025-01-07','2025-01-08','confirmed',2),(3,'2025-01-10','2025-01-11','completed',3),(4,'2025-01-12','2025-01-13','confirmed',4),(5,'2025-01-15','2025-01-16','cancelled',5),(6,'2025-01-18','2025-01-19','confirmed',6),(7,'2025-01-20','2025-01-21','completed',7),(8,'2025-01-23','2025-01-24','confirmed',8),(9,'2025-01-26','2025-01-27','confirmed',9),(10,'2025-01-28','2025-01-29','cancelled',10),(11,'2025-02-02','2025-02-03','confirmed',11),(12,'2025-02-05','2025-02-06','completed',12),(13,'2025-02-08','2025-02-09','confirmed',13),(14,'2025-02-11','2025-02-12','confirmed',14),(15,'2025-02-14','2025-02-15','cancelled',15),(16,'2025-02-17','2025-02-18','confirmed',16),(17,'2025-02-20','2025-02-21','completed',17),(18,'2025-02-23','2025-02-24','confirmed',18),(19,'2025-02-26','2025-02-27','confirmed',19),(20,'2025-02-28','2025-03-01','cancelled',20),(21,'2025-03-03','2025-03-04','confirmed',21);
/*!40000 ALTER TABLE `itinerary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itinerary_flight`
--

DROP TABLE IF EXISTS `itinerary_flight`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itinerary_flight` (
  `itinerary_flight_id` int NOT NULL,
  `itinerary_id` int DEFAULT NULL,
  `flight_id` int DEFAULT NULL,
  `sequence_no` int DEFAULT NULL,
  `travel_date` date DEFAULT NULL,
  PRIMARY KEY (`itinerary_flight_id`),
  KEY `itinerary_id` (`itinerary_id`),
  KEY `flight_id` (`flight_id`),
  CONSTRAINT `itinerary_flight_ibfk_1` FOREIGN KEY (`itinerary_id`) REFERENCES `itinerary` (`itinerary_id`),
  CONSTRAINT `itinerary_flight_ibfk_2` FOREIGN KEY (`flight_id`) REFERENCES `flight` (`flight_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itinerary_flight`
--

LOCK TABLES `itinerary_flight` WRITE;
/*!40000 ALTER TABLE `itinerary_flight` DISABLE KEYS */;
INSERT INTO `itinerary_flight` VALUES (1,1,1,1,'2025-01-10'),(2,2,2,1,'2025-01-12'),(3,3,3,1,'2025-01-15'),(4,4,4,1,'2025-01-18'),(5,5,5,1,'2025-01-20'),(6,6,6,1,'2025-02-02'),(7,7,7,1,'2025-02-05'),(8,8,8,1,'2025-02-08'),(9,9,9,1,'2025-02-10'),(10,10,10,1,'2025-02-15'),(11,11,1,1,'2025-03-01'),(12,12,2,1,'2025-03-05'),(13,13,3,1,'2025-03-10'),(14,14,4,1,'2025-03-15'),(15,15,5,1,'2025-03-20'),(16,16,6,1,'2025-04-02'),(17,17,7,1,'2025-04-06'),(18,18,8,1,'2025-04-10'),(19,19,9,1,'2025-04-15'),(20,20,10,1,'2025-04-20'),(21,21,3,1,'2025-05-01');
/*!40000 ALTER TABLE `itinerary_flight` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `passenger`
--

DROP TABLE IF EXISTS `passenger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `passenger` (
  `passenger_id` int NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `seat_preference` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`passenger_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `passenger`
--

LOCK TABLES `passenger` WRITE;
/*!40000 ALTER TABLE `passenger` DISABLE KEYS */;
INSERT INTO `passenger` VALUES (1,'Sanket Sudke','9876543210','sanket@gmail.com','window'),(2,'Ovi Patil','9876543211','ovi@gmail.com','aisle'),(3,'Rahul Sharma','9876543212','rahul@gmail.com','middle'),(4,'Amit Verma','9876543213','amit@gmail.com','window'),(5,'Neha Singh','9876543214','neha@gmail.com','aisle'),(6,'Rohit Kulkarni','9876543215','rohit@gmail.com','middle'),(7,'Anjali Yadav','9876543216','anjali@gmail.com','window'),(8,'Kiran Joshi','9876543217','kiran@gmail.com','aisle'),(9,'Sneha Pawar','9876543218','sneha@gmail.com','middle'),(10,'Vikas Mehta','9876543219','vikas@gmail.com','window'),(11,'Swati Jadhav','9876543220','swati@gmail.com','aisle'),(12,'Arjun Nair','9876543221','arjun@gmail.com','window'),(13,'Priya Iyer','9876543222','priya@gmail.com','aisle'),(14,'Manish Gupta','9876543223','manish@gmail.com','middle'),(15,'Akash Mishra','9876543224','akash@gmail.com','window'),(16,'Riya Chopra','9876543225','riya@gmail.com','aisle'),(17,'Sanjay Bhosale','9876543226','sanjay@gmail.com','middle'),(18,'Komal Shetty','9876543227','komal@gmail.com','window'),(19,'Deepak Pandey','9876543228','deepak@gmail.com','aisle'),(20,'Aarti Patil','9876543229','aarti@gmail.com','window'),(21,'Nikhil More','9876543230','nikhil@gmail.com','middle');
/*!40000 ALTER TABLE `passenger` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL,
  `payment_date` date DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `payment_mode` varchar(20) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `booking_id` int DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `booking_id` (`booking_id`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,'2025-12-24',5450.00,'upi','paid',1),(2,'2025-12-28',5520.00,'card','refunded',2),(3,'2026-01-05',6180.00,'netbanking','paid',3),(4,'2025-12-30',4720.00,'upi','paid',4),(5,'2026-01-10',4890.00,'card','refunded',5),(6,'2025-12-26',5060.00,'upi','paid',6),(7,'2026-01-12',5140.00,'upi','paid',7),(8,'2026-01-02',4325.00,'card','failed',8),(9,'2026-01-18',4460.00,'upi','paid',9),(10,'2025-12-27',3920.00,'netbanking','paid',10),(11,'2026-01-20',4050.00,'card','refunded',11),(12,'2026-01-03',4580.00,'upi','paid',12),(13,'2026-01-22',4690.00,'upi','paid',13),(14,'2025-12-29',5280.00,'card','refunded',14),(15,'2026-01-15',5410.00,'upi','paid',15),(16,'2026-01-04',2180.00,'upi','paid',16),(17,'2026-01-25',2260.00,'netbanking','paid',17),(18,'2025-12-31',78250.00,'card','paid',18),(19,'2026-01-17',79500.00,'card','refunded',19),(20,'2026-01-08',6125.00,'upi','paid',20),(21,'2026-01-28',6280.00,'upi','paid',21);
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-02-20 18:49:09
