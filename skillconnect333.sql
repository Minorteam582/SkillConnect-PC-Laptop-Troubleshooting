-- SkillConnect full database (Group 43)
-- Run this whole file once in MySQL Workbench (as root) to set up everything.
CREATE DATABASE IF NOT EXISTS skillconnect;
CREATE USER IF NOT EXISTS 'skilluser'@'localhost' IDENTIFIED BY 'Skill@123';
GRANT ALL PRIVILEGES ON skillconnect.* TO 'skilluser'@'localhost';
FLUSH PRIVILEGES;
USE skillconnect;


DROP TABLE IF EXISTS solutions;
DROP TABLE IF EXISTS issues;

CREATE TABLE issues (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(100) NOT NULL,
  device VARCHAR(20) NOT NULL,
  category VARCHAR(50) NOT NULL,
  summary VARCHAR(255) NOT NULL
);

CREATE TABLE solutions (
  id INT PRIMARY KEY AUTO_INCREMENT,
  issue_id INT NOT NULL,
  step_no INT NOT NULL,
  instruction VARCHAR(500) NOT NULL,
  FOREIGN KEY (issue_id) REFERENCES issues(id)
);

INSERT INTO issues (id, title, device, category, summary) VALUES
(1,'Slow PC or Laptop','Both','Performance','System takes a long time to start, open apps or respond.'),
(2,'Laptop Overheating','Laptop','Hardware','Laptop gets very hot, or the fan runs loudly all the time.'),
(3,'No Display','Both','Display','Screen stays black although the computer is on.'),
(4,'Boot Failure (Computer Will Not Start)','Both','Startup','Computer turns on but Windows does not load.'),
(5,'Wi-Fi Not Working','Both','Network','Computer is not connecting to Wi-Fi or the internet is very slow.'),
(6,'Battery Draining Fast','Laptop','Battery','Laptop battery finishes much sooner than before.'),
(7,'Blue Screen Error','Both','System','Computer suddenly shows a blue screen and restarts.'),
(8,'Keyboard Not Working','Both','Hardware','Some or all keys do not type.'),
(9,'Laptop Not Charging','Laptop','Battery','Charger is connected but the battery percentage does not increase.'),
(10,'Loud Fan Noise','Both','Hardware','Fan makes a loud or rattling sound while the computer runs.');

