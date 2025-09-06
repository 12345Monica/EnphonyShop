CREATE DATABASE  IF NOT EXISTS `shop_online_manager_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `shop_online_manager_db`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: shop_online_manager_db
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `commands`
--

DROP TABLE IF EXISTS `commands`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commands` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `deleted` bit(1) NOT NULL,
  `details` text NOT NULL,
  `payment_status` enum('CANCELLED','CONFIRMED','PENDING','REJECTED') DEFAULT NULL,
  `total` double NOT NULL,
  `customer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK2q4ikcys21qcquhxcxsjajm56` (`customer_id`),
  CONSTRAINT `FK2q4ikcys21qcquhxcxsjajm56` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commands`
--

LOCK TABLES `commands` WRITE;
/*!40000 ALTER TABLE `commands` DISABLE KEYS */;
INSERT INTO `commands` VALUES (1,'2025-08-23',_binary '\0','home','PENDING',1100,1),(2,'2025-08-24',_binary '','chitara electrica\n','PENDING',8800,1),(3,'2025-08-24',_binary '','set tobe ','PENDING',1100,1),(4,'2025-08-24',_binary '\0','','PENDING',2200.99,1),(5,'2025-08-24',_binary '\0','ugkufygiylylk','PENDING',8800,1),(6,'2025-09-06',_binary '\0','','PENDING',8800,1),(7,'2025-09-06',_binary '\0','','PENDING',2200.99,1);
/*!40000 ALTER TABLE `commands` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commands_products`
--

