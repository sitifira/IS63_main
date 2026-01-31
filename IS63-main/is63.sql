-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 31, 2026 at 03:17 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `is63`
--

-- --------------------------------------------------------

--
-- Table structure for table `biodata`
--

CREATE TABLE `biodata` (
  `id` int(10) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `nisn` varchar(20) NOT NULL,
  `tp_lahir` varchar(100) NOT NULL,
  `tg_lahir` date NOT NULL,
  `alamat` varchar(200) NOT NULL,
  `email` varchar(100) NOT NULL,
  `jk` enum('laki-laki','perempuan','','') NOT NULL,
  `id_jur` int(50) NOT NULL,
  `foto` varchar(250) NOT NULL DEFAULT 'default.jpg'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `biodata`
--

INSERT INTO `biodata` (`id`, `nama`, `nisn`, `tp_lahir`, `tg_lahir`, `alamat`, `email`, `jk`, `id_jur`, `foto`) VALUES
(16, 'ohiyfthg', '0001', 'bandung', '2026-01-15', 'suka_damai', 'admin@gmail.com', 'perempuan', 0, '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(19, 'sinta ratna sari', '0011', 'jokja', '2026-01-01', 'suka_damai_makmur', 'firafira565656@gmail.com', 'laki-laki', 0, '_.jpeg'),
(20, 'sinta ratna sari', '0011', 'jokja', '2026-01-01', 'suka_damai_makmur', 'firafira565656@gmail.com', '', 0, '5c6f02e97e660b94e9020b4660d9e958.jpg'),
(21, 'sausan annisa', '0099', 'jokja', '2026-01-01', 'suka_damai_makmur', 'firafira565656@gmail.com', 'perempuan', 0, '5c6f02e97e660b94e9020b4660d9e958.jpg'),
(22, 'satria', '0014', 'jokjakarta', '2026-01-22', 'suka_damai_makmur', 'firafira565656@gmail.com', '', 0, '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(23, 'sinta ratna sari', '0011', 'jokja', '0000-00-00', 'suka_damai_makmur', 'firafira565656@gmail.com', '', 0, '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(24, 'sinta ratna sari', '0011', 'jokja', '2026-01-01', 'suka_damai_makmur', 'firafira565656@gmail.com', '', 0, '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(25, 'sinta ratna sari', '0011', 'jokja', '2026-01-01', 'suka_damai_makmur', 'firafira565656@gmail.com', '', 1, '981dfa70e0137da08633b1c0f7e10e37.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id` int(11) NOT NULL,
  `nidn` varchar(100) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `rumpun` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_hp` varchar(100) NOT NULL,
  `foto` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `dosen`
--

INSERT INTO `dosen` (`id`, `nidn`, `nama`, `rumpun`, `email`, `no_hp`, `foto`) VALUES
(1, '0011', 'sinta ratnasari', 'bisnis', 'fira76493@gmail.com', '098763234', '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(3, '0011', 'sinta ratnasari santi', '', 'fira76493@gmail.com', '098763234567', '342431575c583c1766fee261db5a6fc5.jpg'),
(4, '0011', 'sinta ratnasari santi', 'IPS', 'fira76493@gmail.com', '098763234567', '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(5, '0011', 'sinta ratnasari santi sutia', 'IPS', 'fira76493@gmail.com', '098763234567', '981dfa70e0137da08633b1c0f7e10e37.jpg'),
(6, '0011', 'sinta ratnasari santia', 'Akuntansi', 'fira76493@gmail.com', '098763234567', '981dfa70e0137da08633b1c0f7e10e37.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `gelombang`
--

CREATE TABLE `gelombang` (
  `id` int(11) NOT NULL,
  `nm_gelombang` varchar(100) NOT NULL,
  `th_akademik` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id` int(11) NOT NULL,
  `kode_jrs` varchar(100) NOT NULL,
  `nama_jrs` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurusan`
--

INSERT INTO `jurusan` (`id`, `kode_jrs`, `nama_jrs`) VALUES
(1, 'sk', 'sekretaris'),
(2, 'IK', 'Informatika Komputer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `biodata`
--
ALTER TABLE `biodata`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gelombang`
--
ALTER TABLE `gelombang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `biodata`
--
ALTER TABLE `biodata`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `gelombang`
--
ALTER TABLE `gelombang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jurusan`
--
ALTER TABLE `jurusan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
