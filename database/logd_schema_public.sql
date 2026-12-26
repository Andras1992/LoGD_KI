-- LoGD_KI: Datenbankschema mit statischen Spieldaten.
-- Die Tabelle accounts ist nur als Struktur enthalten und hat keine Kontodatensaetze.
-- Nur armor, creatures, mounts, nastywords, riddles, taunts und weapons enthalten Daten.
-- Spielerkonten, Nachrichten, Logs, Haeuser, Gegenstaende und Einstellungen sind nicht enthalten.
-- Erstellt aus der lokalen LogD-Datenbank auf Port 3307.

CREATE DATABASE IF NOT EXISTS logd CHARACTER SET utf8mb4;
USE logd;

-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: logd
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `accounts` (
  `acctid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL DEFAULT '',
  `sex` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `specialty` int(4) unsigned NOT NULL DEFAULT 0,
  `darkarts` int(11) unsigned NOT NULL DEFAULT 0,
  `magic` int(11) unsigned NOT NULL DEFAULT 0,
  `thievery` int(11) unsigned NOT NULL DEFAULT 0,
  `experience` int(11) unsigned NOT NULL DEFAULT 0,
  `charisma` int(11) unsigned NOT NULL DEFAULT 0,
  `seenlover` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `gold` int(11) unsigned NOT NULL DEFAULT 0,
  `weapon` varchar(50) NOT NULL DEFAULT 'Fists',
  `armor` varchar(50) NOT NULL DEFAULT 'T-Shirt',
  `seenmaster` int(4) unsigned NOT NULL DEFAULT 0,
  `level` int(11) unsigned NOT NULL DEFAULT 1,
  `defence` int(11) unsigned NOT NULL DEFAULT 1,
  `attack` int(11) unsigned NOT NULL DEFAULT 1,
  `alive` int(11) unsigned NOT NULL DEFAULT 1,
  `goldinbank` int(11) NOT NULL DEFAULT 0,
  `marriedto` int(11) unsigned NOT NULL DEFAULT 0,
  `playerkills` int(4) unsigned NOT NULL DEFAULT 1,
  `spirits` int(4) NOT NULL DEFAULT 0,
  `laston` datetime DEFAULT NULL,
  `hitpoints` int(11) NOT NULL DEFAULT 10,
  `maxhitpoints` int(11) unsigned NOT NULL DEFAULT 10,
  `gems` int(11) unsigned NOT NULL DEFAULT 0,
  `weaponvalue` int(11) unsigned NOT NULL DEFAULT 0,
  `armorvalue` int(11) unsigned NOT NULL DEFAULT 0,
  `location` int(4) unsigned NOT NULL DEFAULT 0,
  `turns` int(11) unsigned NOT NULL DEFAULT 10,
  `title` varchar(32) NOT NULL DEFAULT '',
  `password` varchar(32) NOT NULL DEFAULT '',
  `darkartuses` int(4) unsigned NOT NULL DEFAULT 0,
  `magicuses` int(4) unsigned NOT NULL DEFAULT 0,
  `thieveryuses` int(4) unsigned NOT NULL DEFAULT 0,
  `badguy` text DEFAULT NULL,
  `allowednavs` text DEFAULT NULL,
  `output` text DEFAULT NULL,
  `loggedin` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `resurrections` int(11) unsigned NOT NULL DEFAULT 0,
  `superuser` int(11) unsigned NOT NULL DEFAULT 0,
  `weapondmg` int(11) NOT NULL DEFAULT 0,
  `armordef` int(11) NOT NULL DEFAULT 0,
  `age` int(11) unsigned NOT NULL DEFAULT 0,
  `charm` int(11) unsigned NOT NULL DEFAULT 0,
  `specialinc` varchar(50) NOT NULL DEFAULT '',
  `specialmisc` text DEFAULT NULL,
  `login` varchar(50) NOT NULL DEFAULT '',
  `slainby` varchar(50) NOT NULL DEFAULT '',
  `lastmotd` datetime DEFAULT NULL,
  `playerfights` int(11) unsigned NOT NULL DEFAULT 3,
  `lasthit` datetime DEFAULT NULL,
  `seendragon` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `dragonkills` int(11) unsigned NOT NULL DEFAULT 0,
  `drunkenness` int(11) unsigned NOT NULL DEFAULT 0,
  `locked` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `restorepage` varchar(128) DEFAULT '',
  `seenbard` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `hashorse` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `bufflist` text DEFAULT NULL,
  `gentime` double unsigned NOT NULL DEFAULT 0,
  `gentimecount` int(11) unsigned NOT NULL DEFAULT 0,
  `lastip` varchar(40) NOT NULL DEFAULT '',
  `uniqueid` varchar(32) DEFAULT NULL,
  `dragonpoints` text DEFAULT NULL,
  `boughtroomtoday` tinyint(4) NOT NULL DEFAULT 0,
  `emailaddress` varchar(128) NOT NULL DEFAULT '',
  `emailvalidation` varchar(32) NOT NULL DEFAULT '',
  `killedin` varchar(20) NOT NULL DEFAULT '',
  `sentnotice` int(11) NOT NULL DEFAULT 0,
  `prefs` text DEFAULT NULL,
  `pvpflag` datetime DEFAULT NULL,
  `transferredtoday` int(11) unsigned NOT NULL DEFAULT 0,
  `hauntpoints` int(11) unsigned NOT NULL DEFAULT 0,
  `soulpoints` int(11) unsigned NOT NULL DEFAULT 0,
  `gravefights` int(11) unsigned NOT NULL DEFAULT 0,
  `hauntedby` varchar(50) NOT NULL DEFAULT '',
  `deathpower` int(11) unsigned NOT NULL DEFAULT 0,
  `gensize` int(11) unsigned NOT NULL DEFAULT 0,
  `recentcomments` datetime DEFAULT NULL,
  `donation` int(11) unsigned NOT NULL DEFAULT 0,
  `donationspent` int(11) unsigned NOT NULL DEFAULT 0,
  `donationconfig` text DEFAULT NULL,
  `referer` int(11) unsigned NOT NULL DEFAULT 0,
  `refererawarded` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `bio` varchar(255) NOT NULL DEFAULT '',
  `race` tinyint(4) NOT NULL DEFAULT 0,
  `superuser2` int(11) unsigned NOT NULL DEFAULT 0,
  `banoverride` tinyint(4) DEFAULT 0,
  `buffbackup` text DEFAULT NULL,
  `biotime` datetime DEFAULT NULL,
  `history` text DEFAULT NULL,
  `bounty` int(11) unsigned NOT NULL DEFAULT 0,
  `amountouttoday` int(11) unsigned NOT NULL DEFAULT 0,
  `pk` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `dragonage` int(11) unsigned NOT NULL DEFAULT 0,
  `bestdragonage` int(11) unsigned NOT NULL DEFAULT 0,
  `lastwebvote` date DEFAULT NULL,
  `bounties` int(11) unsigned NOT NULL DEFAULT 0,
  `ctitle` varchar(25) NOT NULL DEFAULT '',
  `usedouthouse` tinyint(1) unsigned NOT NULL DEFAULT 0,
  `beta` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `avatar` text DEFAULT NULL,
  `fedmount` tinyint(4) NOT NULL DEFAULT 0,
  `gotfreeale` tinyint(1) NOT NULL DEFAULT 0,
  `house` int(10) unsigned NOT NULL DEFAULT 0,
  `housekey` int(10) unsigned NOT NULL DEFAULT 0,
  `lottery` int(10) unsigned NOT NULL DEFAULT 0,
  `reputation` int(8) NOT NULL DEFAULT 0,
  `punch` int(11) NOT NULL DEFAULT 1,
  `witch` int(4) NOT NULL DEFAULT 0,
  `message` text DEFAULT NULL,
  `msgdate` datetime DEFAULT NULL,
  `battlepoints` int(11) NOT NULL DEFAULT 0,
  `seenAcademy` tinyint(3) NOT NULL DEFAULT 0,
  `birthday` text DEFAULT NULL,
  PRIMARY KEY (`acctid`),
  KEY `name` (`name`),
  KEY `level` (`level`),
  KEY `login` (`login`),
  KEY `alive` (`alive`),
  KEY `laston` (`laston`),
  KEY `lasthit` (`lasthit`),
  KEY `emailaddress` (`emailaddress`),
  KEY `msgdate` (`msgdate`),
  KEY `loggedin` (`loggedin`),
  KEY `locked` (`locked`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `armor`
--

DROP TABLE IF EXISTS `armor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `armor` (
  `armorid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `armorname` varchar(128) DEFAULT NULL,
  `value` int(11) NOT NULL DEFAULT 0,
  `defense` int(11) NOT NULL DEFAULT 1,
  `level` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`armorid`)
) ENGINE=InnoDB AUTO_INCREMENT=196 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `bans`
--

DROP TABLE IF EXISTS `bans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bans` (
  `ipfilter` varchar(15) NOT NULL DEFAULT '',
  `uniqueid` varchar(32) NOT NULL DEFAULT '',
  `banexpire` date DEFAULT NULL,
  `banreason` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `commentary`
--

DROP TABLE IF EXISTS `commentary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `commentary` (
  `commentid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `section` varchar(20) DEFAULT NULL,
  `author` int(11) unsigned NOT NULL DEFAULT 0,
  `comment` varchar(200) NOT NULL DEFAULT '',
  `postdate` datetime DEFAULT NULL,
  PRIMARY KEY (`commentid`),
  KEY `section` (`section`),
  KEY `postdate` (`postdate`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `creatures`
--

DROP TABLE IF EXISTS `creatures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `creatures` (
  `creatureid` int(11) NOT NULL AUTO_INCREMENT,
  `creaturename` varchar(50) DEFAULT NULL,
  `creaturelevel` int(11) DEFAULT NULL,
  `creatureweapon` varchar(50) DEFAULT NULL,
  `creaturelose` varchar(120) DEFAULT NULL,
  `creaturewin` varchar(120) DEFAULT NULL,
  `creaturegold` int(11) DEFAULT NULL,
  `creatureexp` int(11) DEFAULT NULL,
  `creaturehealth` int(11) DEFAULT NULL,
  `creatureattack` int(11) DEFAULT NULL,
  `creaturedefense` int(11) DEFAULT NULL,
  `oldcreatureexp` int(11) DEFAULT NULL,
  `createdby` varchar(50) DEFAULT NULL,
  `location` tinyint(4) NOT NULL DEFAULT 0,
  PRIMARY KEY (`creatureid`),
  KEY `creaturelevel` (`creaturelevel`)
) ENGINE=InnoDB AUTO_INCREMENT=295 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `debuglog`
--

DROP TABLE IF EXISTS `debuglog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `debuglog` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `actor` int(11) unsigned DEFAULT NULL,
  `target` int(11) unsigned DEFAULT NULL,
  `message` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `date` (`date`),
  KEY `actor` (`actor`),
  KEY `target` (`target`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `deluser_reasons`
--

DROP TABLE IF EXISTS `deluser_reasons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `deluser_reasons` (
  `reasonid` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `reason` varchar(255) NOT NULL,
  PRIMARY KEY (`reasonid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `faillog`
--

DROP TABLE IF EXISTS `faillog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faillog` (
  `eventid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `date` datetime DEFAULT NULL,
  `post` tinytext DEFAULT NULL,
  `ip` varchar(40) NOT NULL DEFAULT '',
  `acctid` int(11) unsigned DEFAULT NULL,
  `id` varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (`eventid`),
  KEY `date` (`date`),
  KEY `acctid` (`acctid`),
  KEY `ip` (`ip`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `houses`
--

DROP TABLE IF EXISTS `houses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `houses` (
  `houseid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `owner` int(11) unsigned NOT NULL DEFAULT 0,
  `status` int(10) unsigned NOT NULL DEFAULT 0,
  `gold` int(10) unsigned NOT NULL DEFAULT 0,
  `gems` int(10) unsigned NOT NULL DEFAULT 0,
  `housename` varchar(25) DEFAULT NULL,
  `description` text DEFAULT NULL,
  PRIMARY KEY (`houseid`),
  UNIQUE KEY `houseid` (`houseid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `items` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(128) NOT NULL DEFAULT '',
  `class` varchar(10) NOT NULL DEFAULT '',
  `owner` int(11) unsigned NOT NULL DEFAULT 0,
  `value1` int(11) NOT NULL DEFAULT 0,
  `value2` int(11) NOT NULL DEFAULT 0,
  `gold` int(11) unsigned NOT NULL DEFAULT 0,
  `gems` int(11) unsigned NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `hvalue` int(11) NOT NULL DEFAULT 0,
  `buff` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `class` (`class`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `logdnet`
--

DROP TABLE IF EXISTS `logdnet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `logdnet` (
  `serverid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `address` varchar(255) NOT NULL DEFAULT '',
  `description` varchar(255) NOT NULL DEFAULT '',
  `priority` double NOT NULL DEFAULT 100,
  `lastupdate` datetime DEFAULT NULL,
  PRIMARY KEY (`serverid`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mail`
--

DROP TABLE IF EXISTS `mail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mail` (
  `messageid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `msgfrom` int(11) unsigned NOT NULL DEFAULT 0,
  `msgto` int(11) unsigned NOT NULL DEFAULT 0,
  `subject` varchar(50) NOT NULL DEFAULT '',
  `body` text DEFAULT NULL,
  `sent` datetime DEFAULT NULL,
  `seen` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`messageid`),
  KEY `msgto` (`msgto`),
  KEY `seen` (`seen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `masters`
--

DROP TABLE IF EXISTS `masters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `masters` (
  `creatureid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `creaturename` varchar(50) DEFAULT NULL,
  `creaturelevel` int(11) DEFAULT NULL,
  `creatureweapon` varchar(50) DEFAULT NULL,
  `creaturelose` varchar(120) DEFAULT NULL,
  `creaturewin` varchar(120) DEFAULT NULL,
  `creaturegold` int(11) DEFAULT NULL,
  `creatureexp` int(11) DEFAULT NULL,
  `creaturehealth` int(11) DEFAULT NULL,
  `creatureattack` int(11) DEFAULT NULL,
  `creaturedefense` int(11) DEFAULT NULL,
  PRIMARY KEY (`creatureid`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `motd`
--

DROP TABLE IF EXISTS `motd`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `motd` (
  `motditem` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `motdtitle` varchar(200) DEFAULT NULL,
  `motdbody` text DEFAULT NULL,
  `motddate` datetime DEFAULT NULL,
  `motdtype` tinyint(4) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`motditem`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mounts`
--

DROP TABLE IF EXISTS `mounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mounts` (
  `mountid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `mountname` varchar(50) NOT NULL DEFAULT '',
  `mountdesc` tinytext DEFAULT NULL,
  `mountcategory` varchar(50) NOT NULL DEFAULT '',
  `mountbuff` text DEFAULT NULL,
  `mountcostgems` int(11) unsigned NOT NULL DEFAULT 0,
  `mountcostgold` int(11) unsigned NOT NULL DEFAULT 0,
  `mountactive` int(11) unsigned NOT NULL DEFAULT 1,
  `mountforestfights` int(11) NOT NULL DEFAULT 0,
  `tavern` tinyint(4) unsigned NOT NULL DEFAULT 0,
  `newday` tinytext DEFAULT NULL,
  `recharge` text DEFAULT NULL,
  `partrecharge` text DEFAULT NULL,
  `mine_canenter` int(10) unsigned NOT NULL DEFAULT 0,
  `mine_candie` int(10) unsigned NOT NULL DEFAULT 0,
  `mine_cansave` int(10) unsigned NOT NULL DEFAULT 0,
  `mine_tethermsg` text DEFAULT NULL,
  `mine_deathmsg` text DEFAULT NULL,
  `mine_savemsg` text DEFAULT NULL,
  PRIMARY KEY (`mountid`),
  KEY `mountid` (`mountid`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `nastywords`
--

DROP TABLE IF EXISTS `nastywords`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nastywords` (
  `words` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `news`
--

DROP TABLE IF EXISTS `news`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news` (
  `newsid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `newstext` text DEFAULT NULL,
  `newsdate` date DEFAULT NULL,
  `accountid` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`newsid`),
  KEY `accountid` (`accountid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `petitionmail`
--

DROP TABLE IF EXISTS `petitionmail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `petitionmail` (
  `petitionid` int(11) NOT NULL DEFAULT 0,
  `messageid` int(11) NOT NULL DEFAULT 0,
  `msgfrom` int(11) NOT NULL DEFAULT 0,
  `msgto` int(11) NOT NULL DEFAULT 0,
  `subject` text DEFAULT NULL,
  `body` text DEFAULT NULL,
  `sent` datetime DEFAULT NULL,
  `seen` int(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `petitions`
--

DROP TABLE IF EXISTS `petitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `petitions` (
  `petitionid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `author` int(11) unsigned NOT NULL DEFAULT 0,
  `date` datetime DEFAULT NULL,
  `status` int(11) unsigned NOT NULL DEFAULT 0,
  `body` text DEFAULT NULL,
  `pageinfo` text DEFAULT NULL,
  `lastact` datetime DEFAULT NULL,
  PRIMARY KEY (`petitionid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pollresults`
--

DROP TABLE IF EXISTS `pollresults`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pollresults` (
  `resultid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `choice` int(11) unsigned NOT NULL DEFAULT 0,
  `account` int(11) unsigned NOT NULL DEFAULT 0,
  `motditem` int(11) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`resultid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `pvp`
--

DROP TABLE IF EXISTS `pvp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pvp` (
  `acctid1` int(11) NOT NULL DEFAULT 0,
  `acctid2` int(11) NOT NULL DEFAULT 0,
  `name1` varchar(50) NOT NULL DEFAULT '',
  `name2` varchar(50) NOT NULL DEFAULT '',
  `lvl1` int(11) NOT NULL DEFAULT 0,
  `lvl2` int(11) NOT NULL DEFAULT 0,
  `hp1` int(11) NOT NULL DEFAULT 1,
  `hp2` int(11) NOT NULL DEFAULT 1,
  `maxhp1` int(11) NOT NULL DEFAULT 1,
  `maxhp2` int(11) NOT NULL DEFAULT 1,
  `att1` int(11) NOT NULL DEFAULT 1,
  `att2` int(11) NOT NULL DEFAULT 1,
  `def1` int(11) NOT NULL DEFAULT 1,
  `def2` int(11) NOT NULL DEFAULT 1,
  `weapon1` varchar(50) NOT NULL DEFAULT '',
  `weapon2` varchar(50) NOT NULL DEFAULT '',
  `armor1` varchar(50) NOT NULL DEFAULT '',
  `armor2` varchar(50) NOT NULL DEFAULT '',
  `darkartuses1` int(5) unsigned NOT NULL DEFAULT 0,
  `darkartuses2` int(5) unsigned NOT NULL DEFAULT 0,
  `magicuses1` int(5) unsigned NOT NULL DEFAULT 0,
  `magicuses2` int(5) unsigned NOT NULL DEFAULT 0,
  `thieveryuses1` int(5) unsigned NOT NULL DEFAULT 0,
  `thieveryuses2` int(5) unsigned NOT NULL DEFAULT 0,
  `bufflist1` text DEFAULT NULL,
  `bufflist2` text DEFAULT NULL,
  `turn` tinyint(1) NOT NULL DEFAULT 2,
  `lastmsg` text DEFAULT NULL,
  KEY `acctid1` (`acctid1`,`acctid2`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `referers`
--

DROP TABLE IF EXISTS `referers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `referers` (
  `refererid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `uri` text DEFAULT NULL,
  `count` int(11) DEFAULT NULL,
  `last` datetime DEFAULT NULL,
  `site` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`refererid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `riddles`
--

DROP TABLE IF EXISTS `riddles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `riddles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `riddle` mediumtext DEFAULT NULL,
  `answer` tinytext DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings` (
  `setting` varchar(20) NOT NULL DEFAULT '',
  `value` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`setting`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `taunts`
--

DROP TABLE IF EXISTS `taunts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `taunts` (
  `tauntid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `taunt` text DEFAULT NULL,
  `editor` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`tauntid`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `weapons`
--

DROP TABLE IF EXISTS `weapons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weapons` (
  `weaponid` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `weaponname` varchar(128) DEFAULT NULL,
  `value` int(11) NOT NULL DEFAULT 0,
  `damage` int(11) NOT NULL DEFAULT 1,
  `level` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`weaponid`)
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8 COLLATE=utf8_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'logd'
--

--
-- Dumping routines for database 'logd'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-26 11:50:25

-- Statische Spieldaten
INSERT INTO `armor` (`armorid`, `armorname`, `value`, `defense`, `level`) VALUES (1,'Rüschenunterhosen',48,1,0),(2,'Flanell Pyjama',225,2,0),(3,'Einfache lange Unterhosen',585,3,0),(4,'Einfaches Unterhemd',990,4,0),(5,'Gestrickte Socken',1575,5,0),(6,'Gestrickte Handschuhe',2250,6,0),(7,'Alte Lederlatschen',2790,7,0),(8,'Einfache Hosen',3420,8,0),(9,'Einfache Jacke',4230,9,0),(10,'Zigeunerumhang',5040,10,0),(11,'Alte Lederkappe',5850,11,0),(12,'Alter Lederarmschutz',6840,12,0),(13,'Regenschirm',8010,13,0),(14,'Alte Lederhosen',9000,14,0),(15,'Alte Lederjacke',10350,15,0),(16,'Flip-Flops',48,1,1),(17,'Badeanzug und Handtuch',225,2,1),(18,'Baumwollunterhemd',585,3,1),(19,'Baumwollsocken',990,4,1),(20,'Baumwollhandschuhe',1575,5,1),(21,'Lederstiefel',2250,6,1),(22,'Lederkappe',2790,7,1),(23,'Lederarmschützer',3420,8,1),(24,'Lederleggings',4230,9,1),(25,'Ledermantel',5040,10,1),(26,'Lederkape mit Kapuze',5850,11,1),(27,'Hirschlederleggings',6840,12,1),(28,'Hirschledergürtel',8010,13,1),(29,'Hirschledermantel',9000,14,1),(30,'Kleines Rohlederschild',10350,15,1),(31,'Arbeitsstiefel',48,1,2),(32,'Latzhose',225,2,2),(33,'Feste Lederhandschuhe',585,3,2),(34,'Feste Lederarmschützer',990,4,2),(35,'Feste Lederstiefel',1575,5,2),(36,'Stabiler Lederhelm',2250,6,2),(37,'Robuste Lederhosen',2790,7,2),(38,'Schwerer Ledermantel',3420,8,2),(39,'Schwerer Lederumhang',4230,9,2),(40,'Holzfällerhelm',5040,10,2),(41,'Holzfällerhandschuh',5850,11,2),(42,'Holzfällerarmschutz',6840,12,2),(43,'Holzfällerbeinschienen',8010,13,2),(44,'Holzfällerumhang',9000,14,2),(45,'Drachenschild der Holzfäller',10350,15,2),(46,'Duschhaube und Handtuch',48,1,3),(47,'Bademantel',225,2,3),(48,'Wolfsfellhandschuhe',585,3,3),(49,'Wolfsfellstiefel',990,4,3),(50,'Wolfsfellarmschutz',1575,5,3),(51,'Wolfsfellhosen',2250,6,3),(52,'Wolfsfellumhang',2790,7,3),(53,'Wolfsfellkape',3420,8,3),(54,'Wolfmaster\'s Armschutz',4230,9,3),(55,'Wolfmaster\'s Handschuh',5040,10,3),(56,'Wolfmasters Helm',5850,11,3),(57,'Wolfmaster\'s Leggings',6840,12,3),(58,'Wolfmaster\'s Lederwams',8010,13,3),(59,'Wolfschutzkape',9000,14,3),(60,'Schild des Wolfmaster\'s',10350,15,3),(61,'Süße Unterhosen',48,1,4),(62,'Putziges Unterhemd',225,2,4),(63,'Nietenbesetzter Lederhelm',585,3,4),(64,'Nietenbesetzter Handschuh',990,4,4),(65,'Lederstiefel mit Stahlkappen',1575,5,4),(66,'Nietenbesetzte Lederleggings',2250,6,4),(67,'Nietenbesetzte Tunika',2790,7,4),(68,'Umhang des Gerbers',3420,8,4),(69,'Rostige Kettenhaube',4230,9,4),(70,'Rostige Kettenhandschuhe',5040,10,4),(71,'Rostiger Kettenarmschutz',5850,11,4),(72,'Rostige Kettenstiefel',6840,12,4),(73,'Rostige Kettenbeinschienen',8010,13,4),(74,'Rostige Kettentunika',9000,14,4),(75,'Großes Eisenschild',10350,15,4),(76,'Häschenpantoffeln',48,1,5),(77,'Fleezepyjama',225,2,5),(78,'Bequeme Unterwäche aus Leder',585,3,5),(79,'Schwere Kettenhaube',990,4,5),(80,'Schwerer Handschuh',1575,5,5),(81,'Schwerer Kettenarmschutz',2250,6,5),(82,'Schwere Kettenstiefel',2790,7,5),(83,'Schwere Kettenbeinschienen',3420,8,5),(84,'Schwere Kettentunika',4230,9,5),(85,'Armschutz für Drachenkrieger',5040,10,5),(86,'Handschuh für Drachenkrieger',5850,11,5),(87,'Stiefel für Drachenkrieger',6840,12,5),(88,'Beinschienen für Drachenkrieger',8010,13,5),(89,'Brustpanzer für Drachenkrieger',9000,14,5),(90,'Schild für Drachenkrieger',10350,15,5),(91,'Bluejeans',48,1,6),(92,'Baumwollhemd',225,2,6),(93,'Guter Bronzehelm',585,3,6),(94,'Guter Panzerhandschuh',990,4,6),(95,'Guter Bronzearmschutz',1575,5,6),(96,'Gute Bronzestiefel',2250,6,6),(97,'Guter Bronzebeinschutz',2790,7,6),(98,'Guter Bronzebrustpanzer',3420,8,6),(99,'Verzauberter Bronzehelm',4230,9,6),(100,'Verzauberter Bronzehandschuh',5040,10,6),(101,'Verzauberter Bronzearmschutz',5850,11,6),(102,'Verzauberte Bronzestiefel',6840,12,6),(103,'Verzauberte Bronzebeinschienen',8010,13,6),(104,'Verzauberter Bronzebrustpanzer',9000,14,6),(105,'Schützendes Einhornfell',10350,15,6),(106,'Fass',48,1,7),(107,'Lampenschirm',225,2,7),(108,'Perfekter Stahlhelm',585,3,7),(109,'Perfekte Stahlhandschuhe',990,4,7),(110,'Perfekte Stahlstiefel',1575,5,7),(111,'Perfekte Armschützer aus Stahl',2250,6,7),(112,'Perfekte Beinschienen aus Stahl',2790,7,7),(113,'Perfektes Brustschild aus Stahl',3420,8,7),(114,'Umhang aus Greif-Federn',4230,9,7),(115,'Zwergen Kettenhaube',5040,10,7),(116,'Zwergen Panzerhandschuhe',5850,11,7),(117,'Zwergen Kettenstiefel',6840,12,7),(118,'Zwergen Kettenarmschützer',8010,13,7),(119,'Zwergen Kettenbeinschützer',9000,14,7),(120,'Zwergen Kettenbrustschutz',10350,15,7),(121,'Feigenblatt',48,1,8),(122,'Kilt',225,2,8),(123,'Majestätischer Goldhelm',585,3,8),(124,'Majestätische Goldhandschuhe',990,4,8),(125,'Majestätische Goldstiefel',1575,5,8),(126,'Majestätische goldene Armschützer',2250,6,8),(127,'Majestätische goldene Beinschienen',2790,7,8),(128,'Majestätisches goldenes Brustschild',3420,8,8),(129,'Majestätisches Goldschild',4230,9,8),(130,'Goldverzierter Umhang',5040,10,8),(131,'Verzauberter Rubinring',5850,11,8),(132,'Verzauberter Saphirring',6840,12,8),(133,'Verzauberter Jadering',8010,13,8),(134,'Verzauberter Amethystring',9000,14,8),(135,'Verzauberter Diamantring',10350,15,8),(136,'Silberner Knopf',48,1,9),(137,'Nachtgewand aus Elfenseide',225,2,9),(138,'Handschuhe aus Elfenseide',585,3,9),(139,'Hausschuhe aus Elfenseide',990,4,9),(140,'Stirnband aus Elfenseide',1575,5,9),(141,'Leggings aus Elfenseide',2250,6,9),(142,'Tunika aus Elfenseide',2790,7,9),(143,'Umhang aus Elfenseide',3420,8,9),(144,'Ring der Nacht',4230,9,9),(145,'Ring des Tages',5040,10,9),(146,'Ring der Einsamkeit',5850,11,9),(147,'Ring des Friedens',6840,12,9),(148,'Ring des Mutes',8010,13,9),(149,'Ring der Keuschheit',9000,14,9),(150,'Der eine Ringe',10350,15,9),(151,'Pegasus\' Tarnumhang',5040,10,10),(152,'Pegasus\' Brustschild',4230,9,10),(153,'Pegasus\' Beinschützer',3420,8,10),(154,'Pegasus\' bessere Stiefel',2790,7,10),(155,'Pegasus\' Stiefel',2250,6,10),(156,'Pegasus\' Armschützer',1575,5,10),(157,'Pegasus\' Panzerhandschuhe',990,4,10),(158,'Pegasus\' Helm',585,3,10),(159,'Plateauschuhe',225,2,10),(160,'Freizeitanzug',48,1,10),(161,'Pegasus\' Federschmuck',5850,11,10),(162,'Pegasus\' Federgürtel',6840,12,10),(163,'Pegasus\' geschmücktes Bild',8010,13,10),(164,'Pegasus\' geschmückter Federring',9000,14,10),(165,'Pegasus\' geschmückte Krone',10350,15,10),(166,'Neue Klamotten',48,1,11),(167,'Hühnerkostüm',225,2,11),(168,'Fehdehandschuh der Gnade',585,3,11),(169,'Armschützer der Schönheit',990,4,11),(170,'Helm der Heilung',1575,5,11),(171,'Beinschützer des Glücks',2250,6,11),(172,'Stiefel der Helden',2790,7,11),(173,'Tunika der Toleranz',3420,8,11),(174,'Deckmantel der Zuversicht',4230,9,11),(175,'Ring der Rechtschaffenheit',5040,10,11),(176,'Nackenschutz des Selbstliebe',5850,11,11),(177,'Anhänger der Macht',6840,12,11),(178,'Brustschutz der Mildtätigkeit',8010,13,11),(179,'Schild der Überlegenheit',9000,14,11),(180,'Zepter der Stärke',10350,15,11),(181,'Drachenhaut Lederhelm',48,1,12),(182,'Drachenhaut  Beinschutz',225,2,12),(183,'Drachenhaut  Lederstiefel',585,3,12),(184,'Drachenhaut  Lederarmschutz',990,4,12),(185,'Drachenhaut  Lederleggings',1575,5,12),(186,'Drachenhaut  Ledertunika',2250,6,12),(187,'Drachenhaut Ledermantel',2790,7,12),(188,'Drachenhorn Helm',3420,8,12),(189,'Drachenhorn Beinschützer',4230,9,12),(190,'Drachenhorn Stiefel',5040,10,12),(191,'Drachenhorn Armschützer',5850,11,12),(192,'Drachenhorn Hosenträger',6840,12,12),(193,'Drachenhorn Brustschild',8010,13,12),(194,'Drachenhorn Tarnmantel',9000,14,12),(195,'Drachenkrallen Amulett',10350,15,12);
INSERT INTO `creatures` (`creatureid`, `creaturename`, `creaturelevel`, `creatureweapon`, `creaturelose`, `creaturewin`, `creaturegold`, `creatureexp`, `creaturehealth`, `creatureattack`, `creaturedefense`, `oldcreatureexp`, `createdby`, `location`) VALUES (1,'Unverschämter Schüler',1,'Verschlissenes Buch','Du hast diesen Schüler zum permanenten Nachsitzen verurteilt.',NULL,36,14,10,1,1,14,'anpera',0),(2,'Dornenstrauch',1,'verdammte Dornen','Wie können unbewegliche Objekte nur so wehrhaft sein?',NULL,36,14,10,1,1,14,'anpera',0),(3,'Blütenzauberin',3,'Blumenstängel','Diese Blume riecht bald nicht mehr gut',NULL,148,34,32,5,4,14,'anpera',0),(4,'Späher',3,'Stumpfer Dolch','Er konnte nur noch seinen Dolch wegwerfen, damit du ihn nicht bekommst.',NULL,148,34,32,5,4,14,'anpera',0),(5,'Amazone',3,'Pfeil und Bogen','Das wunderhübsche Kriegermädchen hat zum erstenmal einen Kampf verloren',NULL,148,34,32,5,4,14,'anpera',0),(6,'24 Amseln',3,'Vogelkacke','Nur weg hier.',NULL,148,34,32,5,4,14,'anpera',0),(7,'Junge Hexenschülerin',2,'Neu gelernte Zaubersprüche','Vielleicht hätte sie härter studieren sollen.',NULL,97,24,21,3,3,14,'anpera',0),(8,'Windan, der Barbar',2,'Federspeer','Er war wirklich nur ein Federgewicht',NULL,97,24,21,3,3,14,'anpera',0),(9,'Natter',2,'hypnotisierende Augen','Du unterbrichst den Blickkontakt, um dein eigenes Leben zu retten',NULL,97,24,21,3,3,14,'anpera',0),(10,'Steintroll',2,'Mühlsteinmahlzähne','Dieser Troll war steinhart hässlich',NULL,97,24,21,3,3,14,'anpera',0),(11,'Lag',2,'Unberechenbare Positionswechsel','Er war deiner kämpferischen Bandbreite einfach nicht gewachsen.',NULL,97,24,21,3,3,14,'anpera',0),(12,'Schreiende Todesfee',2,'Quälend schöne Stimme','Du stößt ihr deine Waffe in die Brust und beendest ihr Lied',NULL,97,24,21,3,3,14,'anpera',1),(13,'Stämmiger Mann',15,'Faszinierendes Absorbtionsvermögen','Fantasierend nicht faszinierend....Ha, Ha, Ha!',NULL,531,189,155,29,21,14,'theKlaus',0),(14,'zwergenhaftes Krallenäffchen',2,'Stück Baumrinde','Der seltsame kleine Affe fällt vom Baum und bleibt regungslos liegen.',NULL,97,24,21,3,3,14,'anpera',0),(15,'Schlammloch',2,'zähe Pampe','Es wird Stunden dauern, das wieder sauber zu bekommen',NULL,97,24,21,3,3,14,'anpera',0),(16,'Grunzendes Schwein',1,'Ringelschwänzchen','Mmmh, Schinken...',NULL,36,14,10,1,1,14,'anpera',0),(17,'Kleine lila Maus',1,'Lila Peitschenschwanz','Es steht geschrieben in schwarz auf weiss: diese seltsame Maus in Technicolor ist nicht mehr',NULL,36,14,10,1,1,14,'anpera',0),(18,'Einhornbaby',1,'Stumpfes Horn','Du fühlst dich wie ein Trottel dabei, etwas sooo süsses umgebracht zu haben',NULL,36,14,10,1,1,14,'anpera',0),(19,'Küstenräuber',5,'Gestohlenes Schwert','Dein Gold ist mein!',NULL,198,55,53,9,7,15,'anpera',0),(20,'Gigantischer Wassergeist',5,'Sintflutartige Wolkenbrüche','Der Wassergeist wurde auf einen Frühlingsschauer reduziert!',NULL,198,55,53,9,7,15,'anpera',0),(21,'Veteranenhahn',5,'ohrenbetäubendes Krähen','Es ist so still plötzlich...',NULL,198,55,53,9,7,15,'anpera',0),(22,'Kahlköpfiger Arzt',5,'Rostiges Skalpell','Tja, das war wohl DEIN Lebensfaden!',NULL,198,55,53,9,7,15,'theKlaus',1),(23,'Sendbote der Orks',5,'Diplomatie','Du warst nie für die Diplomatie geeignet.',NULL,198,55,53,9,7,15,'theKlaus',0),(24,'Rosa Dinosaurier',5,'Hilfreiche Art','Es sieht aus als wäre eine Person in dem Drachen gewesen.  Warum wohl?',NULL,198,55,53,9,7,15,'theKlaus',0),(25,'Zaubernder Gnom',5,'\"Skelett eines Familienangehörigen\"','Nachdem du sein Familienmitglied getötet hast, stürzt er sich schwachsinnig von einem Felsen.',NULL,198,55,53,9,7,15,'theKlaus',1),(26,'Ausgewachsenes Einhorn',5,'Mächtiges Horn','Ein Einhorn ist etwas schönes, sogar wenn es tot ist.',NULL,198,55,53,9,7,15,'anpera',0),(27,'Kleiner Hase',4,'Nadelscharfe Zähne','Er dachte, du würdest immer wegrennen!',NULL,162,45,43,7,6,15,'theKlaus',0),(28,'Monströser Staubhase',4,'Niesreiz','Du fegst den Hasen unter den teppich, als niemand hinsieht.',NULL,162,45,43,7,6,15,'theKlaus',0),(29,'kleiner Drachen',4,'heisse Luft','Für einen Moment hast du geglaubt, DAS war der legendäre grüne Drache.',NULL,162,45,43,7,6,15,'anpera',0),(30,'Goblinwächter',4,'Wächterhammer','harr harr harr',NULL,162,45,43,7,6,15,'anpera',0),(31,'Geflügelter Dämon des Todes',4,'Rote Glut','Du schneidest ihm den Kopf ab, um sicher zu sein, dass er tot ist.',NULL,162,45,43,7,6,15,'theKlaus',1),(32,'Nerviges Skelett',4,'Rostiges Schwert','Hmm, sein Oberschenkel wäre ein Leckerli für deinen Hund.',NULL,162,45,43,7,6,15,'theKlaus',1),(33,'Polar Bär',4,'Schreckliche Klauen','Der Bär muss aber wirklich etwas an seiner Einstellung arbeiten.',NULL,162,45,43,7,6,15,'theKlaus',0),(34,'Jack Torrance',4,'Hausmeisterbesen','Ich galube, das war mein letzter Schnaps',NULL,162,45,43,7,6,15,'theKlaus',0),(35,'Krümelmonster',3,'riesige Kekskrümel','Kein Wunder, dass es so schwächlich war. Da ist ja kaum was im Magen gelandet.',NULL,148,34,32,5,4,14,'anpera',0),(36,'Waldkobold',3,'nerviges Gekicher','Diesen Kobold hast du kleingehackt!',NULL,148,34,32,5,4,14,'anpera',0),(37,'Schlafwandler',8,'Müdigkeit','Dieser Schlafwandler wacht nie mehr auf!',NULL,302,89,84,15,11,19,'theKlaus',0),(38,'Schwarm Bienen',8,'Millionen Stiche','Du fühlst dich wie ein Nadelkissen, aber du lebst.',NULL,302,89,84,15,11,19,'theKlaus',0),(39,'Gordon der Käseesser',8,'Blauschimmel','Die Käseplatte ist serviert!',NULL,302,89,84,15,11,19,'theKlaus',0),(40,'Dampfgeist',8,'Siedendheisse Dampfdüsen','Jetzt ist gerade noch genug Dampf für einen Espresso übrig.',NULL,302,89,84,15,11,19,'theKlaus',0),(41,'Wildpferde',8,'Zugkraft','Ich glaube es stimmt, was gesagt wird. Wildpferde taugen nicht zu Karrenziehen.',NULL,302,89,84,15,11,19,'theKlaus',0),(42,'Meuchelmörder',8,'Langdolch','Meuchelmörder ermordet. Gibt\'s ne Belohnung?',NULL,302,89,84,15,11,19,'anpera',0),(43,'Tochter des Teufels',8,'Verdammt geiles Aussehen','Sie war eines der Mädchen, vor denen dich deine Mutter immer gewarnt hat.',NULL,302,89,84,15,11,19,'theKlaus',1),(44,'Spassvogel',7,'Schallendes Lachen','hahaha hihihi hohoho',NULL,268,77,74,13,10,17,'anpera',0),(45,'Untote Moorleiche',7,'Verrosteter Schlegel','Stirb an einem anderen Tag nochmal.',NULL,268,77,74,13,10,17,'anpera',0),(46,'Lehrer',7,'Hausaufgaben','Angriff: 1, Verteidigung: 1, so schauts aus!',NULL,268,77,74,13,10,17,'anpera',0),(47,'Lindsey, die Tochter von Erin dem Ninja-Eichhorn',7,'Erdnussschleuder','Alle Eichhörnchen sind dumme Nüsse.',NULL,268,77,74,13,10,17,'theKlaus',0),(48,'Grüner Alligator',7,'Alles zermalmende Zähne','Mensch!  Der hätte dich töten können!',NULL,268,77,74,13,10,17,'theKlaus',0),(49,'Sarg',7,'Schreckliche Warnungen','Die beste Waffe gegen Särge sind Holzwürmer.',NULL,268,77,74,13,10,17,'theKlaus',0),(50,'Verliebter Narr',7,'lachhafte Liebesbriefe','Jetzt muss ein anderer seine Briefe fertig schreiben!',NULL,268,77,74,13,10,17,'anpera',0),(51,'Marsha, die Frau die aus dem Dschungel kam',7,'Dressierte Affen','Arme Marsha, sie dachte, die Affen wären besser dressiert.',NULL,268,77,74,13,10,17,'theKlaus',0),(52,'Strauchdieb',6,'Schwerer Ast','Komisch. Er hatte gar keinen Strauch dabei.',NULL,234,66,64,11,8,16,'anpera',0),(53,'Schwarzer Tiger',6,'Klauen','Du schaust dir den Körper des Tigers an und überlegst, ob das nicht ein wunderbarer Bettvorleger wäre.',NULL,234,66,64,11,8,16,'theKlaus',0),(54,'Goldene Gans',6,'14 Karat Gold-Eier','Jetzt ist sie tot, aber zu schwer um sie ins Dorf zu bringen und zu Grillen. Verschenkte Zeit.',NULL,234,66,64,11,8,16,'theKlaus',0),(55,'Bettie der wunderbare Kung-Fu-Schmetterling',6,'gewaltige Kung-Fu-Flügel','Du hast im Kampf einen Schmetterling getötet. Du mußt jetzt wohl sehr stolz sein',NULL,234,66,64,11,8,16,'theKlaus',0),(56,'Troll Krieger',6,'Stählernes Breitschwert','Hmm, er roch lebend schon nicht sehr gute, wie wird er denn morgen riechen?',NULL,234,66,64,11,8,16,'theKlaus',0),(57,'Herz aus Stein',6,'Unromantische Gedanken','So, nun ist es zerbrochen.',NULL,234,66,64,11,8,16,'theKlaus',0),(58,'Clown des Todes',6,'Luftballontiere aus dem Jenseits','Du drückst kurz die Nase des Clown und gehst von dannen.',NULL,234,66,64,11,8,16,'theKlaus',0),(59,'Unsichtbarer Mann',6,'Etwas unsichtbares und sehr scharfes','Hmm, tot oder versteckt. Verdammt, ich seh ihn nicht.',NULL,234,66,64,11,8,16,'theKlaus',0),(60,'Magischer Pilz',6,'Tanzende Farben','Das ware wohl ein wenig zuviel vom eigenen Gift!',NULL,234,66,64,11,8,16,'theKlaus',0),(61,'Wütender Oger',12,'ausgerissener Baum','Nu bist du Baumfutter',NULL,435,141,125,23,17,31,'anpera',0),(62,'Magischer Spiegel',12,'Schmeichelnde Bemerkungen','Spieglein, Spieglein auf dem Boden, du gehörst jetzt zu den Toten.',NULL,435,141,125,23,17,31,'anpera',0),(63,'Söldner',12,'Blutgieriger Blick','Darauf ein frisches Ale!',NULL,435,141,125,23,17,31,'theKlaus',0),(64,'Der Teufel',11,'Ewige Verdammnis','Also für den Teufel war er nicht sehr heiß.',NULL,402,127,115,21,15,27,'theKlaus',1),(65,'Mitglied der Bürgerwehr',11,'Sack voll Türklinken','Dieses Gemetzel ekelt dich an.',NULL,402,127,115,21,15,27,'theKlaus',0),(66,'Racheengel',11,'Flammenschwert','Leben und sterben lassen. Das ist meine Rache!',NULL,402,127,115,21,15,27,'anpera',1),(67,'Soldat der Stadt Eythgim',11,'Kriegsschrei','Eythgim scheint einen persönlichen Krieg mit dir zu führen.',NULL,402,127,115,21,15,27,'anpera',0),(68,'Heulsuse',11,'Überflutung','Einen Schwamm! Ein Königreich für einen Schwamm!',NULL,402,127,115,21,15,27,'anpera',0),(69,'Pygmäen-Drachen',11,'Feueratem','Du hoffst, dass er nicht mit dem grünen Drachen verwand war.',NULL,402,127,115,21,15,27,'theKlaus',0),(70,'Eifriger Fotograf',11,'Blitzlichter','Jetzt kommt wieder kein Bild von dir in die Zeitung.',NULL,402,127,115,21,15,27,'theKlaus',0),(71,'Dein Spiegelbild im Wasser',11,'- deine Waffe','Wie dumm muss man sein, um sein eigenes Spiegelbild anzugreifen .... und zu gewinnen?',NULL,402,127,115,21,15,27,'anpera',0),(72,'Rotkehlchen der Glückseligkeit',11,'Erhebende Melodien','Glückseligkeit wurde schon immer überbewertet.',NULL,402,127,115,21,15,27,'theKlaus',0),(73,'Erin das Ninjaeichhörnchen',10,'Eichel werfender Wahnsinn','Das Eichhörnchen war wohl etwas geistesgestört!',NULL,369,114,105,19,14,24,'theKlaus',0),(74,'Fortula, die schlichte Katze',10,'Klauen und Zähne','Jetzt ist sie schlicht tot.',NULL,369,114,105,19,14,24,'theKlaus',0),(75,'Zombie',10,'Verrottendes Fleisch','Jetzt besteht er nur noch aus Fetzen, nicht wahr?',NULL,369,114,105,19,14,24,'theKlaus',0),(76,'Holzfällergeist',10,'Phantom Axt','Du weist nicht wie, aber du hast etwas getötet, das schon tot war.  Gut für dich.',NULL,369,114,105,19,14,24,'theKlaus',0),(77,'Kampfhund',10,'Eisenbeschlagene Zähne','Das wäre ein prächtiges Exemplar für Hundekämpfe gewesen. Schade drum.',NULL,369,114,105,19,14,24,'anpera',0),(78,'Bogenschütze',10,'Tödliches Zielen','Er brauchte so lange zum Zielen, dass du zu ihm liefst und ihn einfach in den Hintern getreten hast.',NULL,369,114,105,19,14,24,'anpera',0),(79,'Huhn',10,'spitzer Schnabel','Das Glück lächelt auf dich herab - du wirst heute gut essen.',NULL,369,114,105,19,14,24,'anpera',0),(80,'Gartenzwerg',10,'Ärgerliche Geschmacklosigkeit','Dummer Gartenzwerg. Was macht er auch im Wald?',NULL,369,114,105,19,14,24,'theKlaus',0),(81,'Wache der Stadt Eythgim',10,'Stossdegen','Die Bürger der Stadt werden sehr ärgerlich sein!',NULL,369,114,105,19,14,24,'theKlaus',0),(82,'Hungernder Künstler',9,'Armselige Pinselstriche','Der hat sich selbst totgemalt.',NULL,336,101,94,17,13,21,'theKlaus',0),(83,'Wuscheliges Frettchen',9,'Einschmeichelnde Niedlichkeit','Frettchen sind SO gewalttätig!',NULL,336,101,94,17,13,21,'theKlaus',0),(84,'Bösewicht aus einem Bong-Film',9,'Handy des Todes','Verdammt, wer wirft schon mit einem Handy?  Ich meine, das kann wirklich wehtun!',NULL,336,101,94,17,13,21,'theKlaus',0),(85,'Grosser Greif',9,'Schnabel und Krallen','Diese mystische Figur gibt es jetzt wirklich nicht mehr.',NULL,336,101,94,17,13,21,'theKlaus',0),(86,'Romulaner',9,'Konfusion über den falschen Film','Also im Fernsehn sahen sie tapferer aus!',NULL,336,101,94,17,13,21,'theKlaus',0),(87,'Dreizehiges Faultier',12,'Langsame Angriffe','Deine flinken Bewegungen waren ein wenig zu schnell für das Faultier.',NULL,435,141,125,23,17,31,'theKlaus',0),(88,'Tod',12,'Kalter Griff','Das ist er jetzt!  TOT!!!!!',NULL,435,141,125,23,17,31,'theKlaus',0),(89,'Kerberos',13,'Drei wiederkäuende Mägen','Jeder Atemzug ist besser als der letzte.',NULL,467,156,135,25,18,36,'theKlaus',0),(90,'Mann aus dem tiefen tiefen dunklen Wald',13,'Schnarchen und Beißen','Nun ist der Mann aus dem tiefen tiefen dunklen Wald endgültug tot.',NULL,467,156,135,25,18,36,'theKlaus',0),(91,'Teufel im blauen Anzug',13,'Verführerische Versprechungen','Aber du ziehst ja schwarze Anzüge vor.',NULL,467,156,135,25,18,36,'theKlaus',0),(92,'Rattenherde',8,'Unglaublich viele scharfe Zähne','Es geht auch ohne Flöte...',NULL,302,89,84,15,11,NULL,'anpera',0),(93,'Kommandant der Armee von Eythgim',13,'Siegertaktik','Du besiegst die Armee indem du ihren Führer tötest.',NULL,467,156,135,25,18,36,'theKlaus',0),(94,'Chink',15,'beschworene Doppelgänger','Er kam aus dem Nichts und es blieb von ihm nichts.','',531,189,155,29,21,0,'anpera',0),(95,'Pushmi Pullyew',13,'Wiedersprüchliche Argumente','Die Creatur ist sich nicht sicher ob sie tot ist oder lebt, aber du hast ihr ja die Entscheidung abgenommen.',NULL,467,156,135,25,18,36,'theKlaus',0),(96,'Großer Wal',13,'Schwanz','Du weißt, daß es dir in der Kneipe NIEMAND glauben wird, daß du im Wald von einem Wal angegriffen wurdest.',NULL,467,156,135,25,18,36,'theKlaus',0),(97,'Gorma der Leprakranke',13,'Fortschreitender Verfall','Sieht aus als wäre ihm seine Strategie abgefallen...',NULL,467,156,135,25,18,36,'theKlaus',0),(98,'Samurai Meister',14,'Daisho','Du verbeugst dich vor dem gefallenen Meister, bevor du weiterziehst.',NULL,499,172,145,27,20,42,'theKlaus',0),(99,'Prinz der Stadt Eythgim',14,'Bestechungsgold','Du bist nicht bestechlich aber er war sterblich.',NULL,499,172,145,27,20,42,'theKlaus',0),(100,'Knochenkrieger',15,'seltsam funkelndes Schwert','Seine Wegrenn-Taktik konnte ihm nicht die Knochen retten',NULL,531,189,155,29,21,49,'theKlaus',0),(101,'Wuschiger Wuschel',14,'Kahle männliche Dekopuppe','Der Wuschel war wohl nicht wirklich wuschig?',NULL,499,172,145,27,20,42,'theKlaus',0),(102,'Prinzessin der Stadt Eythgim',15,'Verführerische Worte','Sie wollte dich in Versuchung führen, aber du hast ihr wiederstanden.',NULL,531,189,155,29,21,42,'theKlaus',0),(103,'Hässliche Harpie',14,'Vergifteter Atem','Ihr Atem war schlimmer als ihr Aussehen, und du dachtest nicht, daß das möglich sein kann.',NULL,499,172,145,27,20,42,'theKlaus',0),(104,'Feldmaus',14,'Kautabak','Das war mal eine starke Maus!!!!',NULL,499,172,145,27,20,42,'theKlaus',0),(105,'König der Stadt Eythgim',16,'Königliche Befehle','Ich glaube das macht DICH jetzt zum König dieser Stadt.',NULL,563,207,166,31,22,49,'theKlaus',0),(106,'Zyklopenkrieger',15,'Feuerauge','Der tote Zyklope schaut dich starr aus einem Auge an.',NULL,531,189,155,29,21,49,'theKlaus',0),(107,'Amor',15,'Pinkfarbene Pfeile der Liebe','Du bist nun tot Amor. Du wirst NIE deine Liebe finden.',NULL,531,189,155,29,21,49,'theKlaus',0),(108,'Klatschkolumnenautorin',15,'An den Haaren herbeigezogene Stories','Sie war wohl nur die Ausgeburt eines verrückten Aliens, der Elvis imitiert.',NULL,531,189,155,29,21,49,'theKlaus',0),(109,'Teuflischer Zauberer',15,'Gequälte Seelen','Nun sind die armen Seelen frei.',NULL,531,189,155,29,21,49,'theKlaus',0),(110,'Artemis, Göttin der Jagd',15,'Geflügelte Hirsche','Der Mond weint um die getötete Artemis.',NULL,531,189,155,29,21,49,'theKlaus',0),(111,'Zentaur Bogenschütze',15,'Tödliche Treffsicherheit','Das perverse Mischlingswesen liegt still auf dem Boden.',NULL,531,189,155,29,21,49,'theKlaus',0),(112,'Mime',15,'Etwas eingebildetes','Sein Tod ist wie eine sehr schlechte Farce.',NULL,531,189,155,29,21,49,'theKlaus',0),(113,'Schwarzer Drachen',14,'Zähne und Klauen','Irgendwo hast du so einen Drachen schonmal gesehen....',NULL,499,172,145,27,20,42,'anpera',0),(114,'Mainzelmännchen',16,'Winzige Waffen','Der kleine Krieger stirbt mit einem ohnmächtigen Quietschen.',NULL,563,207,166,31,22,57,'theKlaus',0),(115,'Dunkelheit',16,'Selbsteingeredeter Terror','Du hast vor der Dunkelheit keine Angst mehr.',NULL,563,207,166,31,22,57,'theKlaus',0),(116,'König der Berge',16,'Göttliche Wut','Der König ist tot, es lebe der König!',NULL,563,207,166,31,22,57,'theKlaus',0),(117,'Uriger Ösi',10,'Unverständlicher Dialekt','\"Do muaßt scho friara aufsteh\', du Zniachtl!\"',NULL,369,114,105,19,14,NULL,'theKlaus',0),(118,'Mephisto',14,'Kugelblitze','Er hat nichts fallen lassen! Das trifft dich härter als seine Magie...',NULL,499,172,145,27,20,42,'anpera',0),(119,'Eisdrachen',13,'Frostatem','Du hast ihn besiegt, dir aber sicher eine Erkältung eingefangen.',NULL,467,156,135,25,18,36,'anpera',0),(120,'Carrie',3,'Telekinese','Das Schuldach war wohl doch zu schwer!',NULL,148,34,32,5,4,NULL,'theKlaus',0),(121,'Football Fan',6,'Verrückte Cheerleader','Dieser Fan hat jetzt keinen Spass mehr.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(122,'König Agrippa',13,'Flammende Flügelmuttern','Du starrst auf seine qualmenden Überreste und sinnierst über den Sinn von flammenden Flügelmuttern.',NULL,467,156,135,25,18,NULL,'theKlaus',0),(123,'Gigant',13,'Überwältigende Keule','Aaaah - beinahe wäre er auf dich gefallen!',NULL,467,156,135,25,18,36,'anpera',0),(124,'Herrenausstatter',5,'Riesenhut','Tja, solche Hüte sind aus der Mode.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(125,'Berufsverkehr-Pendler',11,'Strassenkreutzer','Auf diesen Waldwegen konnte er mit dieser Geschwindigkeit nicht gewinnen.',NULL,402,127,115,21,15,NULL,'theKlaus',0),(126,'Nachtschwester',7,'Kopfkissen','Schade, dass sie tot ist, ich mochte sie.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(127,'Ulysses Wolfgang',14,'Lächerliche Lügen','Tod den Lügen!  Tod Ulysses Wolfgang',NULL,499,172,145,27,20,NULL,'anpera',0),(128,'Verrückte Audrey',9,'Gefräßige Kätzchen','Ein kleiner Stups und Audrey und ihre Kätzchen sind Geschichte.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(129,'Strahlende glückliche Menschen',5,'Hände des Schreckens','Sie wollten nur deine Freunde sein.  Du Leichtgläubiger.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(130,'Teletubbie',1,'Hallo!!!','Winke Winke!',NULL,36,14,10,1,1,NULL,'anpera',0),(131,'Andre Linoge',4,'Stock','Du solltest mir geben, was ich will. Aber nicht mich töten!!!',NULL,162,45,43,7,6,NULL,'theKlaus',0),(132,'Enormer Wollknäul',5,'unglaublich abflussverstopfende Wirkung','In die Kanalisation gespült, Aaaaargh!!!!',NULL,198,55,53,9,7,NULL,'theKlaus',0),(133,'Annie Wilkes',4,'Rasenmäher','Und das, obwohl ich dein größter Fan war!',NULL,162,45,43,7,6,NULL,'theKlaus',0),(134,'Verführerische Vampirin',14,'temperamentvolle Bewegungen','Es war eine Schande sie zu töten.',NULL,499,172,145,27,20,NULL,'anpera',1),(135,'Vampirus der Fledermausgott',16,'Göttliche Macht','Du bist sogar noch göttlicher als er!',NULL,563,207,166,31,22,NULL,'anpera',1),(136,'Methan-Mann',7,'Übele Gase','Das müssen die Bohnen gewesen sein, die er gegessen hat!',NULL,268,77,74,13,10,NULL,'theKlaus',0),(137,'Wuschiges Mammut',8,'Sein Handlanger, das Gnu','Du kletterst auf die Überreste des Mammut und erklärst Dich zum König oder Königin.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(138,'Kurt Barlow',3,'Vampirzähne','Mist, das war wohl mein letzter Biß!',NULL,148,34,32,5,4,NULL,'theKlaus',0),(139,'Ein Fledermäuschen',1,'winzige Flatterflügel','Dummes Ding',NULL,36,14,10,1,1,NULL,'anpera',1),(140,'Kleine Fledermaus',2,'Kleine Giftzähne','Der kleine Säuger fällt auf den Boden',NULL,97,24,21,3,3,NULL,'anpera',1),(141,'Förster',3,'Jagdflinte','In seinem Rucksack findest du das Buch \"Drachensuche für Dummies\"',NULL,148,34,32,5,4,NULL,'theKlaus',0),(142,'Lelant Gaunt',4,'Intrigen','Hätte nie gedacht, dass mein Laden pleite macht!',NULL,162,45,43,7,6,NULL,'theKlaus',0),(143,'Einsiedler, der im Wald wohnt',5,'selbstgebastelte Schleuder','Er ermahnt Dich während er stirbt: \"Verlass den Drachenwald.\"',NULL,198,55,53,9,7,NULL,'theKlaus',0),(144,'Mitglied der anonymen Drachenliebhaber',6,'Plüschdrache','Wenn jemand einen Button trägt, mit der Aufschrift \"Ich liebe Drachen\", ist er nicht mehr so anonym, wie er denkt!',NULL,234,66,64,11,8,NULL,'theKlaus',0),(145,'Drachenwächter, 1. Klasse',8,'Nervige Sprüche','Klassenziel nicht erreicht!',NULL,302,89,84,15,11,NULL,'theKlaus',0),(146,'Senior Drachenwächter',9,'Höhlenforscherausstattung','Du findest ein Exemplar von \"Höhlendrachen und wo man sie findet.\" in seinem Rucksack.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(147,'Meister der Drachenwächter',10,'Macht des Versteckens','Du wunderst dich, warum niemand die Wächter bewacht.',NULL,369,114,105,19,14,NULL,'theKlaus',0),(148,'Junior Drachenbändiger',11,'10-Fuss lange Drachenlanze','Gut, dass so eine Lanze nur bei Drachen Wirkung erzielt!',NULL,402,127,115,21,15,NULL,'theKlaus',0),(149,'Junior Drachenbändiger',12,'Lange Peitsche','Wenn er nicht den Unterschied zwischen dir und einem Drachen erkennt, hat er sein leben verpennt.',NULL,435,141,125,23,17,NULL,'theKlaus',0),(150,'Senior Drachenbändiger',13,'Sehr großer Hulahupp-Reifen','Du überlegst dir, ob es gut war ihn zu töten. Du hättest gerne gesehen, wie ein Drachen durch den Reifen hüpft.',NULL,467,156,135,25,18,NULL,'theKlaus',0),(151,'Meister der Drachenbändiger',14,'Gezähmter Drache','Nachdem du den Meister getötet hast, rennt der Drache furchtvoll davon.',NULL,499,172,145,27,20,NULL,'theKlaus',0),(152,'Drachenreiter im Training',15,'Mechanischer Bulle','So lernen die Drachenreiten????',NULL,531,189,155,29,21,NULL,'theKlaus',0),(153,'Drachenreiter',16,'Fliegender Drachen','Ein gut gezielter Schuß holt sie beide vom Himmel auf den Boden der Tatsachen zurück.',NULL,563,207,166,31,22,NULL,'theKlaus',0),(154,'Eingefleischter Drachenbeobachter',7,'Fernglas','Alles was er sagen konnte war: \"Pssssst,, du verscheuchst die Drachen!\"',NULL,268,77,74,13,10,NULL,'anpera',0),(155,'Camper',2,'Marshmallow Röststock','Mit dem letzten Atem spricht er: \"...und ich hab nichtmal den Drachen gesehen.\"',NULL,97,24,21,3,3,NULL,'anpera',0),(156,'Mittelgroße Fledermaus',3,'Markerschütternde Schreie','Getötet, just for fun.',NULL,148,34,32,5,4,NULL,'theKlaus',1),(157,'eine große Fledermaus',4,'Guano','Ich glaube jetzt ist ein Bad fällig!',NULL,162,45,43,7,6,NULL,'theKlaus',1),(158,'Eine gigantische Fledermaus',5,'Festkrallen und Beißen','Warum fliegen Kinofledermäuse immer in die Haare der Opfer?',NULL,198,55,53,9,7,NULL,'theKlaus',1),(159,'Ein Vampirfledermäuschen',6,'Messerscharfe dünne Zähne','Bei der Wiedergeburt sollte es wohl eher ein Moskito werden.',NULL,234,66,64,11,8,NULL,'theKlaus',1),(160,'Kleine Vampirfledermaus',7,'Tödliche Fangzähne','Als sie auf dem Boden liegt, zertritts du sich noch gründlich!',NULL,268,77,74,13,10,NULL,'theKlaus',1),(161,'Eine mittelgroße Vampirfledermaus',8,'Echos','Wer hat behauptet, daß dies Fledermaus  \"mittelgroß\" ist?  Kann sein, daß es eine junge Riesenfledermaus war.',NULL,302,89,84,15,11,NULL,'theKlaus',1),(162,'Riesige Vampirfledermaus',9,'Blutdurst','Hmm, beim Roten Kreuz habe ich mehr Blut gespendet.',NULL,336,101,94,17,13,NULL,'theKlaus',1),(163,'Vampir in Fledermausgestalt',10,'Schlechter rumänischer Akzent','\"Ich vollte doch nur dein Blud!\"',NULL,369,114,105,19,14,NULL,'theKlaus',1),(164,'Prinz der Vampirfledermäuse',11,'Tödlicher Griff','Und du dachtest Vampire wären Christdemokraten.',NULL,402,127,115,21,15,NULL,'theKlaus',0),(165,'König der Vampirfledermäuse',12,'Rote Augen','Du beschließt zu verschwinden, bevor der Rest der Fledermäuse kommt um ihren König zu rächen.',NULL,435,141,125,23,17,NULL,'theKlaus',1),(166,'Magischer Vampir',13,'Versteinernde Sprüche','Ein kalter Schauer läuft über deinen Rücken .  Du wärst jetzt lieber in der Kneipe.',NULL,467,156,135,25,18,NULL,'theKlaus',0),(167,'Wahnsinnige Vampirfledermaus',15,'Zahlreiche Attacken','Warum gibt es so verdammt viele Fledermäuse hier im Wald?',NULL,531,189,155,29,21,NULL,'theKlaus',1),(168,'Wanderer',1,'Wanderstab','Seine letzten Worte waren: \"...Ich muss den Drachen beschützen\"',NULL,36,14,10,1,1,NULL,'anpera',0),(169,'Mummelgreis des Winters',9,'Bittere Kälte','Du hebst deine Fäuste über seinen Tod. Armselige Leiche.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(170,'Barfliege',1,'Alkoholfahne','Gut, dass du das Biest erledigt hast, bevor es die Zirrhose getan hätte!',NULL,36,14,10,1,1,NULL,'anpera',0),(171,'Geistesgestörter Gnom',1,'Ein zugehängter Spiegel','Bin ich so doof!',NULL,36,14,10,1,1,NULL,'theKlaus',0),(172,'Regierung',7,'Steuern','Diese Steuerrückzahlung bringst du auf die Bank',NULL,268,77,74,13,10,NULL,'anpera',0),(173,'Herrin des Sees',10,'Excalibur','Nimm das, du Wasserflittchen!',NULL,369,114,105,19,14,NULL,'theKlaus',0),(174,'kleiner Bär',2,'Pranken','Schade, der gute Pelz ist vom Kampf völlig durchlöchert',NULL,97,24,21,3,3,NULL,'anpera',0),(175,'Untoter Zenturio',5,'Bronzespeer','Hmm. Jetzt ist er richtig tot.',NULL,198,55,53,9,7,NULL,'theKlaus',1),(176,'Verrückter Barde',2,'defekter Pentameter','Wer kann hier nicht singen?',NULL,97,24,21,3,3,NULL,'theKlaus',0),(177,'Dürrer Mann',1,'Dornenzweig','Und ich dachte, ich könnte über Wasser gehen.',NULL,36,14,10,1,1,NULL,'theKlaus',0),(178,'Untoter Ruderer',1,'Vergammeltes Ruder','Komisch ... hab hier gar kein Wasser in der Nähe gesehen...',NULL,36,14,10,1,1,NULL,'anpera',1),(179,'Goblin Helferlein',1,'Stumpfes Messer','Wer hätte gedacht, dass Goblins Helfer haben?',NULL,36,14,10,1,1,NULL,'anpera',0),(180,'Grosse haarige Spinne',1,'Klebrige Spinnweben','Ich *HASSE* Spinnen!',NULL,36,14,10,1,1,NULL,'anpera',0),(181,'streunende Katze',1,'nächtliche Katzenmusik','Endlich! Ruhe in der Nacht.',NULL,36,14,10,1,1,NULL,'anpera',0),(182,'Zeichentrickhase',1,'Dumme Witze','Th- Th- That\'s all folks!',NULL,36,14,10,1,1,NULL,'theKlaus',0),(183,'Verärgerte Meise',2,'unablässiges Plappern','Nicht mein Tag.',NULL,97,24,21,3,3,NULL,'theKlaus',0),(184,'tollwütige Maus',1,'Kleine Zähnchen','Diese kleinen Zähnchen haben WEH getan!',NULL,36,14,10,1,1,NULL,'anpera',0),(185,'lebendiger Zweig',1,'Beeren und Dornen','Ich habe ihn umgeknickt wie einen dürren .... naja, Zweig',NULL,36,14,10,1,1,NULL,'anpera',0),(186,'Der Große Bogeyman',3,'In die Finger beissen, während du schläfst','Ok.. Das war blöd.  Aber nicht gruselig.. Sorry für alles.. Ich denke, ich lasse heute Nacht das Licht an.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(187,'hungriger Copperfield-Zombie',2,'schlecht gemachte Zauberkunststücke','Das nächste Mal esse ich dich besser..',NULL,97,24,21,3,3,NULL,'theKlaus',0),(188,'Stephen King',2,'1000 Manuskripte','Und ich schreibe doch weiter.',NULL,97,24,21,3,3,NULL,'theKlaus',0),(189,'Junger Ghoul',2,'gepiercte Fingernägel','Du lässt ihn als Futter für die anderen Ghouls..',NULL,97,24,21,3,3,NULL,'theKlaus',1),(190,'Klappriges Skelett',2,'Rostiger Nagel','Asche zu Asche, Skelett zu Staub.',NULL,97,24,21,3,3,NULL,'theKlaus',1),(191,'Frisch gestorbener Zombie',2,'Fäuste','Jetzt kann ich in Frieden ruhen.',NULL,97,24,21,3,3,NULL,'theKlaus',1),(192,'Feenhund',2,'glühende Augen','Die Lämpchen in seinen Augen brennen durch.',NULL,97,24,21,3,3,NULL,'theKlaus',1),(193,'Jung-Zauberer',3,'Lebensabsaugende Sprüche','Er macht einen letzten Atemzug und zerschmilzt zu einer übelen Brühe.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(194,'Walddieb',3,'Vergiftetes Kurzschwert','Seine Taschen sind leer. Ich glaube, er war ein schlechter Dieb.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(195,'Vermodertes Skelett',3,'Verfaulte Fäuste','Uuups, jetzt verfault der Rest auch noch',NULL,148,34,32,5,4,NULL,'theKlaus',1),(196,'Ärgerliche Fee',3,'Gewaltiger Feenstaub','Hmmm, jetzt hat mich mein Staub gepudert.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(197,'Goblin Jäger',3,'ein Kurzbogen','Nur einer? Treten die sonst nicht in Rudeln auf?',NULL,148,34,32,5,4,NULL,'theKlaus',0),(198,'Tolpatschiger junger Bär',3,'Scharfe Krallen','So puzige junge Bärchen haben hier nichts verloren.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(199,'Wiederbelebter Kartoffelsack',3,'1000 faulige Kartoffeln','Hmmm, das war wohl nichts mit dem Wiederbeleben!',NULL,148,34,32,5,4,NULL,'theKlaus',0),(200,'Kackwiesel',4,'stinkende Fürze','So ein Scheiss..........',NULL,162,45,43,7,6,NULL,'theKlaus',0),(201,'Der Buick',4,'Offener Kofferraum','Sprit alle. Und nun?',NULL,162,45,43,7,6,NULL,'theKlaus',0),(202,'George Stark',4,'Schwere Bücher','Scheiß Sperlinge',NULL,162,45,43,7,6,NULL,'theKlaus',0),(203,'Dampf Geist',4,'Verdammt heisser Dampf','War wohl doch nur heisse Luft, hä?',NULL,162,45,43,7,6,NULL,'theKlaus',0),(204,'Ruheloser Zombie',4,'Zerbrochenes Langschwert','Endlich hat er Ruhe.',NULL,162,45,43,7,6,NULL,'theKlaus',1),(205,'Zombie Soldat',4,'Rostiger Speer','Sein letzter Befehl: Gehe zur Hölle..',NULL,162,45,43,7,6,NULL,'theKlaus',1),(206,'Cujo',4,'Tollwut','Autsch, jetzt hast du mir das Fell über die Ohren gezogen.',NULL,162,45,43,7,6,NULL,'theKlaus',1),(207,'Tommyknocker',4,'Strahlenwaffe','grzaufdff alkdfjasdfl kadfjdfj (Marsianisch) .',NULL,162,45,43,7,6,NULL,'theKlaus',0),(208,'Blaine der Mono',4,'Rätsel','Mist, du weisst wohl alles!!!!!!!!',NULL,162,45,43,7,6,NULL,'theKlaus',1),(209,'Fliegender Dolch',4,'Rasiermesserscharfer Stahl','Der Dolch zersplittert, als er den Boden berührt.',NULL,162,45,43,7,6,NULL,'theKlaus',0),(210,'Goblin Kämpfer',5,'gebogenes Kurzschwert','Tot ... und vergessen.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(211,'Andy der Roboter',5,'Killerhoroskope','Tja, heute stand wohl nichts gutes in deinen Sternen.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(212,'Arbeitswütiger Elefant',2,'zuviel Arbeit','Arg, dafür muss ich Überstunden schieben.......',NULL,97,24,21,3,3,NULL,'theKlaus',0),(213,'Der Schlammmann',5,'verzauberter Schlamm','Pech, der Schlamm trocknet in der heißen Sonne.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(214,'Lupo, der hypnotisierende Chihuahua',5,'Grauer Star','Du schaffst es, den großen hypnotischen Augen zu entkommen...',NULL,198,55,53,9,7,NULL,'theKlaus',0),(215,'Ghoul',5,'Hunger auf Fleisch','Der Ghoul fällt zu Boden mit einem Stück Fleisch zwischen den Zähnen.',NULL,198,55,53,9,7,NULL,'theKlaus',1),(216,'Heruntergekommener Halsabschneider',5,'Rasiermesserscharfer Dolch','Und wieder ein Bandit weniger im Wald.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(217,'Berserker Ork',5,'Orkische Streitaxt','Gruuuunnnzzzzzzz....',NULL,198,55,53,9,7,NULL,'theKlaus',0),(218,'Verrückter Holzfäller',5,'Stumpfe Axt','Hmm, der ist jetzt wohl auf die richtige Größe zurechtgestutzt.',NULL,198,55,53,9,7,NULL,'theKlaus',0),(219,'Tanzender Elefant',3,'schwingender Rüssel','Du hast mich besiegt wie eine Maus.',NULL,148,34,32,5,4,NULL,'theKlaus',0),(220,'Waldkatze',6,'Bedrohliche Krallen','Ausgeschnurrt !!!!!!!!',NULL,234,66,64,11,8,NULL,'theKlaus',0),(221,'Reisender Geisterbeschwörer',6,'Ein untoter Riese','Der Geisterbeschwörer schwebt als schwarze Wolke davon *puff*.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(222,'Eiskaltes Skelett',6,'Die Kälte des Grabes','Ich würde mir wünschen, dass einer von diesen Kollegen das Ale in der Kneipe kühlen würde!',NULL,234,66,64,11,8,NULL,'theKlaus',1),(223,'Frost Geist',6,'Kälte bis ins Knochenmark','Und wieder einen noch kälter gemacht.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(224,'Geist eines Drachenjägers',6,'Warnung vor dem Schicksal','Jeder fragt sich, was im wohl passiert ist.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(225,'Doppleköpfiger Magier',6,'Dopplet bedrohliche Zaubersprüche','Zwei Köpfe sind nicht besser als einer. Man muss nur einen mehr abschlagen.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(226,'Geisterwolf',6,'geisterhaftes Heulen','So, jetzt ist Ruhe.  Endgültig.',NULL,234,66,64,11,8,NULL,'theKlaus',1),(227,'Hölzerner Golem',6,'Eichenholzfäuste','Die Wahrhaftigkeit gab dir das Leben, die Wahrhaftigkeit befreite dich auch wieder davon!',NULL,234,66,64,11,8,NULL,'theKlaus',0),(228,'Behinderte Ente',6,'verdrehte Flügel','Es gibt 50 Arten, eine Ente zu tranchieren.',NULL,234,66,64,11,8,NULL,'theKlaus',0),(229,'Dunkler Druide',7,'Korruptes Wesen','Jo man, ich war wohl besser.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(230,'Eidechsenmann',7,'Miese Bogenschützenfähigkeiten','Ich weiss, wo man aus ihm ein paar schöne Stiefel machen lassen kann,',NULL,268,77,74,13,10,NULL,'theKlaus',0),(231,'Diabolischer Diener',7,'Dämonisches Labyrinth','Seine Rüstung zischt, als er zu einem kleinen Häufchen zerschmilzt.',NULL,268,77,74,13,10,NULL,'theKlaus',1),(232,'Gigantische Baumspinne',7,'Gesponnene Geschosse','Nachdem du sie halbiert hast, ist sie garnicht mehr so gross.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(233,'Flammender Zombie',7,'Fäuste aus Feuer','Du bläste seine Flamme des Lebens aus, steckst dir aber vorher eine Zigarette an ihr an.',NULL,268,77,74,13,10,NULL,'theKlaus',1),(234,'Gespenstischer Zauberer',7,'Sprüche der Dunkelheit','Und es werde Licht.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(235,'Herr der Zauberer',7,'Armee von Untoten','Du tötest den Zauberer und seine Lakaien zerfallen zu Staub.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(236,'Anregende Finsternis',7,'Finsternis der 1000 Nächte','Leichte Beschwingtheit kehrt in diesen Teil des Waldes zurück.',NULL,268,77,74,13,10,NULL,'theKlaus',1),(237,'Tempelwächterstatue',7,'Marmorfäuste','So, und wo ist der Tempel?',NULL,268,77,74,13,10,NULL,'theKlaus',0),(238,'Eulenbär',7,'Klauen und eine bärige Umarmung','Ich will nicht wissen, wo sie den ausgebrütet haben.',NULL,268,77,74,13,10,NULL,'theKlaus',0),(239,'Der Mann in Schwarz',8,'Schwarzer Zauber','Nichts desto trotz. Tot isser!',NULL,302,89,84,15,11,NULL,'theKlaus',0),(240,'Gnom Illusionist',8,'Grausame Illusionen','Die Illusionen gab es nur in seinem Kopf.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(241,'Dämonisches Skelett',8,'Teuflische Zeichen','Die Geister seiner Opfer haben es in die Hölle geholt.',NULL,302,89,84,15,11,NULL,'theKlaus',1),(242,'Verrückter Druidenmeister',8,'Irres Lachen','Das irre Lachen starb mit ihm.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(243,'Wassergeist',8,'Sprüche des Wassers','Jetzt hab ich ihn nass gemacht.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(244,'Erdgeist',8,'Erdbebundene Zaubersprüche','Er war aber etwas schmutzig.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(245,'Waldriese',8,'Entwurzelter Baum','Bist jetzt etwas eingetrocknet, grüner Mann?',NULL,302,89,84,15,11,NULL,'theKlaus',0),(246,'Dämonischer Ritter',8,'Diabolische Lanze','Gute Nacht, edler Ritter.',NULL,302,89,84,15,11,NULL,'theKlaus',1),(247,'Riesenzombie',8,'Gigantische Fäuste','Je größer sie sind, desto mehr stinken sie!',NULL,302,89,84,15,11,NULL,'theKlaus',1),(248,'Frost Geist',9,'Die kühle Berührung des Grabes','Als du dich von dem Kampf erholst, schmilzt der Geist hinweg.',NULL,336,101,94,17,13,NULL,'theKlaus',1),(249,'Kleiner Walddrache',9,'Zuschnappende Reißzähne','Drache.. OK. Grün... OK.  Mächtig.. Nönö.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(250,'Ein Rudel fleischfressender Lemuren',9,'Jammern und Heulen','Was zum Teufel ist ein Lemure??',NULL,336,101,94,17,13,NULL,'theKlaus',0),(251,'Albino-Bär aus der Gruft',9,'Faulig stinkende Klauen','Du fertigst den Bär Ruckzuck ab und schaust nach ob es noch mehr davon gibt:',NULL,336,101,94,17,13,NULL,'theKlaus',0),(252,'Der schwarze Ritter des Tales',9,'Ebenholzschwert','Als er stirbt, belegt er dich mit dem Fluch NIE den Drachen zu besiegen.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(253,'Elmearischer Spion',9,'Kleiner Dolch','Er isst seine Informationen auf, bevor du sie an dich nehmen kannst..',NULL,336,101,94,17,13,NULL,'anpera',0),(254,'Schleichender Schatten',9,'Krallen der Dunkelheit','Du hast ihn dorthin geschickt, wo er herkam.',NULL,336,101,94,17,13,NULL,'theKlaus',1),(255,'Geisterbeschwörender Ur-Zauberer',9,'Schreie von 1000 Seelen','Im Sterben explodiert er in einer Säule von schwarzen Flammen!',NULL,336,101,94,17,13,NULL,'theKlaus',0),(256,'Eiserner Golem',9,'Verrostete Fäuste','Rostentferner hätte ihm gutgetan.',NULL,336,101,94,17,13,NULL,'theKlaus',0),(257,'Höllenhund',9,'Feuriger Atem','Er zerplatzt in lauter kleine Flammen und versinkt in der Erde.',NULL,336,101,94,17,13,NULL,'theKlaus',1),(258,'Kooperativer Lakai',7,'Schlagwörter','Das war wohl nix..',NULL,268,77,74,13,10,NULL,'theKlaus',0),(259,'Anwalt von Microsoft',8,'Klageschriften','Wieder ein Anwalt, der nie wieder Ärger macht!',NULL,302,89,84,15,11,NULL,'theKlaus',1),(260,'Ein alter Grossvater',3,'Geschichten, die niemand hören will','Das erinnert dich daran, dass du deine Schuhe besohlen lassen willst',NULL,148,34,32,5,4,14,'theKlaus',0),(261,'chinesischer Koch',3,'Katzenfutter','Shin shang shong',NULL,148,34,32,5,4,14,'anpera',0),(262,'Passierte Erbsen',5,'Grüner Schleim','Lasst uns für die Erbsen beten.',NULL,198,55,53,9,7,15,'theKlaus',0),(263,'Halbfertiger Magier',8,'Schmerzhafter Zauber','Der Kampf war nur halb so schwer wie erwartet.',NULL,302,89,84,15,11,19,'theKlaus',0),(264,'Bürger von Eythgim',9,'Verunglimpfung','Verflucht, was hab ich ihm getan?',NULL,336,101,94,17,13,21,'theKlaus',0),(265,'Alte Vettel',9,'Verwunschene rote Rosen','Jetzt ist sie dran mit dem verzauberten Schlaf.',NULL,336,101,94,17,13,21,'theKlaus',0),(266,'Wütender Büffel',9,'Trampelnde Hufe','Weisst du wie man einen solchen Büffel stoppt?  Nimm ihm seine Kreditkarte weg!',NULL,336,101,94,17,13,21,'theKlaus',0),(267,'Bauer',9,'Simple Taktik','Tja, das war ein schlechter Zug!',NULL,336,101,94,17,13,21,'theKlaus',0),(268,'Verrückter Fussballmoderator',12,'Lautes Gebrüll','TOOOOOOOOOOOOOR!!!!!!',NULL,435,141,125,23,17,31,'anpera',0),(269,'Herr der Zeit',12,'Alte Zeit','Der Sieg freut dich nicht, denn du weißt, daß er wiederkommt.',NULL,435,141,125,23,17,31,'theKlaus',0),(270,'Bogenschütze aus der Stadt Eythgim',12,'Flammende Pfeile','Der Baum neben dir brennt. Lösche ihn lieber.',NULL,435,141,125,23,17,31,'theKlaus',0),(271,'Beseelte Sturmwolke',12,'Blitze','Der Sturm ist vorüber und du siehst den blauen Himmel durch die Reste der Wolke hindurchblitzen.',NULL,435,141,125,23,17,31,'theKlaus',0),(272,'Engelhaftes bezauberndes Kind',1,'Sonderbare Fragen','Du denkst es war die Alliteration die es erledigt hat.',NULL,36,14,10,1,1,NULL,'anpera',0),(273,'Verwirrter Gnom',1,'ein verhängter Spiegel','Was passiert, wenn ICH sowas mache?',NULL,36,14,10,1,1,NULL,'anpera',0),(274,'Wassergeist',1,'Wasserspritzer','Das war erfrischend.',NULL,36,14,10,1,1,NULL,'anpera',0),(275,'kleines Bäumchen',1,'Arrrr!','Aha! Ein Zahnstocher',NULL,36,14,10,1,1,NULL,'anpera',0),(276,'Forumuser',2,'unkontrollierter Spam','Stopp Spam!',NULL,97,24,21,3,3,NULL,'anpera',0),(277,'untoter Newbie',2,'ignorierte F.A.Q.','Er hätte vielleicht doch mal die F.A.Q. lesen sollen...',NULL,97,24,21,3,3,NULL,'anpera',1),(278,'Seelenfresser',8,'unsagbarer Appetit','Fahr zur Hölle mit all den Seelen in dir.',NULL,302,89,84,15,11,NULL,'anpera',1),(279,'Hundehaufen',1,'unmotiviertes Herumliegen','Man, das war schei...',NULL,36,14,10,1,1,NULL,'anpera',0),(280,'Untoter Greifvogel',6,'Knochenklaue','Du hast nun Hunger auf Hähnchenkeule',NULL,234,66,64,11,8,NULL,'theKlaus',1),(281,'Nachtmähre',5,'Donnernde Hufe','Du überlegst, ob das ein geeignetes Reittier gewesen wäre.',NULL,198,55,53,9,7,NULL,'theKlaus',1),(282,'Wilder Nordmann',8,'Kriegshammer','Wir die scheint, stirbt der Nordmann mit einem Lächeln im Gesicht.',NULL,302,89,84,15,11,NULL,'theKlaus',0),(283,'Besessener Magier',5,'Schwarze Magie','Sei 7 mal verflucht....',NULL,198,55,53,9,7,NULL,'theKlaus',0),(284,'Dunkler Paladin',8,'Verfluchtes Schwert','Danke, dass du meine Seele erlöst hast!',NULL,302,89,84,15,11,NULL,'theKlaus',0),(285,'Schneemann',3,'Schneeball','.... das wurde zu heiss!',NULL,148,34,32,5,4,NULL,'theKlaus',0),(286,'Plymouth',3,'Abgase','too fast, too furious',NULL,148,34,32,5,4,NULL,'theKlaus',0),(287,'Clown',3,'Ballon','zurück in die Kanäle',NULL,148,34,32,5,4,NULL,'theKlaus',0),(288,'Cicero',15,'Wohlüberlegtes Gelaber in unverständlichem Latein','Jetzt war er mit seinem Latein am Ende',NULL,531,189,155,29,21,NULL,'anpera',0),(289,'Versicherungsvertreter',14,'Seelenfänger','Hoffentlich hatte er eine gute Lebensversicherung',NULL,499,172,145,27,20,NULL,'anpera',0),(290,'Schattenkrieger',13,'Unsichtbare Klinge','Des Teufels Schergen schwinden dahin.',NULL,467,156,135,25,18,NULL,'anpera',1),(291,'Brennender Bush',12,'Wurzel des Bösen','Du bezweifelst, dass du alles erwischt hast.',NULL,435,141,125,23,17,NULL,'anpera',0),(292,'Bluescreen',12,'Rüstungsschutzverletzung','Da will man mal eine schwere Ausnahme machen und dann sowas...',NULL,435,141,125,23,17,NULL,'Net',0),(293,'Einsamkeit',17,'Stille','Wie hört es sich an, mit einer Hand zu klatschen?','Wie hört es sich an, mit einer Hand zu klatschen?',36,0,1,0,0,0,NULL,0),(294,'Einsamkeit',18,'Stille','Wie hört es sich an, mit einer Hand zu klatschen?','Wie hört es sich an, mit einer Hand zu klatschen?',0,0,1,0,25,0,NULL,0);
INSERT INTO `mounts` (`mountid`, `mountname`, `mountdesc`, `mountcategory`, `mountbuff`, `mountcostgems`, `mountcostgold`, `mountactive`, `mountforestfights`, `tavern`, `newday`, `recharge`, `partrecharge`, `mine_canenter`, `mine_candie`, `mine_cansave`, `mine_tethermsg`, `mine_deathmsg`, `mine_savemsg`) VALUES (1,'Pony','Dieses gutmütige Wesen ist noch jung.','Pferde','a:5:{s:4:\"name\";s:14:\"`&Pony Attacke\";s:8:\"roundmsg\";s:25:\"Dein Pony kämpft mit dir!\";s:6:\"rounds\";s:2:\"20\";s:6:\"atkmod\";s:3:\"1.2\";s:8:\"activate\";s:7:\"offense\";}',4,0,1,1,1,'Du steckst dein(e/n) {weapon} in die Satteltasche deines Ponys und machst dich auf ins Abenteuer!','`&Remembering that is has been quite some time since you last fed your pony, you decide this is a perfect time to relax and allow it to graze the field a bit. You doze off enjoying this peaceful serenity.`0','`&You dismount in the field to allow your pony to graze for a moment even though it has recently been fully fed.  As you lean back in the grass to watch the clouds, your pony whickers softly and trots off into the underbrush.  You search for a while before returning to the fields hoping that it\'ll return.  A short time later, your pony trots back into the clearing holding its head high, looking much more energized and with a very equine grin on its face.`0',0,0,0,'','',''),(2,'Wallach','Dieses kräftige Tier ist unglaublich treu.','Pferde','a:5:{s:4:\"name\";s:16:\"`&Wallach Attack\";s:8:\"roundmsg\";s:28:\"Dein Wallach kämpft mit dir!\";s:6:\"rounds\";s:2:\"40\";s:6:\"atkmod\";s:3:\"1.2\";s:8:\"activate\";s:7:\"offense\";}',6,0,1,2,1,'Du schnallst dein {weapon} auf den Sattel deines Wallachs und machst dich auf ins Abenteuer!','`&Dir fällt ein, dass es schon einen Weile her ist, seit du deinen Wallach zuletzt gefüttert hast. Deshalb beschliesst du, daß dies der richtige Augenblick ist, ihn hier grasen zu lassen und selbst etwas auszuspannen. Du döst vor dich hin und genießt die friedliche Umgebung.`0','`&Du steigst ab und lässt deinen Wallach grasen, obwohl er erst gefüttert wurde. `0',0,0,0,'','',''),(3,'Hengst','Dieses edle Tier ist riesig und stark!','Pferde','a:5:{s:4:\"name\";s:16:\"`&Hengst Attacke\";s:8:\"roundmsg\";s:27:\"Dein Hengst kämpft mit dir!\";s:6:\"rounds\";s:2:\"60\";s:6:\"atkmod\";s:3:\"1.2\";s:8:\"activate\";s:7:\"offense\";}',10,0,1,3,1,'Du steckst dein {weapon} in die Satteltasche deines Hengst und machst dich auf ins Abenteuer.','`&Dir fällt ein, dass es schon einen Weile her ist, seit du deinen Hengst zuletzt gefüttert hast. Deshalb beschliesst du, daß dies der richtige Augenblick ist, ihn hier grasen zu lassen und selbst etwas auszuspannen. Du döst vor dich hin und genießt die friedliche Umgebung.`0','`&Du steigst ab und lässt deinen Hengst grasen, obwohl er erst gefüttert wurde.  Als du dich im Gras ausruhst, um die Wolken zu beobachten, trottet dein Hengst ins Unterholz. Du suchst ihn eine Weile, bevor du aufgibst und hoffst, dass er von alleine wiederkommt. Kurze Zeit später erscheint dein Hengst wieder auf der Lichtung, mit erhobenem Kopf und einem breiten Grinsen im Gesicht. Er sieht gut erholt aus`0',0,0,0,'','',''),(4,'Hund','Der treuste Freund den ma für Geld kofen kann','Haustiere','a:10:{s:4:\"name\";s:6:\"`&Hund\";s:8:\"roundmsg\";s:24:\"Dein Hund kämpft mit dir\";s:7:\"wearoff\";s:54:\"Dein Hund ist erschöpft und kann nicht weiter kämpfen.\";s:9:\"effectmsg\";s:20:\"Dein Hund greift an!\";s:14:\"effectnodmgmsg\";s:39:\"Dein Hund greift an, trifft aber nicht.\";s:13:\"effectfailmsg\";s:22:\"Dein Hund kratzt sich.\";s:6:\"rounds\";s:2:\"25\";s:15:\"minbadguydamage\";s:1:\"0\";s:15:\"maxbadguydamage\";s:1:\"5\";s:8:\"activate\";s:7:\"offense\";}',0,1000,1,0,0,'Dein Hund streckt sich und ist bereit für neue Abentuer.','Dein Hund konnte sich vollständig erholen.','Dein Hund hat sich beim Herumschnüffeln etwas erholt.',90,10,90,'Dein Hund holt Hilfe und versucht dir das Leben zu retten!','Leider hat die Treue zu dir deinem Hund das Leben gekostet','Dein Hund konnte dich befreien.'),(5,'Maus','Ne Maus eben... tsss','Haustiere','a:7:{s:4:\"name\";s:9:\"Mäusezahn\";s:7:\"wearoff\";s:56:\"Deine Maus verkrümelt sich irgendwo in deiner Rüstung...\";s:9:\"effectmsg\";s:31:\"Deine Maus zwickt deinen Gegner\";s:6:\"rounds\";s:2:\"10\";s:15:\"minbadguydamage\";s:1:\"1\";s:15:\"maxbadguydamage\";s:1:\"2\";s:8:\"activate\";s:15:\"offense,defense\";}',0,100,1,0,0,'Du setzt dir deine Maus auf die Schulter und ziehst los.','Deine Maus hat sich völlig erholt.','Deine MAus konnte ein bisschen regenerieren.',100,100,0,'','Deine Maus wurde nie wieder gesehen.',''),(6,'Schwarzer Drachen','Ui, ganz frisch gefangen und hochgefährlich! Nich ganz billig. Riskiere jedesmal mein Leben dafür.','Kreaturen','a:12:{s:4:\"name\";s:7:\"Drachen\";s:8:\"roundmsg\";s:23:\"Dein Drachen greift an!\";s:7:\"wearoff\";s:31:\"Dein Drachen zieht sich zurück.\";s:9:\"effectmsg\";s:50:\"Dein Drachen wirbelt deinen Gegner durch die Luft.\";s:13:\"effectfailmsg\";s:36:\"Dein Drachen verfehlt deinen Gegner.\";s:6:\"rounds\";s:3:\"250\";s:6:\"atkmod\";s:3:\"1.1\";s:6:\"defmod\";s:3:\"1.1\";s:15:\"minbadguydamage\";s:1:\"1\";s:15:\"maxbadguydamage\";s:2:\"15\";s:12:\"badguydmgmod\";s:3:\"0.9\";s:8:\"activate\";s:7:\"offense\";}',50,200,1,3,0,'Dein schwarzer Drachen weckt dich früh ... begierig auf frisches Monsterfleisch.','Dein schwarzer Drachen setzt sich auf einen großen Baum am Rande der Lichtung und steckt den Kopf zwischen die Flügel. Nach seinem Nickerchen ist er völlig erholt.','Dein schwarzer Drachen setzt sich auf einen großen Baum am Rande der Lichtung und steckt den Kopf zwischen die Flügel. Sein lautes Schnarchen verscheucht sicher alle Monster in der Gegend. Naja, wenigstens konnte ER regenerieren.',0,0,0,'Dein Drachen setzt sich auf den Mineneingang und wartet.','Dein Drachen lässt sich davon nicht beeindrucken und fliegt in die Freiheit.','Dein Drachen lässt sich davon nicht beeindrucken und fliegt in die Freiheit.'),(7,'Schachtel Flöhe','Die heb ich selbst von meinen Kreaturen gepflückt. Nervige kleene Biester.','Kreaturen','a:7:{s:4:\"name\";s:5:\"Flöhe\";s:8:\"roundmsg\";s:86:\"Deine Flöhe lenken deinen Gegner ab und senken seinen Angriffs- und Verteidigungswert.\";s:7:\"wearoff\";s:52:\"Die Flöhe fallen erschöpft in ihre Schachtel zurück.\";s:6:\"rounds\";s:2:\"25\";s:12:\"badguyatkmod\";s:3:\"0.9\";s:12:\"badguydefmod\";s:3:\"0.9\";s:8:\"activate\";s:18:\"roundstart,offense\";}',1,500,1,0,0,'Dir muss ein Floh entwischt sein. Ein Zwicken weckt dich früher als sonst.','','',100,100,0,'','',''),(8,'Einhorn','Ein Prachtexemplar! Man kann auf ihm reiten und sein Horn hat heilende Wirkung. War nicht leicht zu zähmen!','Pferde','a:7:{s:4:\"name\";s:19:\"Schutz des Einhorns\";s:7:\"wearoff\";s:41:\"Dein Einhorn zieht sich erschöpft zurück.\";s:9:\"effectmsg\";s:109:\"`#Dein Einhorn berührt dich mit seinem Horn und überträgt einen Teil der Lebenskraft deines Gegners auf dich.\";s:14:\"effectnodmgmsg\";s:21:\"Du bist völlig gesund\";s:6:\"rounds\";s:3:\"160\";s:7:\"lifetap\";s:3:\"0.9\";s:8:\"activate\";s:7:\"defense\";}',50,200,1,3,1,'Dein Einhorn piekst dich mit seinem Horn und gibt dir frische Energie für den Tag.','Dein Einhorn stellt sich in den Schatten eines Baumes und grast. Du bemerkst, wie es weisslich schimmert, während es vollständig regeneriert.','Dein Einhorn verschwindet für eine Weile im Wald und kommt gut erholt zurück.',100,0,100,'','','Dein Einhorn rettet dich!'),(9,'Phoenix','Also ich werd nicht schlau aus dem Vieh.','Kreaturen','a:12:{s:4:\"name\";s:7:\"Phoenix\";s:7:\"wearoff\";s:84:\"Dein Phoenix scheint durch irgendwas im Wald abgelenkt zu werden und flattert davon.\";s:9:\"effectmsg\";s:44:\"Dein Phoenix flattert wirr um deinen Gegner.\";s:14:\"effectnodmgmsg\";s:39:\"Dein Phoenix spielt mit einem Grashalm.\";s:13:\"effectfailmsg\";s:60:\"Nur knapp entkommt dein Phoenix einem Schlag deines Gegners.\";s:6:\"rounds\";s:2:\"45\";s:5:\"regen\";s:1:\"1\";s:11:\"minioncount\";s:1:\"1\";s:15:\"minbadguydamage\";s:1:\"1\";s:15:\"maxbadguydamage\";s:2:\"10\";s:7:\"lifetap\";s:3:\"1.1\";s:8:\"activate\";s:15:\"offense,defense\";}',25,8000,1,-1,0,'Dein Phoenix hat dich die ganze Nacht kaum Schlafen lassen. Völlig fertig hast du heute einen Waldkampf weniger.','Dein Phoenix hat sich prächtig amüsiert und regeneriert vollständig.','Dein Phoenix amüsiert amüsiert sich gut und regeneriert etwas.',0,0,0,'','','');
INSERT INTO `nastywords` (`words`) VALUES ('*.de.vu *hitler *nigger* *phuck* *shit* amcik andskota arsch* arschloch arse* asshole atouche ayir bastard bitch* boiolas bollock* buceta butt-pirate cabron cawk cazzo chraa chuj cipa clit cock* cunt* dago daygo dego dike dirsa dupa dziwka ejackulate ejaculate ekrem* ekto enculer faen fanculo fanny fatass feces felcher ficken fitta fitte flikker foreskin fuck fuk* futkretzn fuxor gook guiena helvete hoer* honkey honky hore http:* http://* http://*.*.* http://*.*.*.* huevon hui hure injun jism jizz kanker* kawk kike klootzak knulle kuksuger kurac kurwa kusi* kyrpä* leitch lesbian lesbo mamhoon masturbat* merd merde mibun monkleigh motherfucker mouliewop muie mulkku muschi nazis nepesaurio nigga* nigger nutsack orospu paska* pendejo penis perse phuck phuck picka pierdol* pillu* pimmel pimpis piss* pizda poontsee poop porn preteen preud prick pron pula pule pusse pussy puta puto qahbeh queef* queer* qweef rautenberg schaffer scheiss* scheisse scheiß* scheiße schlampe schmuck screw scrotum sharmuta sharmute shemale shipal shiz shpincter skribz skurwysyn slut smut sphencter spic spierdalaj splooge suka teets teez testicle tits titties titty twat twaty vittu votze wank* wetback* whoar whore wichser woose wop www.* www.*.* www.*.*.* yed zabourah');
INSERT INTO `riddles` (`id`, `riddle`, `answer`) VALUES (1,'Vor mir fährt die Polizei, `nHinter mir ne Kutsche. `nRechts von mir ein Flugzeug, `nLinks von mir die Eisenbahn.`nWO BIN ICH?','Karusell'),(2,'Welcher Igel,`n Eins, zwei, drei,`n Legt ein Mahagohni-Ei?','Kastanie'),(3,'Was liegt auf dem Rasen,`n und hat 44 Nasen?','Rechen'),(4,'Vorne wie ein Kamm,`n Mitten wie ein Lamm,`n Hinten wie ne Sichel,`n nun rat, mein lieber Michel.','Kamel'),(5,'Eines faulen Vaters Kind,`n und doch schneller als der Wind.','Licht'),(6,'Was ich lebend steche tot,`n dem helf ich tot aus Todesnot.','Biene'),(7,'Ri Ra Ripfel `n gelb ist der Zipfel, `n schwarz ist das Loch,`n wo man den Riraripfel drin kocht.','Erdäpfel'),(8,'Am Anfang bin ich das Gegenteil von Land,`n in der Mitte die heilige Schrift,`n danach eine Geliebte des Zeus`n und am Ende auch noch das Lied`n das den schönsten Platz für Biertrinker bezeichnet.`n Alles in allem bin ich eine sehr respektable Bildungs- und Unterhaltungseinrichtung.','Stadtbibliothek'),(9,'Mit den Augen kann man ihn sehen,`n aber nicht mit den Händen greifen.','Schatten'),(10,'Dort hängt es an der Wand,`n Das gibt mir jeden Morgen die Hand.','Handtuch'),(11,'Solange ich bei meinem Herrn bleibe,`n helfe ich ihm nichts.`n Aber sobald er mich weggibt,`n da helfe ich ihm.','Geld'),(12,'Was sieht aus wie eine Katze,`n miaut wie eine Katze,`n aber ist keine Katze?','Kater'),(13,'Ein Tal voll und ein Land voll,`n Und am End ists keine Handvoll.','Nebel'),(14,'Wer es macht, der sagt es nicht,`n Wer es nimmt, der kennt es nicht,`n Wer es kennt, der nimmt es nicht.','Falschgeld'),(15,'Er geht durch alle Gassen,`n klopft an Türen und Fenster`n und wird doch von niemand gesehen.','Wind'),(16,'Wer besiegt selbst den stärksten Mann?','Schlaf'),(17,'Es kann sprechen und auch stechen,`n ist zugleich ein Vogel und ein Gebrechen.','Star'),(18,'Was will ein jeder werden,`n was will doch keiner sein?','alt'),(19,'Verfertigt ists vor langer Zeit,`n doch mehrenteils gemacht erst heut;`n sehr schätzbar ist es seinem Herrn,`n und dennoch hütets niemand gern.','Bett'),(20,'Der es macht, der will es nicht;`n der es trägt, behält es nicht;`n der es kauft, der braucht es nicht;`n der es hat, der weiß es nicht.','Sarg'),(21,'Es ist kein Haus,`n doch baut man es,`n man ißt es nicht,`n doch kaut man es,`n wenn mans nicht kaut,`n verbrennt man es.`n Ihr kennt es; sagt:`n Wie nennt man es?','Tabak'),(22,'Immer ist es nah,`n niemals ist es da.`n Wenn Du denkst, Du seist daran,`n nimmt es andern Namen an.','morgen'),(23,'Was ist nackter als nackt,`n so nackt, daß es knackt?','Skelett'),(24,'Rat, wenn du kannst !`n Es nennen einen Wanst`n fünf Zeichen dir,`n und auch die letzten vier.','Bauch'),(25,'Ich habe Flügel, rate Kind,`n Doch flieg ich nur im Kreise,`n Und singen tu ich, wenn der Wind`n Mir vorpfeift, laut und leise;`n Was ihr den Feldern abgewinnt,`n Kau ich auf meine Weise,`n Doch - was mir durch die Kehle rinnt,`n Das mundet euch als Speise.','Windmühle'),(26,'Du brichst es,`n sobald du es nennst.','Stille'),(27,'Mein Erstes, das ist nicht die Sonne.`n Mein Zweites bringt Wahres nicht ans Licht.`n Drum geb ich oft nur trügerische Wonne`n Und stets ein ungewisses Licht.','Mondschein'),(28,'Ich helfe Kisten laden,`n doch mach ich auch Charaden.','Hebel'),(29,'Ich kenn ein warmes Haus,`n es hat drei Türen für rein und raus.`n Geht man morgens rein ins Haus,`n schauen unten Füße raus.`n Abends geht man wieder raus.`n Sag mir doch, wie heißt dies Haus?','Hose'),(30,'Ich habe nur ein Angesicht.`n Es wird erhellt von fremdem Licht.`n Erhellts mich nicht,`n das fremde Licht,`n sieht man mich nicht.','Mond'),(31,'Wenn du vorwärts mich beherrscht,`n darfst du fröhlich lachen;`n rückwärts kann dir alles sein,`n was die Gegner machen.','Lage; egal'),(32,'Bin der Nachbar von Sonne und Sterne,`n regle das Wasser und tu dies sehr gerne.`n Bist Du verliebt, denkst Du müßtest verschmachten,`n Wirst Du die ganze Nacht mich betrachten.','Mond'),(33,'Was sitzt still in einer Ecke,`n und reist doch um die ganze Welt?','Briefmarke'),(34,'Was ist fertig und wird doch täglich neu gemacht?','Bett'),(35,'Loch an Loch und hält doch!','Netz; Kette'),(36,'Es tuts der Mond, die Sonne`n das Herz, das Eis, der Teig,`n die Tür, die Naht, die Blume,`n die Saat, die Knosp am Zweig.','aufgehen'),(37,'Getrennt mir heilig -`n vereint abscheulich.','Meineid'),(38,'Alle Tage geh ich aus,`n bleibe dennoch stets zu Haus.','Schnecke'),(39,'Vier Stämperli, vier Plämperli,`n zwei Stuferli zwei Horcherli`n zwei Gugguggerli, ein Heurupferli,`n ein Grasmuffeli und ein Fliegenwädeli.','Kuh'),(40,'Ich habe keine Füße`n und geh doch auf und ab`n und beiß mich immer tiefer ein,`n bis ich mich durchgebissen hab.','Säge'),(41,'Es hat keine Flügel und fliegt doch`n es hat keinen Schnabel und beißt doch.','Wind'),(42,'Wenn man es braucht,`n wirft man es weg,`n wenn man es nicht braucht,`n holt man es wieder zurück.','Anker'),(43,'Kennst du mich`n so freut es dich;`n kennst du mich nicht`n so suche mich nur emsiglich:`n Du findest mich`n ganz sicherlich.','Lösung; Ergebnis'),(44,'Man sieht es in der Mitte der Nacht,`n man träumt nicht davon,`n dennoch sieht man es im Schlaf.`n Am Tag kommt man ganz ohne es aus.','C; c'),(45,'Nicht nur am Tag, nein, auch in finstrer Nacht,`n kann ohne Licht man meilenweit mich sehen.`n Doch wehe dem, dem ich zu nahe komm!`n Im Augenblick ist es um ihn geschehen.','Blitz'),(46,'Vorwärts Trauer über Trauer,`n rückwärts Glück, doch ohne Dauer.','Sieg; Geist'),(47,'Ich bin ein Gewinn`n bei Whist und Skat;`n und, läßt man dich drin,`n so schreist du: Verrat!','Stich'),(48,'Im Häuschen mit fünf Stübchen,`n da wohnen braune Bübchen.`n Nicht Tor noch Tür führn ein und aus ,`n wer sie besucht, der ißt das Haus.`n Wo haben die Bübchen ihre fünf Stübchen?','Apfel'),(49,'Auf was ich vorwärts ihm mein Geld gegeben,`n ward rückwärts mir der Freund, da ich es wollt erheben.','Bank; Knab'),(50,'Es bringt den Reiter um sein Roß,`nDen Edelmann um sein Schloß;`n Den Bauern um seinen Ackerpflug:`n Wer das errät, der ist wohl klug.','Würfelspiel'),(51,'Es hat zwar Flügel und kann nicht fliegen,`n hat einen Rücken und kann nicht liegen,`n es kann wohl laufen, aber nicht gehen.','Nase'),(52,'Wer es tut mit \"aus\", der will verzichten,`n tust du es mit \"ab\", verweigerst du,`n tust du es mit \"ein\", so sagst du zu.`n Wer es tut mit \"zer\", der will vernichten,`n wer es tut mit \"nach\", will sich belehren,`n wer es tut mit \"vor\", den muß man hören,`n wer es tut mit \"über\", der ist flüchtig,`n wer es tut mit \"be\", der gilt als tüchtig.','schlagen'),(53,'Die Erste ist das in trocknem Zustande,`n Was frisch als die andre wächst in dem Lande.`n Weh! wem das Ganze nur steht zu Gebot,`n Sich dran zu halten, kommt er in Not.','Strohhalm'),(54,'Rätst du mich recht,`n so hast du falsch geraten;`n und rätst du falsch,`n so hast du recht geraten.','falsch'),(55,'Die Ersten sind ein Untertan,`n Die Letzte ist ein Untertan,`n Das Ganze ist ein Untertan,`n Der von dem letzten Untertan`n Wird unter den ersten Untertan`n Ganz untertänigst getan.','Stiefelknecht'),(56,'Es ist heiliger als Gottes Sohn`n und verwerflicher als Satan selbst.`n Die Toten essen es jeden Tag,`n doch essen es die Lebenden,`n so sterben sie langsam.','Nichts'),(57,'Wenn man mich sieht, so sieht man mich nicht.`n Sieht man mich nicht, so sieht man mich.','Finsterniss; Dunkelheit'),(58,'Mein Rock ist weiß wie Schnee`n und schwarz wie Kohlen.`n Was glänzt, das muß ich mir holen.','Elster'),(59,'Sie schwitzt nicht bei den größten Hitzen,`n noch, wenn es draußen stürmt und schneit,`n dann sieht man sie zuweilen schwitzen.','Fensterscheibe; Fenster; Glasscheibe'),(60,'Vers bin ich zur Hälfte,`n zur Hälfte nur Tand,`n errätst du mein Ganzes,`n so hast Du Verstand.','Verstand'),(61,'Himmlische Tugend,`n scheußlicher Mord,`n Fehler im Kartenspiel -`n alles ein Wort.','vergeben'),(62,'Zu Köln in der Dome`n,Steht eine gelbe Blume;`n Je länger sie steht`n Je mehr sie vergeht.','Kerze'),(63,'Ich habe keinen Schneider`n und hab doch sieben Kleider.`n Wer mir sie auszieht,`n der muß weinen,`n und sollt er noch so lustig scheinen.','Zwiebel'),(64,'Die Erste zu halten ist oft schwer,`n Die andre ist Sache des Glücks gar sehr,`n Das Ganze ist nur ein schwarzer Zwerg`n Und hebt ganz leicht doch einen Berg.','Maulwurf'),(65,'Ein einziges Mal nur bedürfen wir seiner,`n doch selber entlohnt hat ihn noch keiner.','Totengräber'),(66,'Am ERSTEN ist es meist sehr kalt,`n das ZWEITE ist als Maß schon alt.`n Das GANZE ist oft eine Zier,`n doch in Gebrauch viel lieber mir.','Polster'),(67,'Er ist berühmt,`n verdient viel Geld`n - ob Mann ob Frau -`n in der ganzen Welt.','Star'),(68,'Zwei Löcher hab ich,`n zwei Finger brauch ich.`n So mach ich Langes und Großes klein`n und trenne, was nicht beisammen soll sein.','Schere'),(69,'Steh ich davor, dann bin ich drin.`n Bin ich drin dann steh ich davor.','Spiegel'),(70,'Etwas, das alles und jeden verschlingt:`n Baum, der rauscht, Vogel, der singt,`n frißt Eisen, zermalmt den härtesten Stein,`n zerbeißt jedes Schwert, zerbricht jeden Schrein,`n Schlägt Könige nieder, schleift ihren Palast,`n trägt mächtigen Fels fort als leichte Last.','Zeit'),(71,'Die Sprache kann es nicht entbehren,`n die Zeitung bringt es jeden Tag,`n der Kaufmann brauchts, will er sich nähren,`n und selten fehlt es im Vertrag.','Artikel'),(72,'Ich habe ein Loch und mach ein Loch`n und schlüpfe auch durch dieses noch.`n Kaum bin ich durch, stopf ichs im Nu`n mit meiner langen Schleppe zu.','Nadel'),(73,'Ich hab ein eigenes Schloß,`n doch ist das ziemlich klein.`n Es paßt kein Gast, kein Hausgenoß`n zugleich mit mir hinein.','Schlüssel'),(74,'Der Schrein ohne Deckel, Schlüssel, Scharnier,`n birgt einen goldenen Schatz, glaub es mir.','Ei'),(75,'Er sah ein Weib, so schön wie keines noch auf Erden,`n gleich einem Wort mit \"ö\". Sie muß die Seine werden!`n Und bald auch konnt - o Glück! - er Wort mit \"a\" sie nennen.`n Da freilich lernt er sie von andrer Seite kennen.','Göttin; Gattin'),(76,'Bei den Sängern guter Art`n rühmt man meine Milde.`n Wär\' ich in der Mitte hart,`n braus ich durchs Gefilde.','Organ; Orkan'),(77,'Der Peter ist mit lautem Knallen,`n heut auf das Rätselwort gefallen.`n Zur Mutter humpelt er mit Weinen`n die gibt das Rätselwort dem Kleinen.','Pflaster'),(78,'Ich bin die größte Straße`n zwischen Himmel und Erde.`n Kein Mensch ist hier gegangen,`n kein Wagen je gefahren.`n Und doch herrscht hier zwischen`n Erde und Himmel`n ein großes Gewimmel.','Milchstrasse; Milchstraße'),(79,'Es geht und geht schon immerfort`n und kommt doch keinen Schritt vom Ort.','Uhr'),(80,'Wer ist im Wald der kleine Mann,`n der nur auf einem Bein stehen kann?`n Hat einen großen bunten Hut,`n ist einmal giftig, einmal gut.','Pilz'),(81,'Kommt zum Flächenmaß des Helden Tugend,`n dann drückt sie! Sie ist schwere Last,`n verdüstert manches Menschen Jugend`n und ist nicht reicher Leute Gast!','Armut'),(82,'Bin ich Wasser, bin ich Luft,`n Bin ich Geist, bin ich Duft? --`n Etwas von dem allen;`n Fahr hinaus mit Gebraus,`n Und zu Saus und zu Braus`n Laß ichs auch noch knallen.','Champagner'),(83,'Hab keinen Hals,`n auch keinen Kopf`n nicht Arm, noch Bein,`n ich armer Tropf.`n Mal bin ich voll,`n mal bin ich leer.`n Doch immer wiegt`n mein Holz sehr schwer.','Fass; Faß'),(84,'Es schwebt daher ganz kugelrund,`n durchscheinend, leicht und herrlich bunt.`n Entstanden ists durch einen Hauch -`n lang lebt es nicht, bald platzt sein Bauch.','Seifenblase'),(85,'Ihr lieben Leute,`n hab sieben Häute.`n Ich schone keinen,`n bring jeden zum Weinen.','Zwiebel'),(86,'Das erste wächst an deinem Kopf,`n das zweite im Land der Zypressen.`n Das Ganze trifft dich unverhofft,`n hast du was ausgefressen.','Ohrfeige'),(87,'Was Vögel tun, das sind gewisse Tiere,`n die nicht zwei Beine haben und nicht viere.','Fliegen'),(88,'Je länger es bereits dauert,`n umso kürzer wird es.','Leben'),(89,'Das Erste gibts für jedes Ding,`n das Zweite ist ein Wortgebilde;`n wer sich nicht an das Ganze halten kann,`n wird auch Opportunist genannt.','Grundsatz'),(90,'Was ist das für ein Fuß,`n der immer zittern muß?','Hasenfuß'),(91,'Er hat einen Kamm und kämmt sich nicht,`n Er hat Sporen und ist kein Ritter,`n Er hat eine Sichel und ist kein Schnitter.','Hahn');
INSERT INTO `taunts` (`tauntid`, `taunt`, `editor`) VALUES (23,'`5\"`6Warte nur auf meine Rache, `4%W`6. Sie wird schnell über dich kommen!`5\" brüllt %w .','anpera'),(24,'`5\"`6Ich werde viel Spass mit `4%x`6 von %w`6 haben!`5\", freut sich %W.','anpera'),(25,'`5\"`6Aah, also `bdafür`b ist so ein `4%X`6 gut!`5\" ruft %W','anpera'),(26,'`5\"`6Oh mann!  Das hätte ich dir nicht zugetraut, `5%W`6,`5\" sagt %w.','Bluspring'),(27,'`5%W wurde belauscht, als er \"`4%x`6 war keine Herausforderung für mein  `4%X`6!`5\" sagte.','anpera'),(28,'`5%W: \"`6Weisst du, du solltest wirklich kein %x haben, wenn du nicht weißt, wie man sowas benutzt.`5\"','anpera'),(29,'`5\"`6`bARRRGGGGGGG`b!!`5\" schreit %w frustriert.','anpera'),(30,'`5\"`6Kann ich wirklich `bso`b schwächlich sein?`5\", heult %w.','anpera'),(31,'`5\"`6Ich bin wohl weniger stark als ich dachte...!`5\" muss sich %w eingestehen.','Bluspring'),(32,'`5\"`6Pass auf deinen Rücken auf, `4%W`6 ich erwisch dich schon noch!`5\" warnt %w.','Bluspring'),(33,'`5\"`6So fühlt es sich also an, wenn man ungespitzt in den Boden gerammt wird!`5\" resümiert %w','Bluspring'),(34,'`5\"`6Ich habe London gesehen, ich habe Frankreich gesehen, und ich habe `4%w\'s`6 Unterhose gesehen!`5\" jubelt  %W.','anpera'),(35,'`5\"`6Die Hütte des Heilers kann dir jetzt nicht mehr helfen, `4%w`6!,`5\" scherzt %W.','anpera'),(36,'`5%W grinst:  \"`6Du bist zu langsam. Du bist zu schwach.`5\"','anpera'),(37,'`5%w schlägt den Kopf gegen einen Stein...\"`6Mist, Mist, Mist!`5\"','anpera'),(38,'`5\"`6Mein Selbstvertrauen hält nicht mehr viele solche niederlagen aus!`5\" stellt  %w fest.','Bluspring'),(39,'`5\"`6Warum bin ich nicht Arzt geworden, wie mein Vater es immer wollte?`5\" überlegt %w laut.','Bluspring'),(40,'`5\"`6Vielleicht bist du `bnächstes`b Mal nicht mehr so frech!`5\" lacht %W.','Bluspring'),(41,'`5\"`6Ein Kleinkind könnte mit eine(r/m) `4%x `6besser umgehen!`5\" erklärt %W.','Bluspring'),(42,'`5\"`6Du hättest heute im Bett bleiben sollen.`5\", schlägt %W vor.','Bluspring'),(43,'`5\"`6Das hat weh getan!!`5\" bemerkt %w.','Bluspring'),(44,'`5%W raunzt: \"`6Komm wieder wenn du gelernt hast zu kämpfen!`5\"','anpera'),(45,'`5\"`6Nächstes mal iss dein Gemüse!`5\" schlägt %W vor.','anpera'),(46,'`5 \"`6Du bist entwürdigend, `4%W`6!`5\" weint %w.','Bluspring'),(47,'`5\"`4%w`6, deine Haltung ist eine Schande.`5\" stellt %W fest','Bluspring'),(48,'`5\"`6Sag mal bist du schon tot oder was?`5\" wundert sich %W.','Joe'),(49,'`5\"`6Selbst meine Oma kann mit `4%x`6 besser umgehen als du!`5\" spottet %W`5.','anpera'),(50,'`5\"`6Ich mag dieses neue `4%x`6, die einst %w`6 gehörte.`5\" erklärt %W.','MadMage'),(51,'`5\"`6Aso, `bdazu`b dient der `4%X`6 also!`5\" freut sich %W','MadMage'),(52,'`5\"`6Oh mann!  Das hätte ich dir nicht zugetraut, `5%W`6,`5\" sagt %w.','MadMage'),(53,'`5%W wurde gehört, als er \"`6%p `4%x`6 war keine Herausforderung für mein `4%X`6!`5\" sagte.','MadMage'),(54,'`5\"`6Weisst du, du solltest kein `4%x`6 haben, solange du nicht damit umgehen kannst.`5\" Schlägt %W vor.','MadMage'),(55,'`5\"`6`bARRRGGGGGGG`b!!`5\" brüllt %w frustriert hinaus.','MadMage'),(56,'`5\"`6Wie konnte ich nur so schwach sein?`5\" fragt sich %w.','MadMage'),(57,'`5\"`6Ich bin wohl weniger stark als ich dachte...!`5\" muss sich %w eingestehen.','MadMage'),(58,'`5\"`6Pass auf deinen Rücken auf, `4%W`6 ich erwisch dich schon noch!`5\" warnt %w.','MadMage'),(59,'`5\"`6So fühlt es sich also an, wenn man ungespitzt in den Boden gerammt wird!`5\" resümiert %w.','MadMage'),(60,'`5\"`6Ich sah London, Bangladesch, Ich sah `4%w\'s`6, Unterwäsch\'!`5\" enthüllt %W.','MadMage'),(61,'`5\"`6Jetzt kann dir nicht einmal der Heiler mehr helfen, `4%w`6!,`5\" meint %W.','MadMage'),(62,'`5%W lächelt.  \"`6Du bist zu langsam.  Du bist zu schwach.`5\"','MadMage'),(63,'`5%w versucht mit %p Schädel einen Stein zu zertrümmern...\"`6Dumm, dumm, dumm!`5\"  hört man %s dabei.','MadMage'),(64,'`5\"`6Mein Selbstvertrauen hält nicht mehr viele solche niederlagen aus!`5\" stellt  %w fest.','MadMage'),(65,'`5\"`6Warum bin ich nicht Arzt geworden, wie mein Vater es immer wollte?`5\" überlegt %w laut.','MadMage'),(66,'`5\"`6Vielleicht bist du `bnächstes`b Mal nicht mehr so frech!`5\" lacht %W','MadMage'),(67,'`5\"`6Ein Kleinkind könnte eine `4%x `6besser handhaben!`5\" erklärt %W.','MadMage'),(68,'`5\"`6Du hättest heute einfach nicht aufstehen sollen`5\" meint %W.','MadMage'),(69,'`5\"`6Das tat weh! Der arme %w`5\" meint ein zufälliger Beobachter .','MadMage'),(70,'`5\"`6Komm zurück wenn du kämpfen gelernt hastt.`5\" stichelt %W.','MadMage'),(71,'`5\"`6Iss nächstes Mal dein Müsli auf.`5\" schlägt %W vor.','MadMage'),(72,'`5 \"`6Entwürdigend! `4%W`6!`5\" brüllt %w.','MadMage'),(73,'`5\"`4%w`6, deine Haltung ist eine Schande.`5\" stellt %W fest. ','MadMage'),(74,'`5\"`6Weisst du, `4%w`6 musste nach all den Dingen, die `bich`b über `b%p`b Mutter verbreitet habe, schlicht und einfach ausrasten`5,\" erklärt %W.','MadMage'),(75,'`5\"`6Mein Oma kämpft besser als du, geh nach Hause und lasse dir von Mama die Hosen sauber machen.`5\" sagt %W ','MadMage'),(76,'`5\"`6Sag mal bist du schon tot oder was?`5\" wundert sich %W','MadMage'),(77,'`5\"`6Wir alle müssen sterben. `4%w`6 früher, andere später`5\" philosophiert %W','MadMage'),(78,'`5\"`6Immer diese Schmeissfliegen`5\" ärgert sich %W.','MadMage'),(79,'`5\"`6Ja wenns dir Spass macht... immer auf die kleinen Dicken...`5\" beschwert sich ein sichtlich schlecht gelaunter `4%w.','MadMage'),(80,'`5\"`6Du langweilst mich, `4%w`6. Komm wieder wenn du was kannst.`5\" meint %W abfällig.','MadMage'),(81,'`5\"`6Erwarte meine Rache, `4%W`6. Bald!`5\" erklärt %w.','MadMage');
INSERT INTO `weapons` (`weaponid`, `weaponname`, `value`, `damage`, `level`) VALUES (1,'Harke',48,1,0),(2,'Maurerkelle',225,2,0),(3,'Spaten',585,3,0),(4,'Beil',990,4,0),(5,'Gartenhacke',1575,5,0),(6,'Fackel',2250,6,0),(7,'Mistgabel',2790,7,0),(8,'Schaufel',3420,8,0),(9,'Heckenschere',4230,9,0),(10,'Axt',5040,10,0),(11,'Schnitzmesser',5850,11,0),(12,'Rostige Holzfälleraxt',6840,12,0),(13,'billige Holzfälleraxt',8010,13,0),(14,'scharfe Holzfälleraxt',9000,14,0),(15,'große Holzfälleraxt',10350,15,0),(16,'Kieselsteine',48,1,1),(17,'Steine',225,2,1),(18,'Felsen',585,3,1),(19,'Kleiner Ast',990,4,1),(20,'Großer Ast',1575,5,1),(21,'Dick gepolsterter Kampfstab',2250,6,1),(22,'Dünn gepolsterter Kampfstab',2790,7,1),(23,'Hölzerne Fassdaube',3420,8,1),(24,'Hölzernes Übungsschwert',4230,9,1),(25,'Stumpfes Bronzekurzschwert',5040,10,1),(26,'Gut verarbeitetes Bronzekurzschwert',5850,11,1),(27,'Rostiges Stahlkurzschwert',6840,12,1),(28,'Stumpfes Stahlkurzschwert',8010,13,1),(29,'Scharfes Stahlkurzschwert',9000,14,1),(30,'Stahlkurzschwert eines Knappen',10350,15,1),(31,'Stumpfes Bronzeschwert',48,1,2),(32,'Bronzeschwert',225,2,2),(33,'Gutes Bronzeschwert',585,3,2),(34,'Stumpfes Eisenschwert',990,4,2),(35,'Eisenschwert',1575,5,2),(36,'geweihtes Schwert',9000,14,2),(37,'gutes Eisenschwert',2250,6,2),(38,'Rostiges Stahlschwert',2790,7,2),(39,'stumpfes Stahlschwert',3420,8,2),(40,'gutes Stahlschwert',4230,9,2),(41,'graviertes Stahlschwert',5040,10,2),(42,'Juwelenbesetztes Stahlschwert',5850,11,2),(43,'Schwert mit goldenem Griff',6840,12,2),(44,'Schwert mit platinbesetztem Griff',8010,13,2),(45,'Schwert der Meister',10350,15,2),(46,'Stahllangschwert',48,1,3),(47,'Gehärtetes Stahllangschwert',585,3,3),(48,'Poliertes Stahllangschwert',225,2,3),(49,'Gutes Stahllangschwert',990,4,3),(50,'Perfektes Stahllangschwert',1575,5,3),(51,'Graviertes Stahllangschwert',2250,6,3),(52,'Stahllangschwert mit silbernem Griff',2790,7,3),(53,'Stahllangschwert mit goldenem Griff',3420,8,3),(54,'Stahllangschwert mit massivgoldenem Griff',4230,9,3),(55,'Stahllangschwert mit massivplatinem Griff',5040,10,3),(56,'Mondsilber Langschwert',5850,11,3),(57,'Herbstgold Langschwert',6840,12,3),(58,'Elfensilber Langschwert',8010,13,3),(59,'Verzaubertes Langschwert',9000,14,3),(60,'Wolfmaster\'s Langschwert',10350,15,3),(61,'Schlechtes Bastardschwert',48,1,4),(62,'Makelhaftes Bastardschwert',225,2,4),(63,'Bastardschwert aus Eisen',585,3,4),(64,'Bastardschwert aus Stahl',990,4,4),(65,'Gutes Bastardschwert aus Eisen',1575,5,4),(66,'Perfektes Bastardschwert aus Eisen',2250,6,4),(67,'Runenbastartschwert',2790,7,4),(68,'Bastardschwert mit Bronzeeinlage',3420,8,4),(69,'Bastardschwert mit Silbereinlage',4230,9,4),(70,'Bastardschwert mit Goldeinlage',5040,10,4),(71,'Nachtsilber Bastardschwert',5850,11,4),(72,'Morgengold Bastardschwert',6840,12,4),(73,'Elfengold Bastardschwert',8010,13,4),(74,'Geweihtes Bastardschwert',9000,14,4),(75,'Nobles Bastardschwert',10350,15,4),(76,'Makelhaftes Highlander Eisenschwert',48,1,5),(77,'Poliertes Highlander Eisenschwert',225,2,5),(78,'Rostiges Highlander Stahlschwert',585,3,5),(79,'Highlander Stahlschwert',990,4,5),(80,'Edles Highlander Stahlschwert',1575,5,5),(81,'Schottisches Breitschwert',2250,6,5),(82,'Kriegsschwert der Wikinger',2790,7,5),(83,'Barbarenschwert',3420,8,5),(84,'Schottisches Basket-Hilt Schwert',4230,9,5),(85,'Agincourt Stahlschwert',5040,10,5),(86,'Keltisches Nahkampfschwert',5850,11,5),(87,'Nordmann Schwert',6840,12,5),(88,'Schwert eines Ritters',8010,13,5),(89,'Highlanderschwert des Löwen',9000,14,5),(90,'Highlanderschwert des Drachentöters',10350,15,5),(91,'Zwei zerbrochene Kurzschwerter',48,1,6),(92,'Zwei Kurzschwerter',225,2,6),(93,'Eisenerne Krummsäbel',585,3,6),(94,'Ausbalancierte Krummsäbel',990,4,6),(95,'Angelaufene Stahlkrummsäbel',1575,5,6),(96,'Rostige Stahlkrummsäbel',2250,6,6),(97,'Stahlkrummsäbel',2790,7,6),(98,'Bronzener Stahlkrummsäbel',3420,8,6),(99,'Goldener Stahlkrummsäbel',4230,9,6),(100,'Platin Stahlkrummsäbel',5040,10,6),(101,'Diamantgehärteter Krummsäbel',5850,11,6),(102,'Perfekt verarbeiteter Krummsäbel',6840,12,6),(103,'Geweihter Krummsäbel',8010,13,6),(104,'Meisterhafter Krummsäbel',9000,14,6),(105,'Krummsäbel des Einhorns',10350,15,6),(106,'Angeschlagene eiserne Axt',48,1,7),(107,'Eisenaxt',225,2,7),(108,'Rostige Stahlaxt',585,3,7),(109,'Edele Stahlaxt',990,4,7),(110,'Holzfälleraxt',1575,5,7),(111,'Niederwertige Kampfaxt',2250,6,7),(112,'Mittelmässige Kampfaxt',2790,7,7),(113,'Hochwertige Kampfaxt',3420,8,7),(114,'Zweischneidige Axt',4230,9,7),(115,'Zweischneidige Kampfaxt',5040,10,7),(116,'Goldverzierte Kampfaxt',5850,11,7),(117,'Platinverzierte Kampfaxt',6840,12,7),(118,'Geweihte Kampfaxt',8010,13,7),(119,'Kampfaxt des Zwergenschmieds',9000,14,7),(120,'Kampfaxt eines Zwergenkriegers',10350,15,7),(121,'Zerbrochene Eisenkeule',48,1,8),(122,'Beschädigte Eisenkeule',225,2,8),(123,'Polierte Eisenkeule',585,3,8),(124,'Gut verarbeitete Eisenkeule',990,4,8),(125,'Polierte Stahlkeule',1575,5,8),(126,'Gut verarbeitete Stahlkeule',2250,6,8),(127,'Schlechte Doppelkeule',2790,7,8),(128,'Gute Doppelkeule',3420,8,8),(129,'Kampfkeule',4230,9,8),(130,'Kampfkeule des Kriegshäuptlings',5040,10,8),(131,'Morgenstern des Kriegshäuptlings',5850,11,8),(132,'Diamantener Morgenstern',6840,12,8),(133,'Morgenstern der Zwerge',8010,13,8),(134,'Morgenstern des Kriegslords',9000,14,8),(135,'Geweihter Morgenstern',10350,15,8),(136,'Stiefelmesser',48,1,9),(137,'Wurfmesser',225,2,9),(138,'Totschläger',585,3,9),(139,'Wurfstern',990,4,9),(140,'Hira-Shuriken',1575,5,9),(141,'Wurfpfeil',2250,6,9),(142,'Atlatl',2790,7,9),(143,'Qilamitautit Bolo',3420,8,9),(144,'Kriegs Quoait',4230,9,9),(145,'Cha Kran',5040,10,9),(146,'Fei Piau',5850,11,9),(147,'Jen Piau',6840,12,9),(148,'Gau dim Piau',8010,13,9),(149,'Verzauberte Wurfaxt',9000,14,9),(150,'Teksolo\'s Ninja Sterne',10350,15,9),(151,'Farmerbogen & Holzpfeile',48,1,10),(152,'Farmerbogen & Steinspitzen',225,2,10),(153,'Farmerbogen & Stahlspitzen',585,3,10),(154,'Jagdbogen & Holzpfeile',990,4,10),(155,'Jagdbogen & Steinspitzen',1575,5,10),(156,'Jagdbogen & Stahlspitzen',2250,6,10),(157,'Försterbogen & Holzpfeile',2790,7,10),(158,'Försterbogen & Steinspitzen',3420,8,10),(159,'Försterbogen & Stahlspitzen',4230,9,10),(160,'Langbogen',5040,10,10),(161,'Armbrust',5850,11,10),(162,'Elfischer Langbogen',6840,12,10),(163,'Elfischer Langbogen & Feuerpfeile',8010,13,10),(164,'Elfischer Langbogen & Zauberpfeile',9000,14,10),(165,'Langbogen des Elfenkönigs',10350,15,10),(166,'MightyE\'s Langschwert',225,2,11),(167,'MightyE\'s Kurzschwert',48,1,11),(168,'MightyE\'s Bastard Schwert',585,3,11),(169,'MightyE\'s Krummsäbel',990,4,11),(170,'MightyE\'s Kriegsaxt',1575,5,11),(171,'MightyE\'s Wurfhammer',2250,6,11),(172,'MightyE\'s Morgenstern',2790,7,11),(173,'MightyE\'s Sportbogen',3420,8,11),(174,'MightyE\'s Florett',4230,9,11),(175,'MightyE\'s Säbel',5040,10,11),(176,'MightyE\'s Lichtlanze',5850,11,11),(177,'MightyE\'s Wakizashi',6840,12,11),(178,'MightyE\'s 2-händige Kriegsaxt',8010,13,11),(179,'MightyE\'s 2-händiges Kriegsschwert',9000,14,11),(180,'MightyE\'s Claymore',10350,15,11),(181,'Zauberspruch des Feuers',48,1,12),(182,'Zauberspruch des Erdbebens',225,2,12),(183,'Zauberspruch der Flut',585,3,12),(184,'Zauberspruch der Stürme',990,4,12),(185,'Zauberspruch der Kontrolle',1575,5,12),(186,'Zauberspruch der Blitze',2250,6,12),(187,'Zauberspruch der Schwäche',2790,7,12),(188,'Zauberspruch der Angst',3420,8,12),(189,'Zauberspruch des Giftes',4230,9,12),(190,'Zauberspruch der Besessenheit',5040,10,12),(191,'Zauberspruch der Hoffnungslosigkeit',5850,11,12),(192,'Zauberspruch der Fledermausabwehr',6840,12,12),(193,'Zauberspruch der Wolfabwehr',8010,13,12),(194,'Zauberspruch der Einhornabwehr',9000,14,12),(195,'Zauberspruch der Drachenabwehr',10350,15,12),(196,'Schleuder & Holzsplitter',48,1,13),(197,'Schleuder & Kieselstein',225,2,13),(198,'Schleuder & großer Stein',585,3,13),(199,'Schleuder & Bleikugel',990,4,13),(200,'Schleuder & Stahlkugel',1575,5,13),(201,'Schleuder & Silberkugel',2250,6,13),(202,'Schleuder mit Mehrfachschuss',2790,7,13),(203,'Schleuder & Feuerkugel',3420,8,13),(204,'Schleuder & magische Kugel',4230,9,13),(205,'Silberne Schleuder der Echsen',5040,10,13),(206,'Goldene Schleuder der Echsen',5850,11,13),(207,'Schleuder & faule Eier',6840,12,13),(208,'Schleuder des Echsenbauern',8010,13,13),(209,'Schleuder des Echsenkriegers',9000,14,13),(210,'Schleuder des Echsenkönigs',10350,15,13);
