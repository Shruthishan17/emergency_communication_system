-- MySQL Administrator dump 1.4
--
-- ------------------------------------------------------
-- Server version	5.5.25a


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;


--
-- Create schema disastermanagement
--

CREATE DATABASE IF NOT EXISTS disastermanagement;
USE disastermanagement;

--
-- Definition of table `encryptcomplaint`
--

DROP TABLE IF EXISTS `encryptcomplaint`;
CREATE TABLE `encryptcomplaint` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext,
  `email` longtext,
  `phoneno` longtext,
  `date` longtext,
  `day` longtext,
  `type` longtext,
  `noofpeople` longtext,
  `aboutdis` longtext,
  `address` longtext,
  `link` longtext,
  `time` longtext,
  `noofvict` longtext,
  `zone` longtext,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `encryptcomplaint`
--

/*!40000 ALTER TABLE `encryptcomplaint` DISABLE KEYS */;
INSERT INTO `encryptcomplaint` (`id`,`name`,`email`,`phoneno`,`date`,`day`,`type`,`noofpeople`,`aboutdis`,`address`,`link`,`time`,`noofvict`,`zone`) VALUES 
 (1,'YX/ACUpqRaLqBuxZJ1fXJvgTR/yGiQ==','+1mA3qZGZUAiDWpDd3zMglS/Fp3vrXVWsdcxTHjZXH0=','orII7M6n/agVBf7tnPF8WqAqec5A92Fbbj4=','LEEfJV+PLf2h4x2yfod4/o5VFXbW2qe6+/Y=','zzz+mcZjUSpCAqTg83vNJmmX1C4sfi4=','lMUrdwFN8AztHY9tB7cBSUISpSsYy2SdMYqhG0/9CUw=','Cf2AEHOj1oYhoOCz4wsSbODtgw==','k1BxJeUvvwCXaEF+QUlE1rzEeQ==','vmI4ZsgYgONoPJl13RLJX9PAt2xQOJotT6w=','ABhiAyVxuhYoMEPdoWZWTviDwHeFwpjrWMVG8xV86JCYjJMa3dZ0mA==','vo7bD9CtFZaq0+GwV0c14FkLNGFDJ4CfBQBVnAkI6TQBnw==','elVUk/IBG5v7oaFec6D4rE+e/PAxqF5QPUyPJ3S4sySLR1lT9ZagqkQ30EYzK3HHgbCblrA2n480+9g0wU7uaJ/tmT56uwH71O+RGdMiG58dSyxaMNdBQFad4x/q1GRIN6jN2ohrr5anAiF9ZJRT9ysE/k19TBvKGEAVq2o8+w1bFBu4eLT0AV6QCBES/SHn60IU+0yyx1nDpTCnzGVaA09b0t7ELtBF7XOHBRGhlUMQuryCPi1FiC5CvCGw0FI6aQTVcGEt++a/W+fvqPDDJ2E+DLg5NsSwwtjnDIMG7zTUqidfzEOX34w88sdYLnH4bGvedpwYO0PmZyeOciEgGd+dK6o9WQIb5FeMCP5PratumYVrJUJBzqxv3qLYuhg18CXEfjKYHibEUBaG1MDhX8YKojcoS7p0pA+Nfv52V2eimxKM6j4ksQ1xpJkyOuPvoLEyu2izyj3TgpRziKD6jX+hpmFdWz0SXcRPmfOM7DVwp//TRpdZHfrPJNnPjq5rsUGj4Z5h0cHouxnSSW2rhHjCQ1GFJWUhY/LWnTVFDUSSmEViTU9I6BQs9l4/W4xJ3L33ING1CveQQEctGbL/S/Iq1V+4fO7AG8FNb7e4Z0pu4Y08N8kp5QKLtoiO79WYv5zjhlYzH7GFAKJW2/y6VAKSzNrMcgq4Ki+6u2Cn2pykRItg+A1BRjz0eUiAwcB/n75kurG86QwgZMB22bh8E3TT5dE27CuqIw==','rWSHOL40dDBGog3kS+b2Tx+5HamJ'),
 (2,'A8wyeDGLRPaTCGMnuSI4aXLh82z4FA==','yHzKotmLNV1A3mNZzFonDvLyOfQUtmTxzE/EXYgYX4M=','I7XL76GovGmhQtyNxtfcZkc8eVs5tshzgJM=','nvV2I0mofFfjV3UFxB/d02PDdUpGaQmBBpc=','dd8fj7uBtn/N89ygPGwcQfqitG6EytLi','Q9p6igNPbB/Dq2ERa527BLchLfAp7R1c+dlvXn1Gsfs=','Vd65OxlQX/zi7PuDdppDF4j+Eg==','VCQoS4AEA9OmWRS4WZMkOX/j','VeddCBgHlwWgg3NM6fvVuWgKycSg30gUSFQ=','1TbhCh+ktUMOT1RoFkew5on6z6Mj6D4nDJIyDI9DPg==','Skivh8SII5nJixqanHSuvq4vKag2qoUYhoZTvAPoc+876h+I+dr/J7c=','RoPRouwRqJkdqLm8Vb3gRDbavh2NtKLnfzhAHUfcz7VbDQOU/WNLu0npIquL4pE=','Zl+i1Th4kLEyasOsLwMc10SNTE4x'),
 (3,'D3t9mbJ8Dti2pgR4rs4Ck9OBn7vc','rKN5eRUP5CWcj2g9s3SXOVUQaWdXjrY+k2W9FLAckCU=','vSWLWknIWf3C894dXqiw7/WBN4pMLXWOFbA=','oG+PcR9NbCMqC/mMLzjqt3TKa5c1+Wy1oa4=','Ke8MOZq7HAACnEZuAp1Bfw6lT6s33Z0v','dXRPzNGUiCGGZ9eQc7aXGq8RQNT5RpGfo7Mr4jTbFZM=','XAq75RNbwM+k8STUdJvbzf5i5A==','kR191HyAjVbMFOfEZlbHq1UZ','nAO5FPd2qTj7xZ392KGN5bZ1iMU1g+azgBo=','Yf8ImTHmKh+BAMY7oq9QUpLrfpP0CauHGTcYflREOQ==','0pClUAKlDFpjO/OgkAOGmL/2OnLx5Vx54v4vFhYliUAcvCTD4Tu87CCzwUnrSY4I0kOCJ/Y4MBhxDijbXAciziYkvz2+OKlASil7J0q3Q2KxhuWy6WqKae0DTLu4kOKf+5akuXZO1rN6MDFB','ZJthEwpitsN2SNNOfZCND2f92rLlxB+K23wDIBl1hbQgnJ3BgK4llJyFtmmyeb8=','ABcQw1rz0UtSQhxuuC3QT5LmBlv0'),
 (4,'mQHWPxeymhF6rb0VpTgjX6JbGm5f','XaBnPN2NJuK8JTKJ/jZOCjPHV+lMAGvsNKjBodSDIg==','dQSda8u0ZxJqPfDwf/qIxrJ9GWKCYhrn7oI=','0svQ8B4Cl/Bzy82WRywbdVFJIzRaYvPOpF8=','pVuKCV8gXAOeyyOIxIhomjK/F3f9mP8V','SL8AstaLV1sJa9SfcrYJ6GqZV2OeAWICsqcomD6giMM=','6m8lQo9B++kxSECDDHNU0GiCOg==','HZWW3zhP9cLHb7BMXYjV4yicvg==','lIvNCQ1X7XmzyibInhZuor3HxvKYk52n','T/8hfI/984ZiIx8v68C7DLtEIK+jRoVwPSsvBsuqCeZSWEliumY1K37KoLZmLNXEzWuFrCZidFs4nFZuvXye0uXRXAvK/875PXkJ','2oMxohg3+1zz6LkM2/uSAoAUVhwUUjLzxEbUbZCX','KRavTYtxOJKf2eBZNquMeB3adlKHAT4lDS4taYP7nOrymmcRSz5oQq6Wp3zunko=','KSkRyovyhKfo1c524/J2MfBiFwZs'),
 (5,'/Ikse4zH/J4/8kpS3/EQcgRpJX5F','c6HqdOEPQMJkpqgviCukS9770kKHcyzWPo254GhkyA==','WEqFgKt4KLi8K9aSvBp05PPIAlna1VKWVNE=','e4jO6e+xpas0UljMir7dyXHDDV1gBJkX8NA=','7Ib//IPM2u2V34yOuC7Em28T/qtErdAt','T+8ZyhaFyNiYpQvynsBwWHHX7F4LhY3p2UshHq9WCRk=','1syYkKToiBd0nkl0NEHOZGgYLA==','mJpF/EfalsKsTxPSmwH6/gQrwA==','Z17Ka8PEi3T/YV50uVHLTzuHAIj6ydjP','SRxmuKzSXyASIadzcaY2eGoxxXksFJ2YeMJmXdFcIpmLiAiXsUJMvl/osy3NvXEnE7RFS3wXiHGmslvzW3rTY1Qmh4CbTJj10wDM','pLVTc3OGlXzr+jfFDFo+XRPpjp7D5+AXMOL9KrZ3','4ANPpSafYna9XM66Spk8ucXYIFyMaEU7iFWLO1EqTRuwTctHT6xiYZltagVwjjw=','rH14p8MCUH9IDv0nL8C83KA7DO9T'),
 (6,'Af/pjUujTCZFJXGzV4GbxYJB3MZ37qc=','03g4NDvO5fgMr+Rge2o9e11DhcfiEo9CKw0EZbKibcDb','we9IXxk/sTHjppwEgLBTur3ta6MEmyVYe8U=','DLmb68gQ1/Tzf2+g9SaEg09VjaoB5nMKwRo=','CsVqTKzpyKGlSb3dFn4J5vPpNksCBXqv','5wmMMIvtl7zXoM0EUR/zujyoIft+fYqdRUej3NkecX0=','pUz0RdDN0tPerXSNByVM6YJkNtQ=','WwBg5ZJTL7os0WqeO5RkrqFm','cAiu2iaHNoeCeNTV+aN3TVWUtkpiEVoW','DngJh35mWrxsDr7zktC6evDq6EZ2cxCIvq9z4TwYa61CM0qLToOMHfi9sRNtThQ/UwTsxrRFHfv2','+W86ZKD5eVbgPxBZBu6Jcch26NDyyxLwZ+praO1dgHcqkw==','BH2qBfiBB4WgE7TeH3mr45CI82vKSO97/LvezFnU8JqEvj3BOolN6nZtG/BtWoI=','w6XX9L8uIpuvWAE3Ix3bOyjQLa6Z'),
 (7,'QcttLreemyaBAcTbr6iiTfiN59ZplHk=','gZDqT6IKiRV2XTzdySNytZ4eH/5qkA5k7qZpvhMZWcux','xEagrXKwzeOnl3uYr3n4wZ3rFhuE8QOxWlQ=','Fl5/kvnyY0w/KJTPrilavjFRlO/u8AxLmx8=','iL99eL6BPp0egT+V+nVJ+KmUyhJcKJUy','8eNtxuID39fJjT/uYxNJEzY+2k34wyesU58Lmtvfgwyw','pqzFyy8gKtUL66H/fkDJxTZGjQ==','uTWsEPVnpeeONUv1GukLLYGT','ALXLyxo+bTiUu/udDwgbEByqQWxOJ0G+','xYsje1z8xzJ624Kz8sdguYuhMS66Jbg=','7m8IvphVdSKDSAZV+7Bxk4cCEaXOM4KJ4cx1c+pEDVryJieT+JG56EA=','xMIAjZCDzsDXLAGg58Xt6dXJGc0F/Am52EYi1nNbMi/iQICLoYH6yJya0d6P2O1sE/uLIhoQq8pRYdeTBld6HlOQU0D9+H5+5gRtssoAMU3+OzDZ8NNqOJ2it2s9H1m0fSU5CMG00qpKUFNQ2px/ELkV0XG0joRSaRRsBFKe96gbYXNJYIlwZ9IlZGB/ftYJ4uuv8ue+kbSHdaYyYusMkQvGcXOuGQNt08i1zxtsphNz+IwFTIRtLumjZzVfFwUpSgAm0AdFunPbpDWiRRJ7uZqi0bLfI1n16yP26/f7GzezqLJqLJK3AtP7Bfx5Y0MHSsW6zXX2VIO3iNMBvw==','Ya3BkPNSBH84y6kWzvk7GdiPFbHb'),
 (8,'CbThw2ie/I08wLpDp5ZCkjdq','YjSrBxT7gO4nbYsTXbM0wDOJD/080J3FwEI2IA==','6RKL3QJV1zoSQ4oC6TWv+6Qe5fJaBfzSgBw=','vUPOOAhnEpoRPlgvsOpm70Nb4sgYZn8h/sE=','PDR/ka2qzmkEBzdvMYrLfqVQgW2VUCMY','KZUx57s0lC/6lwM5ewwaqsx54Da1YS6v4GMFw8EQ4mE=','G4cIopG5ZBOGhtjKE+CqoeJiPQ==','fZB0PfbjVVB4eIO8IBtSqdCs','KJbyN2/RHe7VUvFHJxqZYe/O7Za3FOIXcNo=','sPzuTm0jzvZ9kxfDGPvvlddxMMB4uQM=','IIdKKgWjuLcQ98jabq5tETSMIw7cycnjdQ==','Z749D6OMvxDaWlDJljcaSc44PXs/5rYK7mYGf6GWozyg+M1NZsYVYFKMuJr5944=','4KtnK+BhydFrDuOv7dj+W6YxC/ef'),
 (9,'+bFuuhFk4qY9gNtgy2IiH+hYQ865kg==','mizUxu+biJUA/6rVD7SC1QUQhJomtsKzI2CCs8bKwGs=','ws/2JEMP0vkq2YY80DZbyePgP0eZFAvUp0I=','LmwwIpOH9KBQRsYShiLt/PxKJq23o0x3nUw=','YNzV9+AI9IJoj+sym0JnW8NiWvFxGw==','YoXikyf+nO4qF4Us2ndNU5dhSQGY6leq2x36ZUHXjT0=','Y6fkqbiLnfZRgWcFyKvES39UrA==','8KtfF1jWFqSjRiwAIsTC/bwt','ogHxgiNA0iNn3z4HOLShjyNUSFgyYAp8+tM=','jkO8eKSpvRTxiTc2qctyW6r4hWEfXg==','v1ZMGnZ5O86EmEEfonSSnya/PvizSezk','LhHcW7EUKtktiWR8zVXIWHfY9DSTqV4pbMJVKIx6XC57nsO6gb7bZ3SusTU53gM=','FoNALr+mifyEEHsLuuaeAwQQwOmg');
