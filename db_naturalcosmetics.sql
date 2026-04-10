# HeidiSQL Dump 
#
# --------------------------------------------------------
# Host:                         127.0.0.1
# Database:                     db_naturalcosmetics
# Server version:               5.0.51b-community-nt
# Server OS:                    Win32
# Target compatibility:         ANSI SQL
# HeidiSQL version:             4.0
# Date/time:                    2022-05-09 21:32:20
# --------------------------------------------------------

/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ANSI,NO_BACKSLASH_ESCAPES';*/
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;*/


#
# Database structure for database 'db_naturalcosmetics'
#

CREATE DATABASE /*!32312 IF NOT EXISTS*/ "db_naturalcosmetics" /*!40100 DEFAULT CHARACTER SET latin1 */;

USE "db_naturalcosmetics";


#
# Table structure for table 'tbl_admin'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_admin" (
  "admin_id" int(11) NOT NULL auto_increment,
  "admin_username" varchar(50) NOT NULL,
  "admin_password" varchar(50) NOT NULL,
  PRIMARY KEY  ("admin_id")
) AUTO_INCREMENT=2;



#
# Dumping data for table 'tbl_admin'
#

LOCK TABLES "tbl_admin" WRITE;
/*!40000 ALTER TABLE "tbl_admin" DISABLE KEYS;*/
REPLACE INTO "tbl_admin" ("admin_id", "admin_username", "admin_password") VALUES
	(1,'admin','admin');
