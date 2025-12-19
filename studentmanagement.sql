-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 18, 2025 at 03:49 PM
-- Server version: 10.1.38-MariaDB
-- PHP Version: 7.3.2

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `studentmanagement`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `aid` int(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`aid`, `email`, `password`) VALUES
(1, 'admin1@gmail.com', 'admin1'),
(2, 'admin2@gmail.com', 'admin2');

-- --------------------------------------------------------

--
-- Table structure for table `class`
--

CREATE TABLE `class` (
  `id` int(20) NOT NULL,
  `sid` int(20) NOT NULL,
  `tid` int(30) NOT NULL,
  `cid` int(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `course`
--

CREATE TABLE `course` (
  `cid` int(20) NOT NULL,
  `cname` varchar(20) NOT NULL,
  `teacher` varchar(30) NOT NULL,
  `cost` int(15) NOT NULL,
  `duration` int(11) NOT NULL,
  `startDate` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `course`
--

INSERT INTO `course` (`cid`, `cname`, `teacher`, `cost`, `duration`, `startDate`) VALUES
(1, 'JavaEE', 'Daw Kyu Kyu Thi', 250000, 12, '2.8.2025'),
(2, 'JavaSE', 'U Win Hla', 200000, 9, '12.6.2025'),
(3, 'JavaEE', 'Daw Mya Mya Yin', 350000, 10, '1.11.2025');

-- --------------------------------------------------------

--
-- Table structure for table `report`
--

CREATE TABLE `report` (
  `rid` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `message` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `report`
--

INSERT INTO `report` (`rid`, `name`, `email`, `message`) VALUES
(1, 'Grace', 'nan2@gmail.com', 'nice');

-- --------------------------------------------------------

--
-- Table structure for table `student`
--

CREATE TABLE `student` (
  `sid` int(20) NOT NULL,
  `sname` varchar(30) NOT NULL,
  `email` varchar(30) NOT NULL,
  `course` varchar(20) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(30) NOT NULL,
  `pw` varchar(20) NOT NULL,
  `cpw` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student`
--

INSERT INTO `student` (`sid`, `sname`, `email`, `course`, `phone`, `address`, `pw`, `cpw`) VALUES
(1, 'Thu Thu', 'th23@gmail.com', 'JavaSE', '09985654789', 'yangon', '@22458/', '@22458/'),
(2, 'Nandar', 'nan2@gmail.com', 'JavaEE', '09897548214', 'Bago, Bago Region', '1/59*55', '1/59*55'),
(3, 'Zon Pwint', 'zonpwint34@gmail.com', 'JavaSE', '09267785336', 'Mandalay', '15186$', '15186$'),
(6, 'Wai Mar', 'mar45@gmail.com', 'JavaSE', '09453098214', 'Shwetaung', '*/8595@', '*/8595@'),
(7, 'Kyi Phyu Shin', 'kpst56@gmail.com', 'JavaSE', '09986120564', 'Paungde', 'oo*350$', 'oo*350$'),
(9, 'Aye Marlar', 'aye54@gmail.com', 'JavaSE', '09974320981', 'Pyin Oo Lwin', '$dgs2!', '$dgs2!'),
(10, 'Su Myat Yee', 'su98@gmail.com', 'JavaSE', '09452337803', 'Yangon', 'ZA@!21', 'ZA@!21'),
(11, 'Myint Myat', 'myint67@gmail.com', 'JavaSE', '09984500053', 'Yangon', '/*AE@dg1', '/*AE@dg1'),
(12, 'May May', 'may@gmail.com', 'JavaSE', '09423670987', 'Mandalay', '98#ww@5', '98#ww@5'),
(15, 'Moe Wai', 'moewai8@gmail.com', 'JavaSE', '09453098268', 'Pyay', '23#&32ed', '23#&32ed'),
(16, 'Everest Moe', 'everest2@gmail.com', 'JavaEE', '09984500098', 'Min Hla', '67#67p', '67#67p'),
(17, 'Ei Myat Phyu Sin', 'eimyat60@gmail.com', 'JavaEE', '09452876667', 'Paungde', 'er!2#88*', 'er!2#88*'),
(18, 'Moe Htet Arkar', 'arkar33@gmail.com', 'JavaSE', '09985654776', 'Yangon', 'ert&*33#', 'ert&*33#'),
(19, 'Saw Htoo Myat', 'sawhtoomyat2002@gmail.com', 'JavaEE', '09452337806', 'Yangon', 'zpp002', 'zpp002'),
(21, 'Aung Oo Pyae', 'aungop5@gamil.com', 'JavaSE', '09452876125', 'Pyay', '44444$', '44444$'),
(22, 'Myat Min Oo', 'myat90@gmail.com', 'JavaEE', '09984500054', 'Magway', '@@@@@@', '@@@@@@'),
(23, 'Khin Khin Cho', 'kkc67@gmial.com', 'JavaEE', '094528761111', 'Letpadan', '111111', '111111'),
(24, 'Zin Pwint Phyu', 'zin56@gmail.com', 'JavaEE', '09445753200', 'Pyin Oo Lwin', '454545', '454545'),
(25, 'Than Thar Nyi', 'thantharnyi9@gmail.com', 'JavaEE', '09453098254', 'Mandalay', '676767', '676767'),
(26, 'Nu Nu Win', 'nunu569@gmail.com', 'JavaEE', '09445753293', 'Yangon', '232323', '232323'),
(27, 'Naing Naing Maw', 'naingnmaw3@gmail.com', 'JavaSE', '09453098254', 'Shwetaung', '00000@', '00000@'),
(28, 'Moe Pyae', 'moepyae@gmail.com', 'JavaSE', '09267785323', 'Yangon', '333330', '333330'),
(29, 'Sophia', 'sophia45@gmail.com', 'JavaSE', '09452337800', 'Ayeyarwaddy', '********', '********'),
(30, 'Yoon Di Zin', 'yoon9@gmail.com', 'JavaSE', '09985654745', 'Pathein', '11111!', '11111!'),
(31, 'Thet Htar Naing', 'thethtar53@gmail.com', 'JavaEE', '09453098210', 'Myitkyina', '989898', '989898'),
(32, 'Z Rea Khaung', 'areak90@gmail.com', 'JavaEE', '09445753243', 'Myitkyina', '868686', '868686'),
(33, 'Sai Pyae Phyoe', 'saipyaephyo2002@gmail.com', 'JavaSE', '09250817012', 'Taunggyi', '232323', '232323'),
(34, 'Kaung Sett Hein', 'kaungset98@gmail.com', 'JavaEE', '09267785302', 'Yangon', '432155', '432155'),
(35, 'May Thinzar Lin', 'may30@gmail.com', 'JavaEE', '09452337841', 'Yangon', '011111', '011111'),
(36, 'Thinzar Htet Wai', 'thinzar06@gmail.com', 'JavaSE', '09267785303', 'Yangon', '666667', '666667'),
(37, 'May Kha', 'maykha8@gmail.com', 'JavaEE', '09452876116', 'Paungde', '777777', '777777'),
(38, 'Phyu Phyu Thin', 'phyuthin78@gmail.com', 'JavaSE', '09986120569', 'Paungde', '525252', '525252'),
(39, 'Hein Htet Aung', 'heinhtet56@gmail.com', 'JavaEE', '09985654741', 'Paungde', '567432', '567432'),
(40, 'Wai ZinOo', 'waizin7@gmail.com', 'JavaSE', '09985654734', 'Pyay', '000001', '000001'),
(41, 'Twe Tar Yan', 'twetar6@gmail.com', 'JavaEE', '09452337819', 'Pyay', '888882', '888882'),
(42, 'Shin Thant May', 'shinthant09@gmail.com', 'JavaSE', '09445753240', 'Paungde', '55555%', '55555%'),
(43, 'Poe Ei Phyu', 'poeei4@gmail.com', 'JavaEE', '09250817004', 'Paungde', '262626', '262626'),
(45, 'Ei Mon', 'eimon2000@gmail.com', 'JavaSE', '09452876184', 'Letpadan', '676763', '676763'),
(46, 'Khun La Yaung', 'khunla2007@gmail.com', 'JavaEE', '09267785328', 'Yangon', '200789', '200789'),
(47, 'Eaint Chue Thaw', 'eant2008@gmail.com', 'JavaEE', '09452876987', 'Yangon', '666660', '666660'),
(48, 'Shin Thant Min Thwin', 'shin99@gmail.com', 'JavaSE', '09267785776', 'Pyin Oo Lwin', '555558', '55558'),
(49, 'Kaung Set Lin', 'kgs6@gmail.com', 'JavaEE', '09453098232', 'Magway', '111112', '111112'),
(50, 'Theint Theint Thu', 'theint23@gmail.com', 'JavaSE', '09453095678', 'Yadanar  Road,Pyay', 'AS@345', 'AS@345'),
(51, 'May Thu', 'nae9@gmail.com', 'JavaEE', '099548656789', 'Pyay', 'po8&df', 'po8&df'),
(52, 'May Thu', 'nae9@gmail.com', 'JavaEE', '099548656789', 'Pyay', 'po8&df', 'po8&df');

-- --------------------------------------------------------

--
-- Table structure for table `teacher`
--

CREATE TABLE `teacher` (
  `tid` int(20) NOT NULL,
  `tname` varchar(20) NOT NULL,
  `email` varchar(30) NOT NULL,
  `specialize` varchar(20) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(30) NOT NULL,
  `salary` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `teacher`
--

INSERT INTO `teacher` (`tid`, `tname`, `email`, `specialize`, `phone`, `address`, `salary`) VALUES
(1, 'Daw Kyu Kyu Thi', 'kthi34@gmail.com', 'JavaEE', '09897548897', 'Pyay, Bago Region', '500000'),
(2, 'U Win Hla', 'hla45@gmail.com', 'JavaSE', '09254548212', 'Pyay, Bago Region', '450000'),
(3, 'Daw Mya Mya Yin', 'myin42@gmail.com', 'JavaSE', '09985654542', 'SanNanOo Road,Pyay', '700000'),
(4, 'U Kyi Naing', 'nkyi78@gmail.com', 'JavaEE', '09912476128', 'Yadanar  Road,Pyay', '650000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`aid`);

--
-- Indexes for table `class`
--
ALTER TABLE `class`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `course`
--
ALTER TABLE `course`
  ADD PRIMARY KEY (`cid`);

--
-- Indexes for table `report`
--
ALTER TABLE `report`
  ADD PRIMARY KEY (`rid`);

--
-- Indexes for table `student`
--
ALTER TABLE `student`
  ADD PRIMARY KEY (`sid`);

--
-- Indexes for table `teacher`
--
ALTER TABLE `teacher`
  ADD PRIMARY KEY (`tid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `aid` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `class`
--
ALTER TABLE `class`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course`
--
ALTER TABLE `course`
  MODIFY `cid` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `report`
--
ALTER TABLE `report`
  MODIFY `rid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `student`
--
ALTER TABLE `student`
  MODIFY `sid` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `teacher`
--
ALTER TABLE `teacher`
  MODIFY `tid` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