DROP TABLE IF EXISTS `commands_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commands_products` (
  `command_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  KEY `FKql5521art8gmvf5ylg7ca427s` (`product_id`),
  KEY `FK45hfrj12aky6jkdkwbim2c707` (`command_id`),
  CONSTRAINT `FK45hfrj12aky6jkdkwbim2c707` FOREIGN KEY (`command_id`) REFERENCES `commands` (`id`),
  CONSTRAINT `FKql5521art8gmvf5ylg7ca427s` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commands_products`
--

LOCK TABLES `commands_products` WRITE;
/*!40000 ALTER TABLE `commands_products` DISABLE KEYS */;
INSERT INTO `commands_products` VALUES (1,2),(2,1),(3,2),(4,3),(5,1),(6,1),(7,3);
/*!40000 ALTER TABLE `commands_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_url` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `images`
--

LOCK TABLES `images` WRITE;
/*!40000 ALTER TABLE `images` DISABLE KEYS */;
INSERT INTO `images` VALUES (8,'https://www.mcmusic.ro/38675-large_default/ibanez-jem77vp-wh-chitara-electrica.jpg'),(9,'data:image/jpeg;base64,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'),(10,'data:image/jpeg;base64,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'),(11,'data:image/jpeg;base64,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Z1Wcdg0xEMsEgukyMjfBgQf86Dk+lXsVh2ikeN/SjZkb4qSD+4qzRVKVWlBcqopVRRHs4Ri+oxEE2topY3Nu5XDH9ga6lwx0YdxvXJ9tK6c6JY3r8LhZec0MZP8AiKC//leipY18mvo18miKVWqUoK1W9fNKD7vS9fN6reg8/EMBFiE6uZM63BGpBVhsysNVPiO814sL0awqMZAjNMWz9a8jO4a1gy5jYWHK1qlaXrOWGOXcWZWdMM410piws3UY7CyA7rIqJJFIntrcgjxWxsflWtOnXCYYsQuIwtnw+Pjd4z2iFl2cDmtrgi+xJHK1bu6RcChx+HMMuhGqPbVG7x4ciOf0Nad6QcFxkedcUZlaJ8wchjC19Lq3o3I5aEgbXFhxw8Mwv+XXLye05YjhuHPIsh9KSEFihOpXdjfnz+hqUgxKxtHJAMwlRkmhcXUEDXfTUH/PvpjHu4LrlYDKzL63ftoQVIFS3AujWIxhCRRo0a2BcELlHeb6k/U13ckdwSMRSRqA8jg/G7bDKBt/7rfnAsIywoG0JFyO4mvD0W6JwYBeyXZ3tmZyDtyFgLDwqbeTu0oi2wr5NVJr5qhVRVKqKCor6XevkVY4jjUw8Ms8hskKM5+Ci9vjyoOaemNvzHHZdvxM/wD+jX/eoer2KnaSR5H1aRmZvixJP7mrNFKUpQXRVa375hcH/fcV/TH/ALaeYXB/33Ff0x/7aI0GK3t5JMd1nDY1vrh5JIz/AFdYv7OPpV/zDYP++4r+mP8A21k3RHydQ8NWVI8TNIsrK1nCaECxIsBuLfSipGTe/fr9atGpgcJWwGdtPAVT8nX22+goiHqtS/5Ovtt9BT8nX22+goIilS/5Ovtt9BT8nX22+goIilS/5Ovtt9BT8nX22+goIilS/wCTr7bfQU/J19tvoKCKU1bxUCSo0cih43BDKwuCDyNTP5Ovtt9BVfyhfbb6Cg1JB5NLYtryn8ILMgJGbfVD8O/ut41sLBYKHDqEiijRbeooX5m3Opn8oX22+gp+UL7bfQUVFM9fBNS/5Ovtt9BT8mX22+goiGNUqZ/Jl9tvoKfky+230FBDVUVMfkq+230FPyZfbb6CgiRWp/LP0qFhw6Frm4acg7W1SL43sx+C+NbrxHBMyMqTNGxBAcKpKk8wDoSPGtdy+QjCOxZsdjGZiSSRGSSTckkjUk0Vz3VK6C8weC/vmK/pj/208weC/vmK/pj+1Bz7SugfMHgv75iv6Y/tVaDb1KUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoFKUoP//Z'),(13,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/products/5511109_big.jpg'),(14,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/VAD306_c-jpg_square.jpg'),(15,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/VAD306_h-jpg_square.jpg'),(16,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/products/2103403_big.jpg'),(17,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/SP-700-bag_square.jpg'),(18,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/SP-700-acc_square.jpg'),(19,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/SPC-700-1_square.jpg'),(20,''),(25,'https://8dio.com/cdn/shop/products/soloclarinetpdphero.png?v=1652058824'),(26,'https://gomagcdn.ro/domains/instrumentemuzica.ro/files/product/original/clarinet-yamaha-ycl-450-452-2045.jpg'),(27,'https://m.media-amazon.com/images/I/91WzIwigvPL.jpg'),(28,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/gallery/korg_pa5x76_2_square.jpg'),(29,'https://www.docom.ro/userfiles/28e2456a-e75d-4601-a71b-fb7f101b2166/products/11967421_product.jpg'),(30,'https://www.docom.ro/sintetizator-korg-pa-5x-76-clape#lg=1&slide=2'),(31,'https://s13emagst.akamaized.net/products/19170/19169699/images/res_9198eb3df93026935f76a39fea4636a3.jpg'),(32,'https://www.mcmusic.ro/28069-large_default/longocampo-violins-vioara-cu-toc-34.jpg'),(33,'https://geepas.ro/wp-content/uploads/2020/10/model-vioara-magazin-online.jpg'),(34,'');
/*!40000 ALTER TABLE `images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `deleted` bit(1) NOT NULL,
  `description` text NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,_binary '\0','The Ibanez JEM/UV series models are designed to stand out.  The first JEM series guitars appeared in the mid-to-late 1980s and have since become legendary. The JEM series features many distinctive features. These include the famous Ibanez monkey-grip neck, 24-fret Wizard, jumbo frets, a two-piece tremolo system, and in this case, the stunning White finish.  Steve has long been a fan of DiMarzio pickups, so the Steve Vai signature Ibanez JEM77VP model comes equipped with two DiMarzio Evolution humbuckers in the bridge and neck positions, and a DiMarzio Evolution single-coil in the middle position.',' Electric guitar-Ibanez JEM7VP-WH Premium Steve',8800),(2,_binary '\0','Pad-uri de tobe confecționate din lemn cu adâncime mică oferă un rebound realistic și ocupă puțin spațiu Cinele cu design ergonomic și natural Cuprinde 310 sunete 50 de preseturi de tobe 40 de kit-uri de utilizator Cuprinde Functia \"Coach\" Cuprinde tehnologia de modulare sonoră prismatică Cuprinde tehnologia Bluetooth v4.2 Setul vine echipat cu modulul de tobe TD-17 Posibilitatea de import de sample-uri WAV cu ajutorul cardului SD/HC Funcția Quick Record Conectori:','Set tobe electronice Roland VAD 306',1100),(3,_binary '\0','Saxofon sopran curbat, sopranina, Sib (Bb), J.Michael SPC-700, nivel student, cu palnie din doua piese, din alama galbena, finisaj lacuit, mustiuc inclus, bratara aurie, rezonatoare metalice, cu cutie de protectie si transport.','Saxofon sopran curbat, sopranina J.Michael SPC-700S',2200.99),(4,_binary '\0',' Seria Claire Woodwind este o colecție de instrumente de suflat din lemn, cu sample-uri detaliate, cu cei mai buni soliști virtuozi de suflat din lemn, sample-ați încercat vreodată. Acestea sunt instrumente extrem de ușor de cântat, pline de emoție adevărată, cu un comportament natural și echilibrat. Clarinet Virtuoso este cel mai expresiv, ușor de cântat și realist clarinet încercat vreodată. Clarinet Virtuoso a fost înregistrat într-o sală simfonică și conține trei poziții de microfon (Aproape, Decca, Departe). Nucleul clarinetului este sistemul său legato extrem de avansat, care conține atât legato lent, cât și rapid. Sistemul legato vă permite să cântați legato cu arcuri pasionale, sustain-uri.','Clarinet Melancolic',1700),(5,_binary '\0','Pa5X este noua nava amiral a seriei KORG Professional Arranger, si redefineste clapa cu aranjor. Complet reproiectata, cu un motor de sunet de ultima generatie si o interfata pentru utilizator simplificata si colorata, Pa5X iti ofera o experienta sonica unica si uimitor de bogata, care te inspira sa creezi si sa interpretezi!  Pa5X vine dotata cu mii de Sounds ce te vor inspira si sute de Styles, toate accesibile instantaneu prin interfata simplificata si prietenoasa. Un panou frontal complet nou, ce prezinta sectiunile personalizabile Pad Matrix si Mixer, butoane LED multicolore si un ecran urias cu inclinatie ajustabila iti permit controlul absolut asupra creatiilor tale muzicale in fiecare moment. Pa5X exceleaza atat ca instrument live, cat si ca un puternic si creativ instrument de studio, si astfel iti permite sa gasesti sunetul ideal pentru tine, indiferent unde te poarta muzica.','Sintetizator Korg PA-5X 76 clape',1952),(6,_binary '','- vioara 3/4 prezavuta cu 4 corzi; - corp din lemn; - top din plastic; - laterale si spate din lemn; - sacaz (colofoniu); - barbie din plastic; - dimensiune: 55 cm.','Vioara clasica din lemn, 3/4',100);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_images`
--

DROP TABLE IF EXISTS `products_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_images` (
  `product_id` bigint NOT NULL,
  `images_id` int NOT NULL,
  UNIQUE KEY `UK68u3rm4tfmsixwa8nyfjg36xa` (`images_id`),
  KEY `FKgt41wyswrex82sy6iwdup2eak` (`product_id`),
  CONSTRAINT `FK1y02706a7p37urafhqnn3c0l9` FOREIGN KEY (`images_id`) REFERENCES `images` (`id`),
  CONSTRAINT `FKgt41wyswrex82sy6iwdup2eak` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_images`
--

LOCK TABLES `products_images` WRITE;
/*!40000 ALTER TABLE `products_images` DISABLE KEYS */;
INSERT INTO `products_images` VALUES (1,8),(1,9),(1,10),(1,11),(2,13),(2,14),(2,15),(3,16),(3,17),(3,18),(3,19),(3,20),(4,25),(4,26),(4,27),(5,28),(5,29),(5,30),(6,31),(6,32),(6,33),(6,34);
/*!40000 ALTER TABLE `products_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` text NOT NULL,
  `deleted` bit(1) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `user_role` enum('ADMIN','CUSTOMER') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin',_binary '\0','admin@admin.com','admin test','$2a$10$og.NpY22OrLd..3QwZWtYeKRlFQS4PnUPyygNP2SYdzvCRd13DbnO','0732965073','CUSTOMER'),(2,'admin2',_binary '','admin@admin2.com','Emanuel','$2a$10$hJBqIaxG0T9rHBdyDqFh9OWbHgbKQWtuDCXTDfx2pQzCmef65GJTG','0743968465','CUSTOMER'),(3,'admin3',_binary '\0','admin@admin3.com','Andreea','$2a$10$WyVdfedojStaMTXemQqJuus51pa1KjvERuqPjDG1RaHZo/0TCxt8u','0726839466','CUSTOMER'),(4,'admin4',_binary '','admin@admin4.com','Cristian','$2a$10$MT7itEyGWhdCWPl3nPvPiOESVyD2SiLfw6xw2GBwhne98zckbqMeC','0726849966','CUSTOMER');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'shop_online_manager_db'
--

--
-- Dumping routines for database 'shop_online_manager_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-06 14:38:52