/*!40000 ALTER TABLE "tbl_admin" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_cartbody'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_cartbody" (
  "cartbody_id" int(11) NOT NULL auto_increment,
  "product_id" int(11) NOT NULL,
  "cart_qty" varchar(50) NOT NULL default '1',
  "cart_status" varchar(50) NOT NULL default '0',
  "cart_id" int(11) NOT NULL,
  "cart_reason" varchar(50) NOT NULL default 'Not Yet',
  PRIMARY KEY  ("cartbody_id")
) AUTO_INCREMENT=35;



#
# Dumping data for table 'tbl_cartbody'
#

LOCK TABLES "tbl_cartbody" WRITE;
/*!40000 ALTER TABLE "tbl_cartbody" DISABLE KEYS;*/
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(15,5,'4','1',12,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(16,7,'4','1',12,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(18,7,'2','1',13,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(19,5,'2','1',14,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(20,7,'3','1',15,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(21,5,'2','1',16,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(22,5,'3','1',17,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(25,13,'5','4',20,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(26,15,'2','4',21,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(27,13,'3','4',22,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(29,14,'2','3',24,'Product damage is the reason');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(31,12,'1','1',24,'');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(32,13,'1','0',25,'Not Yet');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(33,14,'1','0',25,'Not Yet');
REPLACE INTO "tbl_cartbody" ("cartbody_id", "product_id", "cart_qty", "cart_status", "cart_id", "cart_reason") VALUES
	(34,15,'1','0',25,'Not Yet');
/*!40000 ALTER TABLE "tbl_cartbody" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_carthead'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_carthead" (
  "cart_id" int(11) NOT NULL auto_increment,
  "user_id" int(11) NOT NULL default '0',
  "payment_status" varchar(50) NOT NULL default '0',
  "booking_status" varchar(50) NOT NULL default '0',
  "booking_date" varchar(50) NOT NULL default '0',
  "delivery_date" varchar(50) NOT NULL default '0',
  "grand_total" varchar(50) NOT NULL default '0',
  PRIMARY KEY  ("cart_id")
) AUTO_INCREMENT=26;



#
# Dumping data for table 'tbl_carthead'
#

LOCK TABLES "tbl_carthead" WRITE;
/*!40000 ALTER TABLE "tbl_carthead" DISABLE KEYS;*/
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(12,4,'1','1','2022-04-04','0','800.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(13,4,'0','1','2022-04-04','0','200.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(14,4,'0','1','2022-04-06','0','200.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(15,4,'1','1','2022-04-06','0','300.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(16,4,'0','1','2022-04-06','0','200.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(17,4,'0','1','2022-04-12','0','300.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(18,4,'1','1','2022-04-13','0','300.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(19,4,'0','1','2022-04-13','0','1000.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(20,4,'1','1','2022-04-13','0','500.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(21,4,'1','1','2022-04-14','0','700.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(22,4,'1','1','2022-04-18','0','300.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(23,4,'0','1','2022-04-18','0','400.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(24,4,'1','1','2022-04-23','0','750.00');
REPLACE INTO "tbl_carthead" ("cart_id", "user_id", "payment_status", "booking_status", "booking_date", "delivery_date", "grand_total") VALUES
	(25,4,'0','0','2022-04-29','0','0');
/*!40000 ALTER TABLE "tbl_carthead" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_category'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_category" (
  "cat_id" int(11) NOT NULL auto_increment,
  "cat_name" varchar(50) NOT NULL,
  PRIMARY KEY  ("cat_id")
) AUTO_INCREMENT=11;



#
# Dumping data for table 'tbl_category'
#

LOCK TABLES "tbl_category" WRITE;
/*!40000 ALTER TABLE "tbl_category" DISABLE KEYS;*/
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(1,'Body Cream');
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(6,'Face Cream');
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(7,'Hair Oils');
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(8,'Nail Polish');
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(9,'Eyeliner');
REPLACE INTO "tbl_category" ("cat_id", "cat_name") VALUES
	(10,'mask');
/*!40000 ALTER TABLE "tbl_category" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_company'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_company" (
  "company_id" int(11) NOT NULL auto_increment,
  "company_name" varchar(50) NOT NULL,
  "company_address" varchar(50) NOT NULL,
  "company_contact" varchar(50) NOT NULL,
  "company_email" varchar(50) NOT NULL,
  "place_id" int(11) NOT NULL,
  "company_license" varchar(50) NOT NULL,
  "company_proof" varchar(50) NOT NULL,
  "company_logo" varchar(50) NOT NULL,
  "company_password" varchar(50) NOT NULL,
  "company_status" int(10) NOT NULL default '0',
  PRIMARY KEY  ("company_id")
) AUTO_INCREMENT=12;



#
# Dumping data for table 'tbl_company'
#

LOCK TABLES "tbl_company" WRITE;
/*!40000 ALTER TABLE "tbl_company" DISABLE KEYS;*/
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(1,'Herbal','Ernakulam','9876879678','herbal@gmail.com',2,'Company.jpg','Proof.jpg','Logo2.png','herbal00',1);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(2,'Dheedhi','Angamali','9856742345','dheedhi@gmail.com',3,'Company1.jpg','Proof1.jpg','Logo3.jpg','123',2);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(3,'Ponds','kalady','9867567896','ponds@gmail.com',5,'Company2.jpg','Proof2.jpg','Logo4.png','111',2);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(4,'Trends','Perumbavoor','9846768960','trends@gmail.com',3,'Company3.jpg','Proof.jpg','Logo5.jpg','222',1);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(5,'Handmade','Kottayam','9876879678','handmade@gmail.com',5,'Company.jpg','Proof1.jpg','Logo2.png','666',1);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(6,'Perfumes','Perumbavoor','9876879678','perfumes@gmail.com',3,'Company1.jpg','Proof2.jpg','Logo3.jpg','0101',0);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(7,'Sony','Perumbavoor','9867567896','parvathyks0114@gmail.com',3,'Company2.jpg','Proof.jpg','Logo4.png','sony',1);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(8,'Gallery','Kottayam','9867567896','parvathyks0114@gmail.com',4,'Company3.jpg','Proof1.jpg','Logo5.jpg','gallery',2);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(9,'MamaEarth','Raani po
Raani','9215362001','mamaearth@gmail',4,'Company4.jpg','Proof2.jpg','Logo2.png','mamaearth',0);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(10,'Vedh Shakti','Angamali','9023256326','vedhshakti@gmail.com',16,'CompanyLiscence_1414.jpg','CompanyProof_1785.jpg','CompanyLogo_1410.jpg','vedhshakti',0);
REPLACE INTO "tbl_company" ("company_id", "company_name", "company_address", "company_contact", "company_email", "place_id", "company_license", "company_proof", "company_logo", "company_password", "company_status") VALUES
	(11,'vedha','kalady','9052121212','anjum@gmail.com',15,'CompanyLiscence_1365.jpg','CompanyProof_1103.jpg','CompanyLogo_1899.png','anu',0);
/*!40000 ALTER TABLE "tbl_company" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_complaint'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_complaint" (
  "complaint_id" int(11) NOT NULL auto_increment,
  "complainttype_id" int(11) NOT NULL,
  "complaint_content" varchar(50) NOT NULL,
  "complaint_date" varchar(50) NOT NULL,
  "complaint_reply" varchar(50) NOT NULL default 'Not At View',
  "complaint_replydate" varchar(50) NOT NULL default '0',
  "company_id" int(11) NOT NULL default '0',
  "user_id" int(4) NOT NULL default '0',
  "complaint_status" varchar(50) NOT NULL default '0',
  PRIMARY KEY  ("complaint_id")
) AUTO_INCREMENT=19;



#
# Dumping data for table 'tbl_complaint'
#

LOCK TABLES "tbl_complaint" WRITE;
/*!40000 ALTER TABLE "tbl_complaint" DISABLE KEYS;*/
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(10,5,'issues','2022-03-17','Not At View','0',0,2,'0');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(11,6,'gfzxgfchvb','2022-03-17','juioqryh','0',0,2,'1');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(12,5,'lkl;ogf','2022-03-17','Sorry for the delay','0',0,1,'1');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(13,5,'jouf','2022-03-17','Not At View','0',1,0,'0');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(14,5,'hsjhjls','2022-03-17','kjdiowjoi','0',0,2,'1');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(15,7,'Expiry day','2022-03-17','Not At View','0',1,0,'0');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(16,5,'Late','2022-04-04','sorry','0',0,4,'1');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(17,6,'Damage','2022-04-14','Sorry For sir','0',1,0,'1');
REPLACE INTO "tbl_complaint" ("complaint_id", "complainttype_id", "complaint_content", "complaint_date", "complaint_reply", "complaint_replydate", "company_id", "user_id", "complaint_status") VALUES
	(18,7,'Date','2022-04-18','Not At View','0',1,0,'0');
/*!40000 ALTER TABLE "tbl_complaint" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_complainttype'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_complainttype" (
  "complainttype_id" int(11) NOT NULL auto_increment,
  "complainttype_name" varchar(50) NOT NULL,
  PRIMARY KEY  ("complainttype_id")
) AUTO_INCREMENT=8;



#
# Dumping data for table 'tbl_complainttype'
#

LOCK TABLES "tbl_complainttype" WRITE;
/*!40000 ALTER TABLE "tbl_complainttype" DISABLE KEYS;*/
REPLACE INTO "tbl_complainttype" ("complainttype_id", "complainttype_name") VALUES
	(5,'Delivery issues');
REPLACE INTO "tbl_complainttype" ("complainttype_id", "complainttype_name") VALUES
	(6,'Product Damage');
REPLACE INTO "tbl_complainttype" ("complainttype_id", "complainttype_name") VALUES
	(7,'Expiry Date');
/*!40000 ALTER TABLE "tbl_complainttype" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_district'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_district" (
  "district_id" int(11) NOT NULL auto_increment,
  "district_name" varchar(50) NOT NULL,
  PRIMARY KEY  ("district_id")
) AUTO_INCREMENT=16;



#
# Dumping data for table 'tbl_district'
#

LOCK TABLES "tbl_district" WRITE;
/*!40000 ALTER TABLE "tbl_district" DISABLE KEYS;*/
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(1,'Ernakulam');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(2,'Kottayam');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(3,'Kollam');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(5,'Pathanamthita');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(6,'Alapuzha');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(7,'Kozhikode');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(8,'Idukki');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(9,'Thiruvananthapuram');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(10,'Kannur');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(11,'Palakkad');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(12,'Malappuram');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(13,'Wayanad');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(14,'Kasargod');
REPLACE INTO "tbl_district" ("district_id", "district_name") VALUES
	(15,'Thrissur');
/*!40000 ALTER TABLE "tbl_district" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_feedback'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_feedback" (
  "feedback_id" int(11) NOT NULL auto_increment,
  "feedback_description" varchar(50) NOT NULL,
  "user_id" int(11) NOT NULL default '0',
  "feedback_date" varchar(50) NOT NULL,
  "company_id" int(11) NOT NULL default '0',
  PRIMARY KEY  ("feedback_id")
) AUTO_INCREMENT=7;



#
# Dumping data for table 'tbl_feedback'
#

LOCK TABLES "tbl_feedback" WRITE;
/*!40000 ALTER TABLE "tbl_feedback" DISABLE KEYS;*/
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(1,'No feedback',0,'2022-03-17',1);
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(2,'Feedback',0,'2022-03-17',1);
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(3,'No feedback',0,'2022-03-17',1);
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(4,'Feedback',2,'2022-03-17',0);
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(5,'slow',4,'2022-04-04',0);
REPLACE INTO "tbl_feedback" ("feedback_id", "feedback_description", "user_id", "feedback_date", "company_id") VALUES
	(6,'No feedback',4,'2022-04-11',0);
/*!40000 ALTER TABLE "tbl_feedback" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_place'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_place" (
  "place_id" int(11) NOT NULL auto_increment,
  "place_name" varchar(50) NOT NULL,
  "district_id" int(11) NOT NULL,
  PRIMARY KEY  ("place_id")
) AUTO_INCREMENT=18;



#
# Dumping data for table 'tbl_place'
#

LOCK TABLES "tbl_place" WRITE;
/*!40000 ALTER TABLE "tbl_place" DISABLE KEYS;*/
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(2,'Raani',4);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(4,'Raani',5);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(5,'Cherthala',6);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(6,'Kalady',1);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(7,'Edava',9);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(8,'Balussery',7);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(9,'Ayoor',3);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(10,'Adinad',6);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(11,'Chathannoor',3);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(12,'Cherukunnu',10);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(13,'Cherupuzha',10);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(14,'Chandranagar',11);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(15,'Malayattoor',1);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(16,'Angamali',1);
REPLACE INTO "tbl_place" ("place_id", "place_name", "district_id") VALUES
	(17,'Aluva',1);
/*!40000 ALTER TABLE "tbl_place" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_product'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_product" (
  "product_id" int(11) NOT NULL auto_increment,
  "product_name" varchar(50) NOT NULL,
  "subcat_id" int(11) NOT NULL,
  "product_description" varchar(50) NOT NULL,
  "product_image" varchar(50) NOT NULL,
  "product_video" varchar(50) NOT NULL,
  "product_rate" varchar(50) NOT NULL,
  "company_id" int(11) NOT NULL,
  PRIMARY KEY  ("product_id")
) AUTO_INCREMENT=16;



#
# Dumping data for table 'tbl_product'
#

LOCK TABLES "tbl_product" WRITE;
/*!40000 ALTER TABLE "tbl_product" DISABLE KEYS;*/
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(8,'Dheedhi',3,'For hair','Product_1005.jpg','Product_1630.mp4','150',1);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(10,'Dheedhi',3,'For hair','Product_1379.JPG','Product_1950.mp4','120',5);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(11,'Lakme',5,'For dry skin','Product_1998.JPG','Product_1740.mp4','250',1);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(12,'Herbal Hair oils',8,'For hair','Product_1587.webp','Product_1162.mp4','250',1);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(13,'Veda',2,'For clear skin','Product_1569.jpg','Product_2103.mp4','100',1);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(14,'Pushpa',6,'For dry skin','Product_1282.jpg','Product_1762.mp4','200',1);
REPLACE INTO "tbl_product" ("product_id", "product_name", "subcat_id", "product_description", "product_image", "product_video", "product_rate", "company_id") VALUES
	(15,'Greeny',8,'For dandruf','Product_1761.jpg','Product_2103.mp4','350',1);
/*!40000 ALTER TABLE "tbl_product" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_productgallery'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_productgallery" (
  "productgallery_id" int(11) NOT NULL auto_increment,
  "productgallery_file" varchar(50) NOT NULL,
  "product_id" int(11) NOT NULL,
  "product_video" varchar(50) default NULL,
  PRIMARY KEY  ("productgallery_id")
) AUTO_INCREMENT=7;



#
# Dumping data for table 'tbl_productgallery'
#

LOCK TABLES "tbl_productgallery" WRITE;
/*!40000 ALTER TABLE "tbl_productgallery" DISABLE KEYS;*/
REPLACE INTO "tbl_productgallery" ("productgallery_id", "productgallery_file", "product_id", "product_video") VALUES
	(2,'Product_1282.jpg',13,'Product_1162.mp4');
REPLACE INTO "tbl_productgallery" ("productgallery_id", "productgallery_file", "product_id", "product_video") VALUES
	(3,'Product_1248.jpg',14,'Product_1162.mp4');
REPLACE INTO "tbl_productgallery" ("productgallery_id", "productgallery_file", "product_id", "product_video") VALUES
	(4,'Product_1761.jpg',15,'Product_1162.mp4');
REPLACE INTO "tbl_productgallery" ("productgallery_id", "productgallery_file", "product_id", "product_video") VALUES
	(5,'Product_1569.jpg',13,'Product_1162.mp4');
REPLACE INTO "tbl_productgallery" ("productgallery_id", "productgallery_file", "product_id", "product_video") VALUES
	(6,'Product_1040.webp',12,'Product_1162.mp4');
/*!40000 ALTER TABLE "tbl_productgallery" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_productstock'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_productstock" (
  "productstock_id" int(11) NOT NULL auto_increment,
  "productstock_qty" varchar(50) NOT NULL,
  "product_id" int(11) NOT NULL,
  PRIMARY KEY  ("productstock_id")
) AUTO_INCREMENT=6;



#
# Dumping data for table 'tbl_productstock'
#

LOCK TABLES "tbl_productstock" WRITE;
/*!40000 ALTER TABLE "tbl_productstock" DISABLE KEYS;*/
REPLACE INTO "tbl_productstock" ("productstock_id", "productstock_qty", "product_id") VALUES
	(2,'171',13);
REPLACE INTO "tbl_productstock" ("productstock_id", "productstock_qty", "product_id") VALUES
	(3,'1984',14);
REPLACE INTO "tbl_productstock" ("productstock_id", "productstock_qty", "product_id") VALUES
	(4,'2298',15);
REPLACE INTO "tbl_productstock" ("productstock_id", "productstock_qty", "product_id") VALUES
	(5,'3795',12);
/*!40000 ALTER TABLE "tbl_productstock" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_request'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_request" (
  "request_id" int(11) NOT NULL auto_increment,
  "requirement_id" int(11) NOT NULL,
  "user_id" int(11) NOT NULL,
  "request_date" varchar(50) NOT NULL,
  "request_reply" varchar(50) NOT NULL default 'Not Yet',
  "request_status" int(11) NOT NULL default '0',
  "request_replydate" varchar(50) NOT NULL default 'Not Yet',
  "request_content" varchar(50) NOT NULL,
  PRIMARY KEY  ("request_id")
) AUTO_INCREMENT=8;



#
# Dumping data for table 'tbl_request'
#

LOCK TABLES "tbl_request" WRITE;
/*!40000 ALTER TABLE "tbl_request" DISABLE KEYS;*/
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(1,3,4,'2022-04-14','Not Yet',2,'Not Yet','sdfddf');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(2,4,4,'2022-04-14','Not Yet',1,'Not Yet','Natural alovera
200g');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(3,4,4,'2022-04-14','Not Yet',0,'Not Yet','jhf');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(4,7,4,'2022-04-14','Not Yet',1,'Not Yet','100g');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(5,7,4,'2022-04-15','Not Yet',2,'Not Yet','100g');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(6,7,4,'2022-04-18','Not Yet',0,'Not Yet','1000g');
REPLACE INTO "tbl_request" ("request_id", "requirement_id", "user_id", "request_date", "request_reply", "request_status", "request_replydate", "request_content") VALUES
	(7,6,4,'2022-04-18','Not Yet',0,'Not Yet','1000g');
/*!40000 ALTER TABLE "tbl_request" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_requirement'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_requirement" (
  "requirement_id" int(11) NOT NULL auto_increment,
  "requirement_details" varchar(50) NOT NULL,
  "requirement_date" varchar(50) NOT NULL,
  "requirementpost_date" varchar(50) NOT NULL default '0',
  "company_id" int(11) NOT NULL,
  PRIMARY KEY  ("requirement_id")
) AUTO_INCREMENT=9;



#
# Dumping data for table 'tbl_requirement'
#

LOCK TABLES "tbl_requirement" WRITE;
/*!40000 ALTER TABLE "tbl_requirement" DISABLE KEYS;*/
REPLACE INTO "tbl_requirement" ("requirement_id", "requirement_details", "requirement_date", "requirementpost_date", "company_id") VALUES
	(5,'Vedha','2022-04-23','2022-04-14',1);
REPLACE INTO "tbl_requirement" ("requirement_id", "requirement_details", "requirement_date", "requirementpost_date", "company_id") VALUES
	(6,'Alovera','2022-04-15','2022-04-14',1);
REPLACE INTO "tbl_requirement" ("requirement_id", "requirement_details", "requirement_date", "requirementpost_date", "company_id") VALUES
	(7,'Neem','2022-04-16','2022-04-14',1);
REPLACE INTO "tbl_requirement" ("requirement_id", "requirement_details", "requirement_date", "requirementpost_date", "company_id") VALUES
	(8,'fgyjhg','2022-04-15','2022-04-14',1);
/*!40000 ALTER TABLE "tbl_requirement" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_return'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_return" (
  "return_id" int(10) unsigned NOT NULL auto_increment,
  "return_date" varchar(50) NOT NULL,
  "return_pickup" varchar(50) NOT NULL,
  "return_stauts" varchar(50) NOT NULL,
  "cartbody_id" int(10) unsigned default NULL,
  PRIMARY KEY  ("return_id")
);



#
# Dumping data for table 'tbl_return'
#

# No data found.



#
# Table structure for table 'tbl_subcategory'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_subcategory" (
  "subcat_id" int(11) NOT NULL auto_increment,
  "subcat_name" varchar(50) NOT NULL,
  "cat_id" int(11) NOT NULL,
  PRIMARY KEY  ("subcat_id")
) AUTO_INCREMENT=11;



#
# Dumping data for table 'tbl_subcategory'
#

LOCK TABLES "tbl_subcategory" WRITE;
/*!40000 ALTER TABLE "tbl_subcategory" DISABLE KEYS;*/
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(1,'Newspaper',3);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(2,'Cream',1);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(3,'Hairoils',4);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(4,'Paste',2);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(5,'Dry Skin',5);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(6,'Dry Skin',6);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(7,'Oily Skin',5);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(8,'Dandruf',7);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(9,'Sketch',9);
REPLACE INTO "tbl_subcategory" ("subcat_id", "subcat_name", "cat_id") VALUES
	(10,'Cotton',10);
/*!40000 ALTER TABLE "tbl_subcategory" ENABLE KEYS;*/
UNLOCK TABLES;


#
# Table structure for table 'tbl_user'
#

CREATE TABLE /*!32312 IF NOT EXISTS*/ "tbl_user" (
  "user_id" int(11) NOT NULL auto_increment,
  "user_name" varchar(50) NOT NULL,
  "user_contact" varchar(50) NOT NULL,
  "user_address" varchar(50) NOT NULL,
  "user_gender" varchar(50) NOT NULL,
  "user_email" varchar(50) NOT NULL,
  "place_id" int(11) NOT NULL,
  "user_photo" varchar(50) NOT NULL,
  "user_password" varchar(50) NOT NULL,
  PRIMARY KEY  ("user_id")
) AUTO_INCREMENT=5;



#
# Dumping data for table 'tbl_user'
#

LOCK TABLES "tbl_user" WRITE;
/*!40000 ALTER TABLE "tbl_user" DISABLE KEYS;*/
REPLACE INTO "tbl_user" ("user_id", "user_name", "user_contact", "user_address", "user_gender", "user_email", "place_id", "user_photo", "user_password") VALUES
	(2,'Akku','9867567896','Kalady','Male','akku@gmail.com',1,'User_1935.png','anu');
REPLACE INTO "tbl_user" ("user_id", "user_name", "user_contact", "user_address", "user_gender", "user_email", "place_id", "user_photo", "user_password") VALUES
	(3,'Anju','9875676766','Kottayam','Female','anjum@gmail.com',4,'User_1935.png','000');
REPLACE INTO "tbl_user" ("user_id", "user_name", "user_contact", "user_address", "user_gender", "user_email", "place_id", "user_photo", "user_password") VALUES
	(4,'Parvathy Shaji','8281917232','Malayattoor','Female','parvathyks0114@gmail.com',15,'User_1935.png','paru');
/*!40000 ALTER TABLE "tbl_user" ENABLE KEYS;*/
UNLOCK TABLES;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE;*/
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;*/
