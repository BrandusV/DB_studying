-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: Faculdade
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `aluno`
--

DROP TABLE IF EXISTS `aluno`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno` (
  `id_aluno` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `data_nascimento` date DEFAULT NULL,
  `matricula` varchar(20) NOT NULL,
  `data_matricula` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_aluno`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno`
--

LOCK TABLES `aluno` WRITE;
/*!40000 ALTER TABLE `aluno` DISABLE KEYS */;
INSERT INTO `aluno` VALUES (1,'Joao Victor Santos','joao.santos@aluno.edu.br','(11) 91111-2222','2002-05-14','2023001','2023-02-01 03:00:00'),(2,'Fernanda Costa','fernanda.costa@aluno.edu.br','(11) 93333-4444','2001-11-30','2023002','2023-02-01 03:00:00'),(3,'Lucas Oliveira','lucas.oliveira@aluno.edu.br',NULL,'2003-03-22','2023003','2023-02-01 03:00:00'),(4,'Beatriz Rocha','beatriz.rocha@aluno.edu.br','(21) 95555-6666','2002-08-08','2022001','2022-02-10 03:00:00'),(5,'Gabriel Ferreira','gabriel.ferreira@aluno.edu.br','(11) 97777-8888','2000-12-01','2021001','2021-02-15 03:00:00'),(6,'Isabela Martins','isabela.martins@aluno.edu.br',NULL,'2003-06-17','2023004','2023-02-01 03:00:00');
/*!40000 ALTER TABLE `aluno` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aluno_disciplina`
--

DROP TABLE IF EXISTS `aluno_disciplina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluno_disciplina` (
  `id_aluno` int NOT NULL,
  `id_disciplina` int NOT NULL,
  `data_inscricao` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `nota_final` decimal(4,2) DEFAULT NULL,
  PRIMARY KEY (`id_aluno`,`id_disciplina`),
  KEY `fk_ad_disciplina` (`id_disciplina`),
  CONSTRAINT `fk_ad_aluno` FOREIGN KEY (`id_aluno`) REFERENCES `aluno` (`id_aluno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ad_disciplina` FOREIGN KEY (`id_disciplina`) REFERENCES `disciplina` (`id_disciplina`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluno_disciplina`
--

LOCK TABLES `aluno_disciplina` WRITE;
/*!40000 ALTER TABLE `aluno_disciplina` DISABLE KEYS */;
INSERT INTO `aluno_disciplina` VALUES (1,1,'2023-02-10 03:00:00',8.50),(1,2,'2023-02-10 03:00:00',7.00),(2,1,'2023-02-10 03:00:00',9.00),(2,3,'2023-02-10 03:00:00',6.50),(3,1,'2023-02-10 03:00:00',NULL),(3,4,'2023-02-10 03:00:00',NULL),(4,2,'2022-02-15 03:00:00',8.00),(4,5,'2022-02-15 03:00:00',7.50),(5,4,'2021-02-20 03:00:00',9.50),(5,6,'2021-02-20 03:00:00',8.00),(6,1,'2023-02-10 03:00:00',NULL),(6,6,'2023-02-10 03:00:00',NULL);
/*!40000 ALTER TABLE `aluno_disciplina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `disciplina`
--

DROP TABLE IF EXISTS `disciplina`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `disciplina` (
  `id_disciplina` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `carga_horaria` int NOT NULL DEFAULT '60',
  `descricao` text,
  `id_professor` int DEFAULT NULL,
  PRIMARY KEY (`id_disciplina`),
  KEY `fk_disciplina_professor` (`id_professor`),
  CONSTRAINT `fk_disciplina_professor` FOREIGN KEY (`id_professor`) REFERENCES `professor` (`id_professor`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `disciplina`
--

LOCK TABLES `disciplina` WRITE;
/*!40000 ALTER TABLE `disciplina` DISABLE KEYS */;
INSERT INTO `disciplina` VALUES (1,'Banco de Dados I',60,'Fundamentos de modelagem e SQL.',1),(2,'Engenharia de Software',80,'Processos de desenvolvimento e qualidade de software.',2),(3,'Redes de Computadores',60,'Protocolos, topologias e infraestrutura de redes.',3),(4,'Inteligencia Artificial',80,'Algoritmos de IA, Machine Learning e aplicacoes.',4),(5,'Banco de Dados II',60,'Topicos avancados: NoSQL, tuning e administracao.',1),(6,'Programacao Web',60,'HTML, CSS, JavaScript e frameworks modernos.',NULL);
/*!40000 ALTER TABLE `disciplina` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professor`
--

DROP TABLE IF EXISTS `professor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professor` (
  `id_professor` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(50) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `disciplina` varchar(255) DEFAULT NULL,
  `data_admissao` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_professor`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professor`
--

LOCK TABLES `professor` WRITE;
/*!40000 ALTER TABLE `professor` DISABLE KEYS */;
INSERT INTO `professor` VALUES (1,'Ana Paula Mendes','ana.mendes@faculdade.edu.br','(11) 91234-5678','Banco de Dados','2018-03-01 03:00:00'),(2,'Carlos Eduardo Souza','carlos.souza@faculdade.edu.br','(11) 99876-5432','Engenharia de Software','2015-07-15 03:00:00'),(3,'Mariana Lima','mariana.lima@faculdade.edu.br',NULL,'Redes de Computadores','2020-01-10 03:00:00'),(4,'Roberto Alves','roberto.alves@faculdade.edu.br','(21) 98765-1234','Inteligencia Artificial','2019-08-22 03:00:00');
/*!40000 ALTER TABLE `professor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-25 19:12:45