INSERT INTO solutions (issue_id, step_no, instruction) VALUES
(1,1,'Restart your computer and close all unused programs.'),
(1,2,'Open Task Manager (Ctrl + Shift + Esc) and close apps using high CPU or memory.'),
(1,3,'Uninstall programs you no longer use from Settings > Apps.'),
(1,4,'Free up disk space. Keep at least 15% of your drive empty.'),
(1,5,'Run a virus scan with Windows Security, then install pending Windows updates.'),
(2,1,'Place the laptop on a hard, flat surface. Do not use it on a bed or sofa.'),
(2,2,'Close heavy programs and browser tabs you are not using.'),
(2,3,'Clean the air vents gently with a soft brush or compressed air.'),
(2,4,'Use a cooling pad if the laptop still runs hot.'),
(2,5,'If it keeps overheating, book a technician to clean the fan and replace the thermal paste.'),
(3,1,'Check that the monitor is on and the power cable is fixed properly.'),
(3,2,'Check the display cable (HDMI or VGA) at both ends. Reconnect it firmly.'),
(3,3,'Try a different cable or a different monitor if you have one.'),
(3,4,'On a laptop, hold the power button for 15 seconds, then start again.'),
(3,5,'If the fan runs but the screen stays black, book a technician to check the RAM and display.'),
(4,1,'Remove all USB drives, external disks and other devices, then restart.'),
(4,2,'Press the power button for 10 seconds to shut down fully, then start again.'),
(4,3,'If Windows shows a recovery screen, choose Startup Repair.'),
(4,4,'Try Safe Mode from the recovery options (Troubleshoot > Advanced options > Startup Settings).'),
(4,5,'If nothing works, book a technician. Do not reinstall Windows without backing up your data.'),
(5,1,'Check that Wi-Fi is turned on and Airplane mode is off.'),
(5,2,'Restart your router. Switch it off, wait 30 seconds, then switch it on.'),
(5,3,'Forget the Wi-Fi network from settings and connect again with the password.'),
(5,4,'Run the Network Troubleshooter from Settings > System > Troubleshoot.'),
(5,5,'Update the Wi-Fi driver from Device Manager. If it still fails, contact a technician.'),
(6,1,'Lower the screen brightness and turn on Battery Saver mode.'),
(6,2,'Close background apps from Task Manager.'),
(6,3,'Check Settings > System > Battery to see which apps use the most power.'),
(6,4,'Turn off Bluetooth and Wi-Fi when you do not need them.'),
(6,5,'If the battery is old, it may need replacement. Book a technician to check its health.'),
(7,1,'Note the error code shown on the blue screen, for example a stop code.'),
(7,2,'Remove any new hardware or USB device you added recently.'),
(7,3,'Update Windows and your device drivers.'),
(7,4,'Run a memory check by searching Windows Memory Diagnostic in the Start menu.'),
(7,5,'If the error repeats again and again, book a technician to check RAM and storage.'),
(8,1,'Restart the computer. Many keyboard issues are fixed by a simple restart.'),
(8,2,'For a USB keyboard, try another USB port or another keyboard.'),
(8,3,'Turn the keyboard upside down and gently tap it to remove dust or crumbs.'),
(8,4,'Open Device Manager, right-click the keyboard and choose Uninstall device, then restart.'),
(8,5,'If keys are still dead on a laptop, book a technician. The keyboard may need replacing.'),
(9,1,'Check the wall socket with another device and try a different socket.'),
(9,2,'Check the charger cable for cuts or bends, and clean the charging port gently.'),
(9,3,'Remove the charger, press the power button for 15 seconds, then plug it in again.'),
(9,4,'Make sure you use the original charger with the correct wattage.'),
(9,5,'If it still does not charge, book a technician to test the charger and the battery.'),
(10,1,'Check Task Manager for programs using high CPU, because they make the fan spin faster.'),
(10,2,'Move the computer to a place with good air flow, away from walls.'),
(10,3,'Clean dust from the vents with a soft brush or compressed air.'),
(10,4,'Shut down the computer fully before cleaning any part.'),
(10,5,'If the grinding noise continues, the fan may be damaged. Book a technician.');

-- ===== Users, technicians and bookings =====
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS technicians;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  role VARCHAR(20) NOT NULL
);

CREATE TABLE technicians (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(50) NOT NULL,
  skill VARCHAR(50) NOT NULL,
  rating DECIMAL(2,1) NOT NULL,
  experience INT NOT NULL,
  price INT NOT NULL
);

INSERT INTO technicians (id, name, city, skill, rating, experience, price) VALUES
(1,'Rahul Sharma','Bhopal','Laptop Repair',4.5,5,400),
(2,'Amit Verma','Bhopal','Desktop Repair',4.2,7,350),
(3,'Sunil Yadav','Bhopal','Screen Replacement',4.0,4,1200),
(4,'Deepak Singh','Indore','Laptop Repair',4.7,9,450),
(5,'Mohit Jain','Indore','Data Recovery',4.4,6,800),
(6,'Vikas Patel','Indore','Virus Removal',3.9,3,300),
(7,'Imran Khan','Jabalpur','Desktop Repair',4.6,10,400),
(8,'Rakesh Tiwari','Jabalpur','Screen Replacement',4.1,5,1300),
(9,'Ajay Mishra','Jabalpur','Laptop Repair',4.3,8,420),
(10,'Pankaj Rathore','Gwalior','Data Recovery',4.8,12,900);

CREATE TABLE bookings (
  id INT PRIMARY KEY AUTO_INCREMENT,
  tech_id INT NOT NULL,
  customer_email VARCHAR(100) NOT NULL,
  name VARCHAR(100) NOT NULL,
  phone VARCHAR(15) NOT NULL,
  address VARCHAR(255) NOT NULL,
  booking_date DATE NOT NULL,
  time_slot VARCHAR(30) NOT NULL,
  booking_time TIME NOT NULL,
  problem VARCHAR(500) NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'Pending',
  FOREIGN KEY (tech_id) REFERENCES technicians(id)
);