/*!40000 ALTER TABLE `encryptcomplaint` ENABLE KEYS */;


--
-- Definition of table `medicalreg`
--

DROP TABLE IF EXISTS `medicalreg`;
CREATE TABLE `medicalreg` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `medicalid` varchar(45) DEFAULT NULL,
  `location` varchar(45) DEFAULT NULL,
  `seats` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `status1` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `medicalreg`
--

/*!40000 ALTER TABLE `medicalreg` DISABLE KEYS */;
INSERT INTO `medicalreg` (`id`,`medicalid`,`location`,`seats`,`password`,`status`,`status1`) VALUES 
 (5,'M82652','Saidapet','120','111','Approved',' '),
 (6,'M76372','Ayanavaram','121','11','Approved',' ');
/*!40000 ALTER TABLE `medicalreg` ENABLE KEYS */;


--
-- Definition of table `publiccomplaint`
--

DROP TABLE IF EXISTS `publiccomplaint`;
CREATE TABLE `publiccomplaint` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phoneno` varchar(45) DEFAULT NULL,
  `date` varchar(45) DEFAULT NULL,
  `day` varchar(45) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `noofpeople` varchar(45) DEFAULT NULL,
  `aboutdis` longtext,
  `address` longtext,
  `link` longtext,
  `time` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `noofvict` varchar(45) DEFAULT NULL,
  `zone` varchar(45) DEFAULT NULL,
  `latitude` longtext,
  `longitude` longtext,
  `Encrypt` longtext,
  `Decrypt` longtext,
  `Block 1` longtext,
  `Block 2` longtext,
  `medstatus` varchar(45) DEFAULT NULL,
  `shelterstatus` varchar(45) DEFAULT NULL,
  `aadharno` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `publiccomplaint`
--

/*!40000 ALTER TABLE `publiccomplaint` DISABLE KEYS */;
INSERT INTO `publiccomplaint` (`id`,`name`,`email`,`phoneno`,`date`,`day`,`type`,`noofpeople`,`aboutdis`,`address`,`link`,`time`,`status`,`noofvict`,`zone`,`latitude`,`longitude`,`Encrypt`,`Decrypt`,`Block 1`,`Block 2`,`medstatus`,`shelterstatus`,`aadharno`) VALUES 
 (18,'spiro','sanjay@gmail.com','0733872323','2025-09-11','THURSDAY','Natural Disaster','120','thjis is unique','3rd Floor, Upstairs Hotel Murugan Idly, 78, N Usman Rd, T. Nagar, Chennai, Tamil Nadu 600017','https://www.google.com/maps?q=,','13:38','Forward','32','Ayanavaram','13.061325','80.212787','4058a099333cd8a9550f515cbbfdab3d9c602396d3eea1f0158b8272a0bb7cf8','cf978f4e04801cd300c88ea4142684f43dd80a0400f4e8f474b35bce9d0b5026','acd64d06251e9709b0755a4cab170c105803eba85b40116c1d8f62fb0b54a670','8bc578f592218a26679f06856016b0319d99d072d5d651182edf11fd0ddf571e','Approved','Support',NULL),
 (20,'ajith','ajith@gmail.com','7708930457','2025-09-11','THURSDAY','Natural Disaster','789','this disaster is relate into t.nagar locaiton near saidapet','t.nagar ran st','https://www.google.com/maps?q=,','19:15','Forward','120','Ayanavaram','13.061325','80.212787','41c0878ab5b41ea672d4949c824ae29ee635ad0f343a36ecb5dcac242a0a7961','7ee8f29fd4809a4cbddb66c1d254a67a1fd4a592bedc40ee708124da294cafa3','50cd7164868e8b2b36119c7bbf30a22948b425f44431f03687adbf582a58c323','5e06384eece06eefd720e9c7dd6bbe58258f2e59159f12abfe000d6fd439547c','Support',NULL,NULL),
 (21,'thanush','thanush@gmail.com','1234567890','2025-09-11','THURSDAY','Natural Disaster','8945','this is from saidapet locaiton main area ','saidapet vgp salai','https://www.google.com/maps?q=,','19:10','Forward','22','Saidapet','13.046091','80.220977','175f3a53c8d25b4d20610c904d81d2c803346c7bad92d91acee611575a358f2e','35f8959f949da5e72f2751197168f5f015c975a7065901bb95db394b56dba193','503e84d2387fdf9483d07b65c3c56568252b44c82a5c72bb4f5bd1d4428a4d52','2483e55b55d3cd004f733ed728a0bcee655553a841d387904e0624b801b88f4a',NULL,'Approved',NULL),
 (22,'kishore','kishore@gmail.com','7964654657','2025-09-11','THURSDAY','Man-Made Disaster','987','gsdgsdg','4/46, Lajapathirai street','https://www.google.com/maps/place/Avadi,+Tamil+Nadu/@13.114213,80.0475857,13z/data=!3m1!4b1!4m6!3m5!1s0x3a5289d19bef6d25:0xe575e8ba16808e64!8m2!3d13.1067448!4d80.0969511!16zL20vMDU3MGRj?entry=ttu&g_ep=EgoyMDI1MDkwOS4wIKXMDSoASAFQAw%3D%3D','18:42','Complaint','48','Nandanam','13.114213','80.0475857','3e62945101ac173366806e61316ce1e928ad5a540c862655c921c002ec1e4424','b9d72dac92a62493d43077368848c06cc38437c5ba90aafa64abaf61c67dd965','7d6b46d983aaefef8c05e4f0c16268603638e100efc0c193b520dacb7960af2c','f6cdf4d16047ef0b5435c2920f95695da480cf7965b70288ec7bfc29f9e0c566',NULL,NULL,NULL),
 (23,'vj','vj@gmail.com','9878548795','2025-09-11','THURSDAY','Natural Disaster','789','sdfgsfs','sdfsdfsdf','https://www.google.com/maps?q=,','18:47','Forward','45','Anna Nagar','13.061325','80.212787','912df9adbf98bbb97bbcbf91f2a8442a8f45f8a56f3dfe9174f47aba0d48830f','b11dfce4ddb1e6af1ee56d2c2d98673a471a38c2ef0015f3f17b441d984d8df7','91fa2c010d38598c1466fe091231c79ea5b77be59b6818e64d65d44c95a03745','40d0a12303d867dcca5f2da6769b912bf29b1362aaf96552edc40e03f5209773',NULL,NULL,NULL),
 (24,'vikram','vikram@gmail.com','7708930457','2025-09-12','FRIDAY','Natural Disaster','121','gfdsfg','sdfgsdfg','https://www.google.com/maps?q=,','18:01','Complaint','11','Tondiarpet','13.080986','80.206234','88961db66ab13989af1189fcbe7728ea4af031ec685388daa13f3ccd1963e7fe','06287b767883ba83a8efe1ae86f9a675cd723c59aa705655ba9b31c68c2534cb','2a6c52c23152cd04241b2cdb4a406448959dc2cd3f7fc2dbae8169dfbac74484','4c9d9c8093f49e96818dfb6cc37c8d4cfa70e05ff2b058de3ff1049b3486ab1a','','','879798465465');
/*!40000 ALTER TABLE `publiccomplaint` ENABLE KEYS */;


--
-- Definition of table `selterreg`
--

DROP TABLE IF EXISTS `selterreg`;
CREATE TABLE `selterreg` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `shelterid` varchar(45) DEFAULT NULL,
  `location` varchar(45) DEFAULT NULL,
  `seats` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `status1` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `selterreg`
--

/*!40000 ALTER TABLE `selterreg` DISABLE KEYS */;
INSERT INTO `selterreg` (`id`,`shelterid`,`location`,`seats`,`password`,`status`,`status1`) VALUES 
 (12,'S31112','Ayanavaram','500','112','Approved',' '),
 (13,'S90496','Saidapet','121','11','Approved',' ');
/*!40000 ALTER TABLE `selterreg` ENABLE KEYS */;


--
-- Definition of table `voluntreg`
--

DROP TABLE IF EXISTS `voluntreg`;
CREATE TABLE `voluntreg` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `vname` varchar(45) DEFAULT NULL,
  `vemail` varchar(45) DEFAULT NULL,
  `number` varchar(45) DEFAULT NULL,
  `vdob` varchar(45) DEFAULT NULL,
  `vday` longtext,
  `vskills` varchar(45) DEFAULT NULL,
  `vdoa` varchar(45) DEFAULT NULL,
  `voccupation` varchar(45) DEFAULT NULL,
  `vaddress` longtext,
  `pass` varchar(45) DEFAULT NULL,
  `cpass` varchar(45) DEFAULT NULL,
  `image` longtext,
  `status` varchar(45) DEFAULT NULL,
  `status1` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `voluntreg`
--

/*!40000 ALTER TABLE `voluntreg` DISABLE KEYS */;
INSERT INTO `voluntreg` (`id`,`vname`,`vemail`,`number`,`vdob`,`vday`,`vskills`,`vdoa`,`voccupation`,`vaddress`,`pass`,`cpass`,`image`,`status`,`status1`) VALUES 
 (14,'sanjay','sanjay@gmail.com','1234567890','2025-09-06','Tuesday','Search_and_Rescue','2025-09-07','developer','chennai tnagar','11','11','Screenshot 2025-03-21 201527.png','Approved',' '),
 (15,'ajithkumar','ajith@gmail.com','9940322525','2025-09-08','Sunday','first_aid','2025-09-08','software engineer','chennai ayanavaram','11','11','human.jpg','Approved',' ');
/*!40000 ALTER TABLE `voluntreg` ENABLE KEYS */;




/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
