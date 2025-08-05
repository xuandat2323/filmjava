-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th5 12, 2024 lúc 01:22 PM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `1`
--

DELIMITER $$
--
-- Thủ tục
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_PaymentVnpay` (`p_videoHref` VARCHAR(50))   BEGIN
SELECT u.id, u.email, u.password, u.phone, u.isAdmin, u.isActive, u.token , vnp_TxnRef, v.title, u.fullname, vnp_BankCode, SUM(vnp_Amount), vnp_ResponseCode FROM Hoadon h
JOIN `user` u ON u.id = h.userId 
JOIN video v ON v.id = h.videoId
WHERE v.href = p_videoHref
GROUP BY u.id, u.email, u.password, u.phone, u.isAdmin, u.isActive, u.token , vnp_TxnRef, v.title, u.fullname, vnp_BankCode, vnp_ResponseCode;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_SelectUsersLikedVideoByVideoHref` (`p_videoHref` VARCHAR(50))   BEGIN 
	SELECT u.id, u.email, u.password, u.phone, u.fullname, u.isAdmin, u.isActive, h.likedDate, u.token
	FROM video v JOIN history h ON v.id = h.videoId
					JOIN `user` u ON u.id = h.userId
	WHERE v.href = p_videoHref AND u.isActive = 1 AND v.isActive = 1 AND h.isLiked = 1;
END$$

CREATE DEFINER=`root`@`localhost` PROCEDURE `SP_UserShareVideoByHref` (`p_videoHref` VARCHAR(50))   BEGIN 
	SELECT v.title, v.href, u.fullname, u.email AS "Gui", s.email AS "Nhan", s.shareDate, u.id, u.email, u.password, u.phone, u.fullname, u.isAdmin, u.isActive, u.token FROM share s 
	JOIN `user` u ON u.id = s.userId 
	JOIN video v ON v.id = s.videoId
	WHERE v.href = p_videoHref
	GROUP BY v.title, v.href, u.fullname, u.email, s.email, s.shareDate, u.id, u.email, u.password, u.phone, u.fullname, u.isAdmin, u.isActive, u.token
	ORDER BY s.shareDate DESC;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `comment`
--

CREATE TABLE `comment` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `videoId` int(11) DEFAULT NULL,
  `comment` longtext NOT NULL,
  `commentDate` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `comment`
--

INSERT INTO `comment` (`id`, `userId`, `videoId`, `comment`, `commentDate`) VALUES
(12, 1, 1, 'Phim con nhót mót chồng này quá anh em ơi\r\n', '2023-07-18 21:33:28.263'),
(13, 4, 1, 'Phim này hay lắm nha nên em nha anh em\r\n', '2023-07-18 22:02:05.467'),
(14, 3, 1, 'Trời ơi ước gì được xem phim này sớm hơn', '2023-07-18 22:02:20.837'),
(15, 4, 1, 'Phim này đệ nhứt số một rồi ', '2023-07-18 22:07:03.747'),
(16, 1, 2, 'Doraemon ơi\r\n', '2023-07-18 22:53:24.503'),
(17, 4, 4, 'Ước gì doraemon có ngoài đời hihi', '2023-07-18 23:53:08.163'),
(21, 3, 2, 'Yêu Doraemon quá đi thoaiiiii ', '2023-07-19 13:09:35.057'),
(22, 1, 2, 'Phim này hay lắm nè chồ ô', '2023-07-19 13:30:38.757'),
(23, 1, 1, 'xem phim này đi hay lắm nha mng ', '2023-07-19 13:31:00.587'),
(24, 15, 2, 'Phim này đỉnh lắm nha anh em\r\n', '2023-07-19 22:23:48.630'),
(26, 15, 2, 'Tôi yêu phim Việt Nam quá đi mất \r\n', '2023-07-19 22:26:40.953'),
(27, 15, 4, 'Phim việt nam đỉnh quá', '2023-07-19 22:28:34.060'),
(29, 20, 64, 'Vinh râu diễn hay quá ạ ', '2023-07-19 23:22:08.253'),
(31, 20, 72, 'Ribi sachi sao mà đỉnh quá dị nè', '2023-07-19 23:24:19.953'),
(32, 20, 72, 'Yêu phim quá', '2023-07-19 23:24:25.980'),
(33, 1, 72, 'Thích nhất là thái vũ đó nha', '2023-07-19 23:24:41.997'),
(34, 1, 63, 'Coi phim hơi sợ ma nha ', '2023-07-19 23:39:13.180'),
(35, 1, 71, 'Nhìn thái vũ ghét quá', '2023-07-19 23:40:50.413'),
(36, 21, 41, 'Video này thật tuyệt vời! Cảm ơn tác giả đã chia sẻ kiến thức bổ ích này với chúng ta.\r\n\r\n', '2023-07-21 01:40:06.387'),
(37, 21, 48, 'Tôi thực sự cảm phục sự cống hiến và nỗ lực của nhà làm video. Đây là một tác phẩm đáng để xem', '2023-07-21 01:40:32.593'),
(38, 21, 69, 'Người thực hiện video đã thể hiện rõ sự chuyên nghiệp và tâm huyết trong mỗi khung hình. Rất thích!', '2023-07-21 01:41:02.870'),
(39, 21, 75, 'Nội dung video rất thú vị và hấp dẫn. Tôi đã học được nhiều điều bổ ích từ nó.', '2023-07-21 01:41:18.667'),
(40, 21, 89, 'Video này đưa ra cái nhìn rất sáng suốt về vấn đề. Hy vọng nó sẽ được lan truyền rộng rãi.', '2023-07-21 01:41:52.427'),
(41, 24, 1, 'Phim này hay lắm giờ mới được xem hihi\r\n', '2023-07-24 00:23:36.903'),
(78, 55, 4, 'Phim mắc quá ', '2023-08-03 15:38:23.233'),
(80, 5, 48, 'Phim miễn phí lại còn hay ahh ~~', '2023-08-04 18:03:37.530'),
(81, 15, 16, 'Phim hay quá ', '2023-08-05 02:34:28.490'),
(82, 15, 16, 'Ôi phim hay quá ', '2023-08-05 02:34:43.250'),
(83, 3, 16, 'Trời ơi ghiền ghê luôn ', '2023-08-05 02:35:04.870'),
(84, 58, 118, 'Mê phim này lắm giờ mới được xem', '2023-08-06 13:59:45.303'),
(85, 67, 101, 'Phim hay quá\r\n', '2023-08-08 17:03:37.300'),
(86, 67, 1, 'fafaefae', '2023-08-08 17:03:45.607'),
(87, 69, 118, 'gshgjasd\r\n', '2024-05-12 13:40:54.000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `history`
--

CREATE TABLE `history` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `videoId` int(11) DEFAULT NULL,
  `viewedDate` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `isLiked` tinyint(4) NOT NULL DEFAULT 0,
  `likedDate` datetime(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `history`
--

INSERT INTO `history` (`id`, `userId`, `videoId`, `viewedDate`, `isLiked`, `likedDate`) VALUES
(44, 21, 1, '2023-07-14 21:54:42.323', 1, '2023-07-15 01:40:44.247'),
(45, 1, 1, '2023-07-14 21:58:07.670', 1, '2023-08-02 00:25:27.087'),
(46, 4, 1, '2023-07-15 00:54:38.747', 1, '2023-07-28 13:10:06.617'),
(47, 1, 4, '2023-07-15 00:54:44.807', 1, '2023-08-04 10:37:50.523'),
(48, 32, 2, '2023-07-15 01:40:28.517', 1, '2023-07-28 13:10:43.007'),
(49, 1, 1, '2023-07-15 01:40:45.827', 1, '2023-07-28 02:27:58.930'),
(50, 20, 1, '2023-07-15 01:41:28.940', 1, '2023-07-18 18:19:27.357'),
(51, 1, 1, '2023-07-15 01:41:40.270', 1, '2023-07-15 01:40:44.247'),
(52, 1, 1, '2023-07-17 17:05:10.647', 1, '2023-07-15 01:40:44.247'),
(53, 1, 4, '2023-07-17 17:08:42.847', 1, '2023-07-15 01:40:44.247'),
(54, 21, 2, '2023-07-17 17:08:48.920', 1, '2023-07-15 01:40:44.247'),
(55, 1, 1, '2023-07-17 17:24:43.430', 1, '2023-07-26 17:38:27.850'),
(56, 4, 1, '2023-07-17 19:05:31.983', 1, '2023-07-15 01:40:44.247'),
(57, 3, 1, '2023-07-17 19:05:33.717', 1, '2023-08-05 02:48:59.643'),
(58, 4, 1, '2023-07-17 19:05:35.623', 1, '2023-07-15 01:40:44.247'),
(59, 4, 1, '2023-07-17 19:06:52.013', 1, '2023-07-15 01:40:44.247'),
(60, 1, 1, '2023-07-17 20:50:11.593', 1, '2023-07-26 17:38:22.760'),
(61, 5, 1, '2023-07-18 20:58:56.943', 1, '2023-07-15 01:40:44.247'),
(62, 5, 76, '2023-07-18 20:59:10.713', 0, '2023-07-15 01:40:44.247'),
(63, 5, 16, '2023-07-18 20:59:13.617', 0, '2023-07-15 01:40:44.247'),
(64, 15, 2, '2023-07-19 22:19:26.497', 0, '2023-07-24 19:07:29.870'),
(65, 15, 4, '2023-07-19 22:28:28.750', 1, '2023-07-24 19:05:11.837'),
(66, 15, 1, '2023-07-19 22:32:47.190', 1, '2023-07-24 19:07:29.870'),
(67, 15, 64, '2023-07-19 23:03:38.463', 0, '2023-07-24 19:07:29.870'),
(68, 20, 1, '2023-07-19 23:21:42.387', 1, '2023-07-19 23:21:43.783'),
(69, 20, 2, '2023-07-19 23:21:51.080', 0, '2023-07-24 19:07:29.870'),
(70, 20, 64, '2023-07-19 23:21:57.807', 1, '2023-07-24 19:07:29.870'),
(71, 20, 72, '2023-07-19 23:24:09.060', 1, '2023-07-24 19:07:29.870'),
(72, 1, 83, '2023-07-20 17:15:51.943', 1, '2023-07-24 19:07:29.870'),
(73, 21, 41, '2023-07-21 01:39:25.070', 1, '2023-07-24 19:07:29.870'),
(74, 21, 16, '2023-07-21 01:40:14.867', 1, '2023-07-24 19:07:29.870'),
(75, 21, 1, '2023-07-21 01:40:18.933', 1, '2023-07-24 19:07:29.870'),
(76, 21, 2, '2023-07-21 01:40:20.357', 1, '2023-07-24 19:07:29.870'),
(77, 21, 4, '2023-07-21 01:40:21.987', 1, '2023-07-24 19:07:29.870'),
(78, 21, 48, '2023-07-21 01:40:29.847', 1, '2023-07-24 19:07:29.870'),
(79, 21, 69, '2023-07-21 01:40:56.867', 1, '2023-07-24 19:07:29.870'),
(80, 21, 71, '2023-07-21 01:41:06.993', 1, '2023-07-24 19:07:29.870'),
(81, 21, 72, '2023-07-21 01:41:08.843', 1, '2023-07-24 19:07:29.870'),
(82, 21, 75, '2023-07-21 01:41:10.303', 1, '2023-07-24 19:07:29.870'),
(83, 21, 64, '2023-07-21 01:41:28.750', 1, '2023-07-24 19:07:29.870'),
(84, 21, 63, '2023-07-21 01:41:30.217', 1, '2023-07-24 19:07:29.870'),
(85, 21, 89, '2023-07-21 01:41:50.603', 1, '2023-07-24 19:07:29.870'),
(86, 1, 93, '2023-07-22 23:20:28.197', 1, '2023-07-24 19:07:29.870'),
(87, 24, 1, '2023-07-24 00:23:21.490', 1, '2023-07-24 00:23:41.137'),
(88, 24, 2, '2023-07-24 00:24:45.510', 1, '2023-07-26 22:32:00.460'),
(93, 1, 95, '2023-07-24 18:56:57.150', 1, '2023-07-24 19:07:29.870'),
(94, 1, 90, '2023-07-24 18:57:49.597', 1, '2023-07-24 19:07:29.870'),
(95, 15, 100, '2023-07-24 19:04:01.777', 1, '2023-07-24 19:07:29.870'),
(96, 15, 16, '2023-07-24 19:04:07.453', 1, '2023-08-05 02:34:18.640'),
(97, 15, 41, '2023-07-24 19:04:08.370', 1, '2023-07-24 19:07:29.870'),
(98, 15, 48, '2023-07-24 19:04:16.593', 1, '2023-07-24 19:07:29.870'),
(99, 15, 63, '2023-07-24 19:04:17.560', 0, '2023-07-24 19:07:29.870'),
(100, 15, 109, '2023-07-24 19:10:48.223', 0, '2023-07-24 19:07:29.870'),
(101, 15, 101, '2023-07-24 19:10:53.680', 0, '2023-07-24 19:07:29.870'),
(102, 15, 110, '2023-07-24 19:13:47.393', 0, '2023-07-26 23:18:15.700'),
(113, 1, 110, '2023-07-25 13:47:45.847', 0, '2023-07-26 23:18:15.700'),
(115, 24, 4, '2023-07-26 22:32:06.000', 0, '2023-07-24 19:07:29.870'),
(116, 24, 16, '2023-07-26 22:32:08.467', 0, '2023-07-24 19:07:29.870'),
(117, 24, 41, '2023-07-26 22:32:11.720', 0, '2023-07-24 19:07:29.870'),
(118, 24, 48, '2023-07-26 22:32:12.840', 0, '2023-07-24 19:07:29.870'),
(119, 24, 63, '2023-07-26 22:32:14.250', 0, '2023-07-24 19:07:29.870'),
(120, 24, 64, '2023-07-26 22:32:15.740', 0, '2023-07-24 19:07:29.870'),
(121, 24, 69, '2023-07-26 22:32:17.487', 0, '2023-07-24 19:07:29.870'),
(122, 24, 71, '2023-07-26 22:32:18.693', 0, '2023-07-24 19:07:29.870'),
(123, 24, 72, '2023-07-26 22:32:20.043', 0, '2023-07-24 19:07:29.870'),
(124, 24, 75, '2023-07-26 22:32:21.963', 0, '2023-07-26 23:18:15.700'),
(125, 24, 76, '2023-07-26 22:32:23.133', 0, '2023-07-26 23:18:15.700'),
(126, 24, 83, '2023-07-26 22:32:25.953', 0, '2023-07-26 23:18:15.700'),
(127, 24, 84, '2023-07-26 22:32:26.960', 0, '2023-07-26 23:18:15.700'),
(128, 24, 87, '2023-07-26 22:32:28.040', 0, '2023-07-26 23:18:15.700'),
(129, 24, 89, '2023-07-26 22:32:29.880', 0, '2023-07-26 23:18:15.700'),
(130, 24, 90, '2023-07-26 22:32:32.353', 0, '2023-07-26 23:18:15.700'),
(131, 24, 92, '2023-07-26 22:32:33.403', 0, '2023-07-26 23:18:15.700'),
(132, 24, 93, '2023-07-26 22:32:34.873', 0, '2023-07-26 23:18:15.700'),
(133, 29, 2, '2023-07-26 22:38:27.447', 1, '2023-07-26 23:18:15.700'),
(134, 29, 4, '2023-07-26 22:38:58.223', 1, '2023-07-28 13:23:17.013'),
(135, 29, 75, '2023-07-26 22:39:44.403', 1, '2023-07-27 15:42:02.817'),
(136, 29, 72, '2023-07-26 22:39:46.640', 0, '2023-07-24 19:07:29.870'),
(137, 29, 63, '2023-07-26 22:39:49.033', 0, '2023-07-24 19:07:29.870'),
(138, 29, 84, '2023-07-26 22:39:52.607', 0, '2023-07-24 19:07:29.870'),
(139, 29, 16, '2023-07-26 22:39:55.783', 0, '2023-07-24 19:07:29.870'),
(140, 29, 48, '2023-07-26 22:39:57.130', 1, '2023-07-27 15:37:41.570'),
(141, 29, 41, '2023-07-26 22:39:58.480', 0, '2023-07-24 19:07:29.870'),
(142, 29, 100, '2023-07-27 15:37:08.407', 1, '2023-07-27 15:37:09.487'),
(143, 29, 110, '2023-07-27 15:40:34.710', 1, '2023-07-27 15:41:17.263'),
(144, 1, 84, '2023-07-27 17:01:07.697', 0, '2023-07-27 15:41:17.263'),
(145, 1, 2, '2023-07-30 00:55:26.720', 0, NULL),
(146, 1, 41, '2023-07-30 01:50:19.937', 1, '2023-07-31 15:53:40.423'),
(147, 1, 64, '2023-07-30 01:50:49.053', 0, NULL),
(148, 1, 63, '2023-07-30 01:50:51.327', 0, NULL),
(149, 1, 69, '2023-07-30 01:51:17.937', 0, NULL),
(150, 1, 75, '2023-07-30 01:51:19.587', 0, NULL),
(151, 1, 48, '2023-07-30 01:51:56.507', 0, NULL),
(152, 1, 16, '2023-07-30 20:35:57.813', 0, NULL),
(153, 29, 1, '2023-07-31 09:46:59.577', 1, '2023-08-02 23:44:17.657'),
(154, 29, 64, '2023-07-31 15:31:09.690', 0, NULL),
(155, 29, 69, '2023-07-31 15:31:11.290', 0, NULL),
(156, 51, 1, '2023-07-31 16:43:29.877', 0, NULL),
(157, 51, 4, '2023-07-31 16:46:04.637', 0, NULL),
(158, 1, 94, '2023-08-01 14:08:44.517', 0, NULL),
(159, 1, 76, '2023-08-01 14:11:38.550', 0, NULL),
(160, 55, 1, '2023-08-01 23:03:57.997', 1, '2023-08-03 15:40:42.807'),
(161, 55, 41, '2023-08-02 00:34:26.033', 0, NULL),
(162, 55, 4, '2023-08-02 00:34:38.900', 1, '2023-08-03 15:38:37.153'),
(163, 55, 16, '2023-08-02 00:36:22.887', 1, '2023-08-02 01:09:34.523'),
(164, 55, 63, '2023-08-03 15:43:06.827', 0, NULL),
(165, 1, 71, '2023-08-04 00:34:42.393', 0, NULL),
(166, 1, 115, '2023-08-04 02:33:28.073', 0, NULL),
(167, 1, 112, '2023-08-04 02:43:49.707', 1, '2023-08-04 16:49:04.430'),
(168, 1, 115, '2023-08-04 02:51:42.367', 0, NULL),
(169, 1, 115, '2023-08-04 02:51:48.137', 0, NULL),
(170, 1, 115, '2023-08-04 02:51:49.790', 0, NULL),
(171, 1, 115, '2023-08-04 02:51:51.260', 0, NULL),
(172, 1, 111, '2023-08-04 16:50:58.713', 0, NULL),
(173, 4, 63, '2023-08-04 17:58:10.817', 0, NULL),
(174, 5, 48, '2023-08-04 18:03:21.763', 1, '2023-08-04 18:03:41.670'),
(175, 5, 4, '2023-08-04 18:03:49.170', 1, '2023-08-04 18:05:35.503'),
(176, 3, 4, '2023-08-04 19:47:04.287', 1, '2023-08-07 10:41:40.937'),
(177, 3, 16, '2023-08-05 00:13:38.873', 1, '2023-08-05 02:35:20.980'),
(178, 3, 41, '2023-08-05 02:25:00.717', 0, NULL),
(179, 15, 75, '2023-08-05 02:33:37.257', 1, '2023-08-05 02:33:40.610'),
(180, 15, 71, '2023-08-05 02:33:51.860', 0, NULL),
(181, 15, 72, '2023-08-05 02:33:55.147', 0, NULL),
(182, 3, 112, '2023-08-05 02:36:27.753', 1, '2023-08-05 02:36:43.457'),
(183, 3, 71, '2023-08-05 02:39:26.797', 0, NULL),
(184, 3, 48, '2023-08-05 02:41:07.667', 0, NULL),
(185, 29, 117, '2023-08-05 02:45:39.537', 1, '2023-08-05 02:45:57.957'),
(186, 3, 117, '2023-08-05 14:07:26.680', 0, NULL),
(187, 57, 4, '2023-08-05 16:49:38.193', 0, NULL),
(188, 3, 63, '2023-08-05 16:50:10.433', 0, NULL),
(189, 3, 69, '2023-08-05 22:39:53.587', 1, '2023-08-05 22:39:55.777'),
(190, 3, 76, '2023-08-06 11:11:14.900', 1, '2023-08-06 11:11:29.260'),
(191, 58, 118, '2023-08-06 13:59:27.287', 1, '2023-08-06 13:59:29.620'),
(192, 58, 4, '2023-08-06 14:01:23.633', 0, NULL),
(193, 58, 1, '2023-08-06 14:26:59.667', 0, NULL),
(194, 58, 16, '2023-08-06 14:27:01.637', 0, NULL),
(195, 3, 118, '2023-08-07 11:10:16.430', 0, NULL),
(196, 29, 118, '2023-08-07 13:48:03.507', 0, NULL),
(197, 66, 16, '2023-08-07 13:55:33.020', 0, NULL),
(198, 55, 48, '2023-08-07 15:09:24.877', 0, NULL),
(199, 55, 117, '2023-08-07 15:09:28.537', 0, NULL),
(200, 55, 2, '2023-08-07 15:09:35.563', 0, NULL),
(201, 55, 118, '2023-08-07 15:10:00.593', 0, NULL),
(202, 3, 2, '2023-08-07 23:15:13.087', 0, NULL),
(203, 67, 1, '2023-08-08 16:52:42.953', 0, NULL),
(204, 67, 2, '2023-08-08 17:01:19.053', 0, NULL),
(205, 67, 75, '2023-08-08 17:03:25.950', 0, NULL),
(206, 67, 101, '2023-08-08 17:03:29.773', 0, NULL),
(207, 67, 16, '2023-08-08 17:14:51.417', 1, '2023-08-08 17:14:52.603'),
(208, 67, 118, '2023-09-10 13:06:49.080', 0, NULL),
(209, 67, 117, '2023-09-10 23:03:59.727', 0, NULL),
(210, 67, 112, '2023-09-10 23:04:38.170', 0, NULL),
(211, 29, 111, '2023-09-10 23:09:43.050', 0, NULL),
(212, 68, 118, '2023-09-10 23:26:41.823', 0, NULL),
(213, 69, 118, '2024-05-12 13:38:06.000', 0, NULL),
(214, 4, 118, '2024-05-12 13:45:13.000', 0, NULL),
(215, 69, 48, '2024-05-12 13:49:48.000', 0, NULL),
(216, 30, 118, '2024-05-12 17:07:37.000', 0, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon`
--

CREATE TABLE `hoadon` (
  `id` int(11) NOT NULL,
  `vnp_TxnRef` char(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `videoId` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `vnp_OrderInfo` char(30) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vnp_ResponseCode` char(2) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vnp_TransactionNo` char(8) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vnp_Amount` int(11) DEFAULT NULL,
  `vnp_BankCode` char(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `vnp_PayDate` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `hoadon`
--

INSERT INTO `hoadon` (`id`, `vnp_TxnRef`, `videoId`, `userId`, `vnp_OrderInfo`, `vnp_ResponseCode`, `vnp_TransactionNo`, `vnp_Amount`, `vnp_BankCode`, `vnp_PayDate`) VALUES
(38, '59836674', 1, 1, 'Thanh toan don hang:59836674', '00', '14084747', 1000000, 'OCB', '2023-08-04 17:43:51.147'),
(39, '73526453', 4, 1, 'Thanh toan don hang:73526453', '24', '0', 1000000, 'VNPAY', '2023-08-04 17:46:12.407'),
(48, '87334615', 16, 55, 'Thanh toan don hang:87334615', '00', '14084752', 1500000, 'JCB', '2023-08-04 17:50:52.900'),
(49, '43297020', 4, 5, 'Thanh toan don hang:43297020', '00', '14084772', 1000000, 'MASTERCARD', '2023-08-04 18:05:04.557'),
(50, '94497026', 63, 55, 'Thanh toan don hang:94497026', '00', '14084942', 2500000, 'OCB', '2023-08-05 00:19:46.840'),
(51, '43220687', 1, 29, 'Thanh toan don hang:43220687', '00', '14084954', 1000000, 'OCB', '2023-08-05 00:56:29.530'),
(52, '44063870', 16, 3, 'Thanh toan don hang:44063870', '00', '14084971', 1500000, 'OCB', '2023-08-05 02:37:47.477'),
(54, '82595397', 4, 3, 'Thanh toan don hang:82595397', '00', '14084972', 1000000, 'OCB', '2023-08-05 02:39:10.143'),
(55, '94734173', 1, 3, 'Thanh toan don hang:94734173', '00', '14084973', 2000000, 'OCB', '2023-08-05 02:41:55.133'),
(56, '28997598', 4, 29, 'Thanh toan don hang:28997598', '24', '0', 1000000, 'VNPAY', '2023-08-05 02:42:42.237'),
(57, '54025200', 117, 3, 'Thanh toan don hang:54025200', '00', '14085139', 10000000, 'OCB', '2023-08-05 14:07:42.013'),
(58, '60371807', 63, 3, 'Thanh toan don hang:60371807', '00', '14085354', 2500000, 'OCB', '2023-08-05 22:38:21.807'),
(59, '49070913', 76, 3, 'Thanh toan don hang:49070913', '24', '0', 5100000, 'VNPAY', '2023-08-06 11:11:22.020'),
(63, '27999988', 118, 58, 'Thanh toan don hang:27999988', '00', '14085505', 3200000, 'VISA', '2023-08-06 14:01:06.787'),
(64, '50348066', 16, 66, 'Thanh toan don hang:50348066', '24', '0', 1500000, 'VNPAY', '2023-08-07 13:55:50.543'),
(67, '89057702', 1, 55, 'Thanh toan don hang:89057702', '24', '14086261', 2100000, 'VIB', '2023-08-07 15:14:50.420'),
(68, '91374224', 2, 29, 'Thanh toan don hang:91374224', '24', '0', 2200000, 'VNPAY', '2023-08-07 23:02:39.017'),
(69, '10860753', 118, 29, 'Thanh toan don hang:10860753', '00', '14086709', 3200000, 'OCB', '2023-08-07 23:08:24.977'),
(70, '38611820', 1, 67, 'Thanh toan don hang:38611820', '00', '14087518', 2100000, 'OCB', '2023-08-08 17:00:34.587'),
(72, '01892667', 117, 29, 'Thanh toan don hang:01892667', '00', '14110087', 2000000, 'NCB', '2023-09-08 10:58:31.833'),
(73, '56965677', 118, 67, 'Thanh toan don hang:56965677', '00', '14111301', 3200000, 'NCB', '2023-09-10 23:12:58.833'),
(75, '34267201', 118, 68, 'Thanh toan don hang:34267201', '00', '14111306', 3200000, 'NCB', '2023-09-10 23:27:36.090'),
(77, '82227414', 118, 69, 'Thanh toan don hang:82227414', '24', '0', 3200000, 'VNPAY', '2024-05-12 13:42:46.000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `rating`
--

CREATE TABLE `rating` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `videoId` int(11) DEFAULT NULL,
  `rating` int(11) NOT NULL,
  `ratingDate` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `rating`
--

INSERT INTO `rating` (`id`, `userId`, `videoId`, `rating`, `ratingDate`) VALUES
(1, 1, 2, 4, '2023-07-21 00:47:09.257'),
(2, 1, 41, 4, '2023-07-20 00:48:19.377'),
(3, 1, 71, 4, '2023-07-17 17:09:11.030'),
(4, 1, 1, 4, '2023-08-03 23:59:48.037'),
(5, 1, 4, 4, '2023-08-04 10:37:55.250'),
(6, 1, 72, 5, '2023-07-18 15:17:43.350'),
(7, 4, 4, 3, '2023-07-17 19:06:36.023'),
(8, 1, 16, 5, '2023-08-02 02:23:26.850'),
(9, 1, 75, 4, '2023-07-23 02:08:46.990'),
(10, 1, 63, 4, '2023-07-17 21:23:37.127'),
(11, 1, 48, 3, '2023-07-28 01:08:38.987'),
(12, 1, 76, 5, '2023-08-02 01:55:59.707'),
(13, 1, 64, 5, '2023-07-18 16:40:22.717'),
(14, 15, 2, 4, '2023-07-19 22:26:43.320'),
(15, 15, 1, 3, '2023-07-19 23:03:14.690'),
(16, 1, 69, 5, '2023-07-20 01:22:37.163'),
(17, 21, 41, 3, '2023-07-21 01:40:10.277'),
(18, 21, 48, 4, '2023-07-21 01:40:36.370'),
(19, 21, 1, 5, '2023-08-04 18:24:33.467'),
(20, 21, 75, 2, '2023-07-21 01:41:21.180'),
(21, 21, 89, 2, '2023-07-21 01:41:55.327'),
(22, 21, 4, 2, '2023-07-21 01:42:06.540'),
(23, 24, 1, 3, '2023-07-24 00:23:23.747'),
(25, 15, 4, 5, '2023-07-24 19:05:10.683'),
(27, 24, 2, 3, '2023-07-26 22:32:03.600'),
(28, 29, 2, 5, '2023-08-07 22:29:43.773'),
(29, 29, 48, 3, '2023-07-27 15:37:42.570'),
(30, 29, 110, 5, '2023-07-27 15:42:05.590'),
(31, 29, 4, 2, '2023-07-28 13:23:18.500'),
(32, 29, 16, 3, '2023-08-02 01:07:11.223'),
(33, 55, 1, 5, '2023-08-03 15:40:06.677'),
(34, 29, 1, 3, '2023-08-04 00:01:06.290'),
(35, 55, 4, 4, '2023-08-03 15:38:11.397'),
(36, 1, 115, 4, '2023-08-04 02:33:30.723'),
(37, 1, 112, 3, '2023-08-04 16:49:03.530'),
(38, 55, 16, 3, '2023-08-04 17:47:24.307'),
(39, 4, 63, 3, '2023-08-04 17:58:12.380'),
(40, 5, 48, 5, '2023-08-04 18:03:43.057'),
(41, 5, 4, 4, '2023-08-04 18:05:34.503'),
(42, 5, 1, 5, '2023-08-04 18:07:44.010'),
(43, 3, 4, 3, '2023-08-04 19:47:05.967'),
(44, 3, 1, 4, '2023-08-05 02:32:12.747'),
(45, 15, 75, 5, '2023-08-05 02:33:39.917'),
(46, 15, 16, 4, '2023-08-05 02:34:17.637'),
(47, 3, 16, 4, '2023-08-05 02:35:21.573'),
(48, 3, 112, 5, '2023-08-05 02:36:42.633'),
(49, 29, 117, 5, '2023-08-05 02:45:56.017'),
(50, 3, 63, 5, '2023-08-05 16:51:29.907'),
(51, 3, 48, 4, '2023-08-05 22:06:17.203'),
(52, 3, 117, 4, '2023-08-05 22:38:39.547'),
(53, 3, 76, 5, '2023-08-06 11:11:30.850'),
(54, 58, 118, 4, '2023-08-06 13:59:29.013'),
(55, 66, 16, 3, '2023-08-07 13:55:42.540'),
(56, 3, 2, 5, '2023-08-07 23:15:19.427'),
(57, 67, 1, 5, '2023-08-08 16:52:50.637'),
(58, 67, 118, 4, '2023-09-10 23:24:06.040'),
(59, 69, 118, 5, '2024-05-12 13:40:49.000');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `share`
--

CREATE TABLE `share` (
  `id` int(11) NOT NULL,
  `userId` int(11) DEFAULT NULL,
  `videoId` int(11) DEFAULT NULL,
  `email` varchar(200) NOT NULL,
  `shareDate` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `share`
--

INSERT INTO `share` (`id`, `userId`, `videoId`, `email`, `shareDate`) VALUES
(7, 1, 41, 'zwf89160@omeie.com', '2023-07-17 15:23:53.337'),
(8, 1, 16, 'gqh86232@omeie.com', '2023-07-17 21:21:50.350'),
(9, 24, 1, 'nhut.thanthien17@gmail.com', '2023-07-24 00:23:56.470'),
(10, 1, 4, 'nhut.thanthien17@gmail.com', '2023-07-26 23:06:27.947'),
(11, 1, 48, 'nhut.thanthien17@gmail.com', '2023-07-26 23:12:46.870'),
(12, 29, 2, 'nhut.thanthien17@gmail.com', '2023-07-26 23:21:09.627'),
(13, 29, 4, 'ypx60202@omeie.com', '2023-08-01 14:16:45.230'),
(14, 29, 1, 'nhut.thanthien17@gmail.com', '2023-08-01 23:34:29.593'),
(15, 55, 1, 'ewunehuok@email1.io', '2023-08-02 00:35:31.040'),
(16, 21, 1, 'ewunehuok@email1.io', '2023-08-04 18:24:02.630'),
(17, 3, 1, 'ewunehuok@email1.io', '2023-08-05 02:31:36.660'),
(18, 29, 41, 'nhut.thanthien17@gmail.com', '2023-08-05 02:50:50.903'),
(19, 67, 1, 'nhut.thanthien17@gmail.com', '2023-08-08 16:58:22.920'),
(20, 29, 118, 'nhut.thanthien17@gmail.com', '2023-09-10 23:21:54.187'),
(21, 67, 118, 'nhutlqpc04797@fpt.edu.vn', '2023-09-10 23:23:36.447');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(20) NOT NULL,
  `phone` char(11) NOT NULL,
  `fullname` varchar(100) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `isAdmin` tinyint(4) NOT NULL DEFAULT 0,
  `isActive` tinyint(4) NOT NULL DEFAULT 1,
  `token` char(20) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`id`, `email`, `password`, `phone`, `fullname`, `isAdmin`, `isActive`, `token`) VALUES
(1, 'admin', 'admin', '84967363343', 'Lê Quang Nhựt', 1, 1, NULL),
(3, 'nhut.thanthien27@gmail.com', 'lequangnhut', '84905015900', 'Lê Quang Nhựt', 0, 0, NULL),
(4, 'nhannt237@gmail.com', '123123', '0869996530', 'Nguyễn Thanh Nhàn', 0, 1, NULL),
(5, 'phuongtri122@gmail.com', '123123', '0904050145', 'Trần Thanh Tâm', 0, 1, NULL),
(15, 'phuongnguyen28@gmail.com', '123123', '0904050145', 'Nguyễn Huỳnh Phương', 0, 1, NULL),
(20, 'thaipq21@gmail.com', '123123', '0904050134', 'Phan Quốc Thái', 0, 1, NULL),
(21, 'khangndpc04359@fpt.edu.vn', '123123', '0905015940', 'Nguyễn Dỹ Khang', 0, 0, NULL),
(22, 'ngochuyen@gmail.com', '123123', '0869929653', 'Nguyễn hồng hiếu', 0, 1, NULL),
(23, 'tripheo@gmail.com', '123123', '0905015900', 'Nguyễn Thị Thuý Kiều', 0, 1, NULL),
(24, 'ypx60202@omeie.com', '123123', '0905015902', 'Trần Trung Hiếu', 0, 1, NULL),
(29, 'nhutlqpc04797@fpt.edu.vn', 't4uQ1H', '0396040853', 'Lee Wang Nhut', 0, 1, NULL),
(30, 'aow26378@nezid.com', '123123', '0905123456', 'Nguyễn Thị Thu Hương', 0, 1, 'uQuNAD42kY5j'),
(32, 'ioi53384@nezid.com', '123123', '0987654322', 'Đỗ Văn Thành', 0, 0, 'OOXkiShLlrg4'),
(51, 'nguyenyqn297@gmail.com', 'Pxn681', '0727631560', 'Ngô Thủy', 0, 1, NULL),
(54, 'kpt34658@nezid.com', '123123', '0869992530', 'Nguyễn Huỳnh Phương', 0, 1, 'GoD5kacXOcpK'),
(55, 'ewunehuok@email1.io', '123123', '0918451012', 'Trần Thanh Tân', 0, 1, 'x0v80zPP6b87'),
(57, 'khangndpc04859@fpt.edu.vn', '123123', '0905051900', 'Nguyễn Dỹ Khang', 0, 1, 'L3JRiTKrOJNb'),
(58, 'dga75722@zslsz.com', '123123', '0912345678', 'Nguyễn Văn Anh', 0, 0, '73PKxvT0Njny'),
(66, 'rakucogey@britishpreschool.net', '123123', '0869296530', 'Vũ Phạm Đình Thái', 0, 0, 'Mu12msXEGJlK'),
(67, 'nhut.thanthien127@gmail.com', '123123', '0919405121', 'Lê Quang Nhựt', 0, 1, 'gCkPk6hyK8ZK'),
(68, 'nhut.thanthien17@gmail.com', '123123', '08699965302', 'Lê Quang Nhựt', 0, 0, 'kR4qpHeXCY7f'),
(69, 'truonghai16122002@gmail.com', '5v6gtm', '0368905000', 'Phạm Mai', 1, 1, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `video`
--

CREATE TABLE `video` (
  `id` int(11) NOT NULL,
  `title` longtext NOT NULL,
  `href` varchar(50) NOT NULL,
  `poster` longtext NOT NULL,
  `views` int(11) NOT NULL DEFAULT 0,
  `shares` int(11) NOT NULL DEFAULT 0,
  `daodien` longtext NOT NULL,
  `dienvien` longtext NOT NULL,
  `theloai` longtext NOT NULL,
  `mota` longtext NOT NULL,
  `description` longtext NOT NULL,
  `price` int(11) NOT NULL,
  `isActive` tinyint(4) NOT NULL DEFAULT 1,
  `addDate` datetime(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `video`
--

INSERT INTO `video` (`id`, `title`, `href`, `poster`, `views`, `shares`, `daodien`, `dienvien`, `theloai`, `mota`, `description`, `price`, `isActive`, `addDate`) VALUES
(1, 'Con Bạn Lấy Chồng - Ờ Phương x Vinh Z x Blackbi | OST CON NHÓT MÓT CHỒNG – ĐANG CHIẾU TẠI RẠP', 'BfARUE6Tx1U', 'https://img.youtube.com/vi/BfARUE6Tx1U/maxresdefault.jpg', 3, 3, 'Tiến Luật, Thu Trang', 'Thu Trang, Thái Hòa, Tiến Luật', ' Phim  Tình cảm', 'Tình cảm gia đình', 'Nhót, người phụ nữ “chưa kịp già” đã sắp bị mãn kinh, vội vàng đi tìm chồng. Nhưng sâu thẳm trong cô là khao khát có một đứa con và luôn muốn hàn gắn với người cha suốt ngày say xỉn của mình.', 21000, 1, '2023-08-01 01:28:47.693'),
(2, '[S6] Doraemon Tập 298 - Hồn Ma Xuất Hiện - Tiếng Việt', 'R5aLRIu3Sxs', 'https://img.youtube.com/vi/R5aLRIu3Sxs/maxresdefault.jpg', 5, 4, 'Nguyễn Ngọc Ngân', '#doraemontiengviet #nobita #doraemon', 'Phim hoạt hình', '🎉🎉Đăng ký POPS Kids Learn để tham gia các khóa học online tương tác với giảng viên ngay nhé 👉 https://popskids.onelink.me/X36W/POPS...', 'Doraemon được mua bản quyền và được cập nhật phát sóng trên ứng dụng giải trí POPS Kids & kênh YouTube POPS Kids. Đây là bộ phim chuyển thể từ truyện tranh hấp dẫn nhất Nhật Bản: Doraemon của tác giả Fujiko Fujio sáng tác từ năm 1969. \r\n\r\nBộ truyện kể về một chú mèo máy tên Doraemon đến từ thế kỉ 22 để giúp một cậu bé lớp 5 hậu đậu tên là Nobi Nobita. Sewashi (Nobito), cháu ba đời của Nobita gửi Doraemon về quá khứ nhằm giúp đỡ ông mình, qua đó cải thiện được hoàn cảnh của con cháu Nobita sau này. \r\n\r\nCác tập phim Doraemon thường xoay quanh những rắc rối hay xảy ra với cậu bé Nobita. Cốt truyện thường gặp nhất là Nobita trở về nhà khóc lóc với Doraemon vì những rắc rối mà cậu gặp phải ở trường học hoặc với bạn bè. Sau khi bị cậu van nài hoặc thúc giục, Doraemon sẽ lấy ra một bảo bối trong chiếc túi thần kỳ trước bụng để giúp Nobita giải quyết rắc rối của mình. \r\n\r\nNhưng Nobita sẽ lại thường đi quá xa so với dự định ban đầu của Doraemon. Cậu thường lấy sự ưu việt của bảo bối để trêu ghẹo mọi người nên cuối cùng bị phản tác dụng, bị bảo bối gây phiền phức. Có đôi khi những người bạn của Nobita, thường là Suneo hoặc Jaian lại lấy trộm những bảo bối và sử dụng chúng không đúng mục đích. Kết thúc mỗi câu chuyện, những ai sử dụng sai mục đích bảo bối sẽ phải chịu hậu quả do mình gây ra, từ đó khán giả sẽ rút ra được bài học cho riêng mình.', 10000, 1, '2023-08-01 01:28:47.693'),
(4, '[S6] Doraemon Tập 299 - Kế Hoạch Ngày Sinh Nhật, Máy Cải Lão Hoàn Đồng - Tiếng Việt', '0HOa-A0rt_Q', 'https://img.youtube.com/vi/0HOa-A0rt_Q/maxresdefault.jpg', 1, 2, 'Nguyễn Ngọc Ngạn', '#doraemontiengviet #nobita #doraemon', 'Phim hoạt hình', '🎉🎉Đăng ký POPS Kids Learn để tham gia các khóa học online tương tác với giảng viên ngay nhé 👉 https://popskids.onelink.me/X36W/POPS...', 'Doraemon được mua bản quyền và được cập nhật phát sóng trên ứng dụng giải trí POPS Kids & kênh YouTube POPS Kids. Đây là bộ phim chuyển thể từ truyện tranh hấp dẫn nhất Nhật Bản: Doraemon của tác giả Fujiko Fujio sáng tác từ năm 1969. \r\n\r\nBộ truyện kể về một chú mèo máy tên Doraemon đến từ thế kỉ 22 để giúp một cậu bé lớp 5 hậu đậu tên là Nobi Nobita. Sewashi (Nobito), cháu ba đời của Nobita gửi Doraemon về quá khứ nhằm giúp đỡ ông mình, qua đó cải thiện được hoàn cảnh của con cháu Nobita sau này. \r\n\r\nCác tập phim Doraemon thường xoay quanh những rắc rối hay xảy ra với cậu bé Nobita. Cốt truyện thường gặp nhất là Nobita trở về nhà khóc lóc với Doraemon vì những rắc rối mà cậu gặp phải ở trường học hoặc với bạn bè. Sau khi bị cậu van nài hoặc thúc giục, Doraemon sẽ lấy ra một bảo bối trong chiếc túi thần kỳ trước bụng để giúp Nobita giải quyết rắc rối của mình. \r\n\r\nNhưng Nobita sẽ lại thường đi quá xa so với dự định ban đầu của Doraemon. Cậu thường lấy sự ưu việt của bảo bối để trêu ghẹo mọi người nên cuối cùng bị phản tác dụng, bị bảo bối gây phiền phức. Có đôi khi những người bạn của Nobita, thường là Suneo hoặc Jaian lại lấy trộm những bảo bối và sử dụng chúng không đúng mục đích. Kết thúc mỗi câu chuyện, những ai sử dụng sai mục đích bảo bối sẽ phải chịu hậu quả do mình gây ra, từ đó khán giả sẽ rút ra được bài học cho riêng mình.\r\n', 10000, 1, '2023-08-01 01:28:47.693'),
(16, 'FAPtv Cơm Nguội: Tập 216 - Ba Chàng Trai Hạnh Phúc\r\n', '4FLO4ic6GNg', 'https://img.youtube.com/vi/4FLO4ic6GNg/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', ' Thái Vũ, Huỳnh Phương,Vinh Râu, Ribi, Thúy Kiều, Phương Nam,Thông Nguyễn, Kim Suri ,Quốc Trường, Mr Park Sungho, Minh Lộc, Đức Duy, Khánh Huy, Hải ngân cùng với một số diễn viên khác....', 'Phim hài', 'Phim Hài', 'Khởi nghiệp đơn giản với Gà chiên Chicken Plus: https://www.facebook.com/CHICKENPLUS.VN/\r\nLao động là vinh quang, lang thang là chết đói kkkk', 15000, 1, '2023-08-01 01:28:47.693'),
(41, 'Mùa Hè Rực Rỡ : Tập 4 - Vạch Mặt || FAPtv Phim Tuổi Teen', 'n5MJDZkX3Rs', 'https://img.youtube.com/vi/n5MJDZkX3Rs/maxresdefault.jpg', 2, 2, 'Trần Đức Viễn', 'Doramon', 'Phim hài', '#FAPTV #phimhay #phimtinhcam #Muaherucro #phimhai #leadwithlove  #lofmalto ', 'Mùa Hè Rực Rỡ : Tập 4 - Vạch Mặt || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies. Mua hàng tại: https://bit.ly/mualofmaltongay', 0, 1, '2023-08-01 01:28:47.693'),
(48, 'Mùa Hè Rực Rỡ : Tập 3 - Người Lạ Mà Quen || FAPtv Phim Tuổi Teen', 'WWreBGNp6cg', 'https://img.youtube.com/vi/WWreBGNp6cg/maxresdefault.jpg', 2, 3, 'Trần Đức Viễn, Vinh Râu', 'Đức Viễn, Vinh Râu,Thái Vũ, Huỳnh Phương, Nikola , Thúy Kiều, Diễm Châu, Yến Vy, Kim Thảo, Phúc Vũ, Quốc Hưng, Mai Thy, Minh Thảo,Bảo Quyên', 'Phim Hài', 'Phim Hài', 'Mùa Hè Rực Rỡ : Tập 3 - Người Lạ Mà Quen || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies. Mua hàng tại: https://bit.ly/mualofmaltongay', 0, 1, '2023-08-01 01:28:47.693'),
(63, 'Mùa Hè Rực Rỡ : Tập 2 - Bí Mật Ngôi Nhà Hoang || FAPtv Phim Tuổi Teen', 'KFzlcUtLu24', 'https://img.youtube.com/vi/KFzlcUtLu24/maxresdefault.jpg', 2, 3, 'Trần Đức Viễn, Vinh Râu', 'Đức Viễn, Vinh Râu,Thái Vũ, Huỳnh Phương, Nikola , Thúy Kiều, Diễm Châu, Yến Vy, Kim Thảo, Phúc Vũ, Quốc Hưng, Mai Thy, Minh Thảo,Bảo Quyên', 'Phim Hài', 'Phim Hài', 'Mùa Hè Rực Rỡ : Tập 2 - Bí Mật Ngôi Nhà Hoang || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies.', 25000, 1, '2023-08-01 01:28:47.693'),
(64, 'Mùa Hè Rực Rỡ : Tập 1 - Về Miền Tây || FAPtv Phim Tuổi Teen\r\n', 'UE5VYYkbW0Q', 'https://img.youtube.com/vi/UE5VYYkbW0Q/maxresdefault.jpg', 2, 3, 'Trần Đức Viễn, Vinh Râu', 'Đức Viễn, Vinh Râu,Thái Vũ, Huỳnh Phương, Nikola , Thúy Kiều, Diễm Châu, Yến Vy, Kim Thảo, Phúc Vũ, Quốc Hưng, Mai Thy, Minh Thảo,Bảo Quyên', 'Phim Hài', 'Phim Hài', 'Mùa Hè Rực Rỡ : Tập 1 - Về Miền Tây || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies. Mua hàng tại: https://bit.ly/mualofmaltongay', 0, 1, '2023-08-01 01:28:47.693'),
(69, 'FAPtv Cơm Nguội: Tập 290: Cú Ngã Đầu Đời', 'GalCJ-ZAd0k', 'https://img.youtube.com/vi/GalCJ-ZAd0k/maxresdefault.jpg', 2, 3, 'Trần Đức Viễn', 'Ribi Sachi, Vinh Râu, Thái Vũ, Trang Nơ, Uy Trần', 'Phim Hài', '#FAPTV #cơmnguội  #chongnanghiruscar #suachongnanghiruscar #hiruscarpostacne', 'Trải nghiệm trọn bộ Routine Hiruscar tại : Shopee: https://bit.ly/HIRUSCARxFAPTV\r\nhoặc mua ngay tại các cửa hàng, nhà thuốc Long Châu, An Khang, Pharmacity, Guardian, Watson và Medicare ', 17000, 1, '2023-08-01 01:28:47.693'),
(71, 'FAPtv Cơm Nguội Tập 289 : Cô Shipper Và Hoàng Tử', 'zimJ6o8wzAo', 'https://img.youtube.com/vi/zimJ6o8wzAo/maxresdefault.jpg', 4, 1, 'Trần Đức Viễn', 'Ribi Sachi, Vinh Râu, Thái Vũ, Trang Nơ, Uy Trần', 'Phim Hài', '#FAPTV #cơmnguội  #chongnanghiruscar #suachongnanghiruscar #serumhiruscar', 'Trải nghiệm trọn bộ Routine Hiruscar tại : Shopee: https://bit.ly/HIRUSCARxFAPTV\r\nhoặc mua ngay tại các nhà thuốc, các cửa hàng Guardian, Watson và Medicare', 0, 1, '2023-08-01 01:28:47.693'),
(72, 'FAPtv Cơm Nguội 288: Đi Học Cùng Con', '8ThM36Os_OA', 'https://img.youtube.com/vi/8ThM36Os_OA/maxresdefault.jpg', 1, 5, 'Trần Đức Viễn', ' Ribi Sachi, Vinh Râu, Thái Vũ, Trang Nơ, Uy Trần, Mai Xuân Thứ, Tuyết Nguyễn, Kim SuriLớp học diễn viên : Minh Thành, Nguyễn Hường, Susu Võ, Phú Quí, Hà Vy  ', 'Phim Hài', '#FAPTV #cơmnguội #Hiruscar #HiruscarSpotGel ', 'Trải nghiệm trọn bộ Routine Hiruscar tại : Shopee: https://shopee.vn/hiruscar_vietnam\r\nhoặc mua ngay tại các nhà thuốc, các cửa hàng Guardian, Watson và Medicare', 19999, 1, '2023-08-01 01:28:47.693'),
(75, 'FAPtv Cơm Nguội 287 : Hai Chàng Một Tình Yêu', 'rdwl9WrSYY0', 'https://img.youtube.com/vi/rdwl9WrSYY0/maxresdefault.jpg', 5, 1, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Huỳnh Phương, Ribi Sachi, Thuý Kiều, Trang Nơ, Uy Trần', 'Phim Hài', '#FAPTV #comnguoi #Cơmnguội #thaivu #vinhrau #huynhphuong #ribisachi #phimhai2023', 'Chúc cả nhà có một kỳ nghỉ lễ thật vui vẻ bên gia đình và người thân. Cùng nhau quây quần xem Cơm Nguội với những tiếng cười vui vẻ nhennnn <3', 0, 1, '2023-08-01 01:28:47.693'),
(76, 'FAPtv Cơm Nguội 280: Về Nhà Với Mẹ - Phim HÀI TẾT 2023', 'xe2AY0LnVms', 'https://img.youtube.com/vi/xe2AY0LnVms/maxresdefault.jpg', 22, 1, 'Trần Đức Viễn', 'Ribi Sachi, Vinh Râu, Thái Vũ, Huỳnh Phương, Thuý Kiều, Trang Nơ, Uy Trần', 'Phim Hài', '#FAPTV #comnguoi #Cơmnguội #thaivu #vinhrau #huynhphuong #ribisachi #phimhai2023', 'Chúc các bạn iu xem phim vui vẻ, nhớ cho chúng mình xin ý kiến nhen!!', 51000, 1, '2023-08-01 01:28:47.693'),
(83, 'FAPtv Cơm Nguội: Tập 140 - Ba Anh Yêu Mẹ Em', 'tqfzul636Ko', 'https://img.youtube.com/vi/tqfzul636Ko/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', 'Xin cảm ơn Trung Tâm Hướng Nghiệp Á Âu đã tài trợ địa điểm quay làm bánh cho ekip', 'FAPtv Cơm Nguội: Tập 140 - Ba Anh Yêu Mẹ Em\r\nBánh kem sữa tươi Rosio với bốn hương vị: Trà xanh Nhật Bản, Hạt chia Peru, Phô mai Úc và Red Velvet Hoa Kỳ. Cốt bánh mềm mịn quyện cùng lớp kem được làm từ 100% sữa tươi mang đến vị ngon khó cưỡng\r\n❤ Fanpage: https://www.facebook.com/BanhRosio/\r\n❤ Website: https://goo.gl/X7TibQ', 0, 1, '2023-08-01 01:28:47.693'),
(84, 'FAPtv Cơm Nguội: Tập 215 - Mỗi Khi Em Cười', 'D9w-5LqvJbg', 'https://img.youtube.com/vi/D9w-5LqvJbg/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', 'Xin cảm ơn Trung Tâm Hướng Nghiệp Á Âu đã tài trợ địa điểm quay làm bánh cho ekip', 'qwwdqwqdwdwdq', 0, 1, '2023-08-01 01:28:47.693'),
(87, 'FAPtv Cơm Nguội : Tập 248 - Chuyện Kiều', '2ajGlMbyc0Q', 'https://img.youtube.com/vi/2ajGlMbyc0Q/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Thái Vũ, Vinh Râu, Huỳnh Phương, Uy Trần, Ribi Sachi, Thúy Kiều, Trang Nơ, cùng với một số diễn viên khác....', 'Phim hài', '#FAPTV #Cơmnguội #Hiruscar #ChuyenKieu #TruyenKieu', 'FAPtv Cơm Nguội : Tập 248 - Chuyện Kiều\r\nHiruscar Silicone Pro đang có chương trình khuyến mãi hấp dẫn tại Lazada: https://bit.ly/lazada-hiruscar từ 20 đến 31/03. Các bạn mua ngay kẻo lỡ nhé!\r\n*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 45000, 1, '2023-08-01 01:28:47.693'),
(89, 'FAPtv Cơm Nguội: Tập 203 - Duyên Phận', 'qhUhGKVampw', 'https://img.youtube.com/vi/qhUhGKVampw/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Huỳnh Phương, Ribi, Hào Wong, Hải Lê... Cùng với các bạn diễn viên khác.', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội: Tập 203 - Duyên Phận\r\nChớp mắt sương sương phát thôi mà vỡ tan bao thứ! Thôi lỗi tại duyên phận nó vậy đành chịu...\r\n#FAPTV #Cơmnguội #Duyenphan #DuyênPhận', 0, 1, '2023-08-01 01:28:47.693'),
(90, 'FAPtv Cơm Nguội: Tập 176 - Quán Cafe Bất Ổn: Tình Đồng Chí', 'JhO59Hjc-CQ', 'https://img.youtube.com/vi/JhO59Hjc-CQ/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Huỳnh Phương, Ribi,Thúy Kiều,Hoàng Siêm, Hào Wong,... Cùng với các bạn diễn viên khác.', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội: Tập 176 -  Sự trở lại của Quán Cafe Bất Ổn: Tình Đồng Chí\r\nChỉ trong ngày 11.08, chơi Free Fire - Trúng Iphone X và nhiều quà kỷ niệm 1 năm tuổi nha. Tải game ngay: https://goo.gl/aUpz49 để chơi cùng FAPTV nhé!!!', 0, 1, '2023-08-01 01:28:47.693'),
(92, 'FAPtv Cơm Nguội: Tập 239 : Bạn Gái Tôi Là Ngôi Sao', 'kK-TOQuegas', 'https://img.youtube.com/vi/kK-TOQuegas/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Thái Vũ, Vinh Râu, Huỳnh Phương, Uy Trần, Ribi Sachi, Kim Ngân, Thúy Kiều, Mai Xuân Thứ, Tuyết Nguyễn, Huỳnh Sơn....  cùng với một số diễn viên khác....', 'Phim hài', '#FAPTV #Cơmnguội #KoreanStrawberry */// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội: Tập 239 : Bạn Gái Tôi Là Ngôi Sao\r\nDâu Tây Hàn Quốc hiện đăng có bán tại các siêu thị và cửa hàng tiện lợi, nhanh tay sở hữu ngay 1 hộp và làm quà tặng cho mùa Giáng Sinh này nhé!\r\nTrong clip chúng tôi sử dụng bài hát trong tập cơm nguội Bạn Gái Tôi Là Ngôi Sao \r\nCall Me Out - Loving Caliber', 72000, 1, '2023-08-01 01:28:47.693'),
(93, 'FAPtv Cơm Nguội: Tập 239 : Bạn Gái Tôi Là Ngôi Sao', 'ATd0zK5yRxQ', 'https://img.youtube.com/vi/ATd0zK5yRxQ/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Thái Vũ, Vinh Râu, Huỳnh Phương, Uy Trần, Ribi Sachi, Kim Ngân, Thúy Kiều, Mai Xuân Thứ, Tuyết Nguyễn, Huỳnh Sơn....  cùng với một số diễn viên khác....', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội: Tập 239 : Bạn Gái Tôi Là Ngôi Sao\r\nDâu Tây Hàn Quốc hiện đăng có bán tại các siêu thị và cửa hàng tiện lợi, nhanh tay sở hữu ngay 1 hộp và làm quà tặng cho mùa Giáng Sinh này nhé!\r\nTrong clip chúng tôi sử dụng bài hát trong tập cơm nguội Bạn Gái Tôi Là Ngôi Sao \r\nCall Me Out - Loving Caliber', 0, 1, '2023-08-01 01:28:47.693'),
(94, 'FAPtv Cơm Nguội: Tập 111 - Theo Đuổi Đam Mê', 'OivYGG7BVNI', 'https://img.youtube.com/vi/OivYGG7BVNI/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Thái Vũ, Vinh Râu, Huỳnh Phương, Uy Trần, Ribi Sachi, Kim Ngân, Thúy Kiều, Mai Xuân Thứ, Tuyết Nguyễn, Huỳnh Sơn....  cùng với một số diễn viên khác....', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội: Tập 239 : Bạn Gái Tôi Là Ngôi Sao\r\nDâu Tây Hàn Quốc hiện đăng có bán tại các siêu thị và cửa hàng tiện lợi, nhanh tay sở hữu ngay 1 hộp và làm quà tặng cho mùa Giáng Sinh này nhé!\r\nTrong clip chúng tôi sử dụng bài hát trong tập cơm nguội Bạn Gái Tôi Là Ngôi Sao \r\nCall Me Out - Loving Caliber', 0, 1, '2023-08-01 01:28:47.693'),
(95, 'Mùa Hè Rực Rỡ : Tập 6 - Lời Xin Lỗi || FAPtv Phim Tuổi Teen', '-YspL3peIRw', 'https://img.youtube.com/vi/-YspL3peIRw/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Đức Viễn, Vinh Râu,Thái Vũ, Huỳnh Phương, Nikola , Thúy Kiều, Diễm Châu, Yến Vy, Kim Thảo, Phúc Vũ, Quốc Hưng, Mai Thy, Minh Thảo, Bảo Quyên', 'Phim hài', 'Link TVC Lof Malto:      • SỮA CHUA UỐNG LOF...  ', 'Mùa Hè Rực Rỡ : Tập 6 - Lời Xin Lỗi || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies. Mua hàng tại: https://bit.ly/mualofmaltongay', 51000, 1, '2023-08-01 01:28:47.693'),
(98, 'FAPtv Cơm Nguội: Tập 111 - Theo Đuổi Đam Mê', 'MqoEVy_IcuM', 'https://img.youtube.com/vi/MqoEVy_IcuM/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', 'Xin cảm ơn Trung Tâm Hướng Nghiệp Á Âu đã tài trợ địa điểm quay làm bánh cho ekip', 'Dynasty Warriors: Unleashed – Huyền thoại vẫn mãi là huyền thoại\r\n-Tải game tại: https://i.nx.com/34B\r\n-Trang chủ:http://unleashed.nexon.com/vn \r\n-Fanpage: https://www.facebook.com/dwUNLEASHED/ ', 0, 1, '2023-08-01 01:28:47.693'),
(100, 'FAPtv Cơm Nguội: Tập 118 - Thi Rớt', '4MfSPmHQMxk', 'https://img.youtube.com/vi/4MfSPmHQMxk/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Huỳnh Phương, Ribi Sachi, Kim Suri,Quốc Trường,Gia lâm, Fap Team.', 'Phim hài', 'Vì sao Huỳnh Phương học giỏi mà thi rớt, còn Vinh và Thái học dốt lại thi.... rớt luôn???', '\"Học cao đẳng tại FPT Polytechnic\r\nĐào tạo cực chuẩn không thiếu gì\r\n2 năm 4 tháng làm được việc\r\nDoanh nghiệp chào đón, chẳng sợ chi.\"', 0, 1, '2023-08-01 01:28:47.693'),
(101, 'Tuy Hai Mà Một - Tập Full | FAPTV', '6dJBEHP8ESg', 'https://img.youtube.com/vi/6dJBEHP8ESg/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Thái Vũ, Huỳnh Phương, Vinh Râu, Uy Trần, Ribi Sachi, Mai Xuân Thứ, Kim Ngân, cùng với một số diễn viên khác....', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'Tải Free Fire ngay để nhập vai, bắn súng và chinh phục Top 1: https://freefire.onelink.me/Io8U/38a3\r\n#FAPTV #Cơmnguội #FreeFire ', 11000, 1, '2023-08-01 01:28:47.693'),
(109, 'BỐ GIÀ [FULL] - PHIM GIA ĐÌNH | TRẤN THÀNH, MÁ GIÀU, LÊ GIANG, ANH ĐỨC, TUẤN TRẦN, UYỂN ÂN', 'oA-BhGNK7qw', 'https://img.youtube.com/vi/oA-BhGNK7qw/maxresdefault.jpg', 0, 0, 'TRẤN THÀNH', 'TRẤN THÀNH, MÁ GIÀU, LÊ GIANG, ANH ĐỨC, TUẤN TRẦN, UYỂN ÂNN, LÊ QUỐC NAM, LÂM VỸ DẠ, QUỐC KHÁNH, TRÚC NHÂN, ALI HOÀNG DƯƠNG, TRANG HÝ, BÀ TÂN VLOG.', 'Tình cảm', '#bogia #tranthanh #hariwon #ngocgiau #legiang #trucnhan #huynhuyenan #lamvyda #anhduc #tuantran #tranghy  #phimchieurap #phimgiadinh', 'BỐ GIÀ là một bộ phim Web drama tình cảm gia đình, một dự án phim hài Tết 2020 của Trấn Thành. Trong phim, Trấn Thành đóng vai chính - một ông bố tính cục súc, bảo thủ nhưng rất thương con, luôn quan tâm gia đình. Phim xoay quanh đề tài thế giới giang hồ, xoáy vào chuyện giữ bản chất lương thiện hay chạy theo tiền bạc. Êkíp quay trong 11 ngày. Đạo diễn là Mr. Tô - người thực hiện các web-drama Thập tam muội, Thập tứ cô nương, Vi Cá tiền truyện... Ngoài Lê Giang, Tuấn Trần, em gái Trấn Thành cũng tham gia một vai.\r\n-------\r\nChào mừng bạn đến với Youtube chính thức được trực tiếp quản lý bởi MC Trấn Thành, những thành viên của gia đình TRAN THANH Official và METUB Network.\r\nCác bạn nhớ Subscribe, Like và Share để ủng hộ tinh thần cho Trấn Thành và nhận được những thông tin, video mới nhất về các hoạt động nghệ thuật của MC Trấn Thành  nhé.\r\nFanpage chính thức:\r\nhttps://www.facebook.com/tran.thanh.ne\r\nKênh youtube chính thức: http://metub.net/tranthanh\r\nRất cảm ơn các anh chị, các bạn đã ủng hộ chúng tôi trong suốt thời gian qua!', 25000, 1, '2023-08-01 01:28:47.693'),
(110, 'Siêu Sao Siêu Ngố Full HD - Trường Giang | Hài Tết Việt Nam Mới Nhất 2023', 'o00gSlZcwnQ', 'https://img.youtube.com/vi/o00gSlZcwnQ/maxresdefault.jpg', 0, 0, 'Trường Giang', 'Trường Giang, Sam, và cùng các diễn viên khác', 'Phim hài tết', ' #truonggiang #haitet ', 'Siêu Sao Siêu Ngố Full HD - Trường Giang | Hài Tết Việt Nam Mới Nhất 2023\r\n #truonggiang #haitet \r\nDuyên Kiếp Full Bộ : https://bit.ly/3cSDwAn\r\nĐấu Trí Full :   \r\n\r\n • Danh sách phát  \r\n', 0, 1, '2023-08-01 01:28:47.693'),
(111, 'FAPtv || Lớp Chuyên ', '1P62c7UYcx8', 'https://img.youtube.com/vi/1P62c7UYcx8/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', '#cơmnguội  #thaivu  #vinhrau  #huynhphuong  #ribisachi  #phimhocduong2022  #lopchuyen #cabiet', 'FAPtv || Lớp Chuyên \"Cá Biệt\": Tập 11 (Tập Cuối)\r\nThể loại phim: học đường, tình cảm, hài hước\r\n#FAPTV #Cơmnguội  #leadwithLOF\r\n#cơmnguội  #thaivu  #vinhrau  #huynhphuong  #ribisachi  #phimhocduong2022  #lopchuyen #cabiet\r\n-------------\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies.\r\nMua hàng tại: https://bit.ly/mualofmaltongay', 0, 1, '2023-08-02 01:28:47.693'),
(112, 'FAPtv Cơm Nguội: Tập 164 - Trại Hè Cuồng Nhiệt Phần 2', 'z3v4zgUp8ao', 'https://img.youtube.com/vi/z3v4zgUp8ao/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn, Vinh Râu', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', '*/// Nếu trong khi xem phim có xuất hiện quảng cáo, hãy xem hoặc click quảng cáo để ủng hộ chúng tôi ///**', 'FAPtv Cơm Nguội - TRẠI HÈ CUỒNG NHIỆT phần 2 tiết lộ nhiều mẫu thuẫn của nhóm, và đỉnh điểm là sự chia rẽ khiến cho chuyến đi có thể bị dừng lại. Chuyện gì đã xảy ra nhỉ? Xem phim hay nhận quà liền tay từ Sunplay: http://bit.ly/SPYTFTV1 Đón xem Phần 3 vào ngày: 25/05/2018', 13000, 1, '2023-08-02 01:28:47.693'),
(114, 'TĂNG PHÚC |\"SÀI GÒN YẾU ĐUỐI BIẾT DỰA VÀO AI?\"(Huỳnh Quốc Huy) | Live in THE ROOFTOP SHOW 25.07.2020', 'gCMUPGC7rQc', 'https://img.youtube.com/vi/gCMUPGC7rQc/maxresdefault.jpg', 0, 0, 'NHẬT NGUYỄN', 'FAPtv Cơm Nguội: Tập 176 - Quán Cafe Bất Ổn: Tình Đồng Chí', 'Nhạc', 'Xin cảm ơn Trung Tâm Hướng Nghiệp Á Âu đã tài trợ địa điểm quay làm bánh cho ekip', '▶ More information about Tăng Phúc:   ♫ Youtube: http://popsww.com/tangphuc ♫ Instagram: https://www.instagram.com/tang._.phuc/ ♫ Facebook: https://www.facebook.com/tangphucoffi... ♫ Fanpage: https://www.facebook.com/tangphucoffi...', 25000, 0, '2023-08-04 01:28:47.693'),
(115, 'FAPtv Cơm Nguội: Tập 204 - Người Cha Đãng Trí', 'RPnIq_59dJc', 'https://img.youtube.com/vi/RPnIq_59dJc/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'FAPtv Cơm Nguội: Tập 176 - Quán Cafe Bất Ổn: Tình Đồng Chí', 'Phim hài', 'Xin cảm ơn Trung Tâm Hướng Nghiệp Á Âu đã tài trợ địa điểm quay làm bánh cho ekip', 'FAPtv Cơm Nguội: Tập 204 - Người Cha Đãng Trí \r\nFPT Play: Xem phim và truyền hình trực tuyến không giới hạn\r\n★ Website: https://go.onelink.me/1862450885/FPTP...\r\n★ FPT PLAY Box: https://fptplay.tv\r\n#FAPTV, #Cơmnguội, #FPTPlay', 12000, 0, '2023-08-04 01:28:47.693'),
(116, 'FAPtv Cơm Nguội: Tập 132 - Chuyện Nghề Diễn', 'tAyqv7qX1BA', 'https://img.youtube.com/vi/tAyqv7qX1BA/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn, Vinh Râu', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', '🎉🎉Đăng ký POPS Kids Learn để tham gia các khóa học online tương tác với giảng viên ngay nhé 👉 https://popskids.onelink.me/X36W/POPS...', 'Vì lý do bản quyền nên Tập FAPtv Cơm Nguội cũ sẽ gỡ xuống, chúng tôi xin upload lại tập này hôm nay.\r\nFAPtv Cơm Nguội: Tập 132 - Chuyện Nghề Diễn\r\nMuốn trị hói đầu và đẩy nhanh tiến trình tái tạo, ngăn ngừa việc rụng tóc? Chọn Maxxhair như Vinh Râu và Thái Vũ trong clip này ngay:  http://bit.ly/2zuYFYZ', 10000, 0, '2023-08-04 02:58:06.603'),
(117, 'FAPtv Cơm Nguội 279: Xóm Nước Đen', 'hMRoaEuTnoM', 'https://img.youtube.com/vi/hMRoaEuTnoM/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', 'FAPtv Cơm Nguội: Tập 176 - Quán Cafe Bất Ổn: Tình Đồng Chí', 'FAPtv Cơm Nguội 279: Xóm Nước Đen', 20000, 1, '2023-08-05 02:44:19.413'),
(118, 'Mùa Hè Rực Rỡ : Tập 7 - Si Tình || FAPtv Phim Tuổi Teen', 'HIWRgpNSzcw', 'https://img.youtube.com/vi/HIWRgpNSzcw/maxresdefault.jpg', 0, 0, 'Trần Đức Viễn, Vinh Râu', 'Vinh Râu, Thái Vũ, Ribi Sachi, Thúy Kiều, Kim Suri,  Fap Team.', 'Phim hài', '#FAPTV #sitình #phimhay  #phimtinhcam #muaherucro  #phimhai #leadwithlove  #lofmalto  ', 'Mùa Hè Rực Rỡ : Tập 7 - Si Tình || FAPtv Phim Tuổi Teen\r\nPhim được phát sóng vào 19h tối thứ 7 mỗi tuần, mời các bạn đón xem!\r\nSữa Lúa Mạch Sôcôla Lof Malto - Lead with Lof - Năng lượng cho GenZ, mua đi chờ chi mấy homies. Mua hàng tại: https://bit.ly/mualofmaltongay\r\nLink TVC Lof Malto:   \r\n\r\n • SỮA CHUA UỐNG LOF MALTO - ƯNG CÁI BỤN...  ', 32000, 1, '2023-08-05 22:42:32.133');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `comment`
--
ALTER TABLE `comment`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK__comment__userId__7F2BE32F` (`userId`),
  ADD KEY `FK__comment__videoId__00200768` (`videoId`);

--
-- Chỉ mục cho bảng `history`
--
ALTER TABLE `history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK__history__userId__2E1BDC42` (`userId`),
  ADD KEY `FK__history__videoId__2F10007B` (`videoId`);

--
-- Chỉ mục cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_Hoadon_User` (`userId`),
  ADD KEY `FK_Hoadon_Video` (`videoId`);

--
-- Chỉ mục cho bảng `rating`
--
ALTER TABLE `rating`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK__rating__userId__73BA3083` (`userId`),
  ADD KEY `FK__rating__videoId__74AE54BC` (`videoId`);

--
-- Chỉ mục cho bảng `share`
--
ALTER TABLE `share`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK__share__userId__33D4B598` (`userId`),
  ADD KEY `FK__share__videoId__34C8D9D1` (`videoId`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `video`
--
ALTER TABLE `video`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UQ__video__7FF10F055E7CC556` (`href`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `comment`
--
ALTER TABLE `comment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT cho bảng `history`
--
ALTER TABLE `history`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=217;

--
-- AUTO_INCREMENT cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT cho bảng `rating`
--
ALTER TABLE `rating`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT cho bảng `share`
--
ALTER TABLE `share`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT cho bảng `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT cho bảng `video`
--
ALTER TABLE `video`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=119;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `comment`
--
ALTER TABLE `comment`
  ADD CONSTRAINT `FK__comment__userId__7F2BE32F` FOREIGN KEY (`userId`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK__comment__videoId__00200768` FOREIGN KEY (`videoId`) REFERENCES `video` (`id`);

--
-- Các ràng buộc cho bảng `history`
--
ALTER TABLE `history`
  ADD CONSTRAINT `FK__history__userId__2E1BDC42` FOREIGN KEY (`userId`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK__history__videoId__2F10007B` FOREIGN KEY (`videoId`) REFERENCES `video` (`id`);

--
-- Các ràng buộc cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `FK_Hoadon_User` FOREIGN KEY (`userId`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK_Hoadon_Video` FOREIGN KEY (`videoId`) REFERENCES `video` (`id`);

--
-- Các ràng buộc cho bảng `rating`
--
ALTER TABLE `rating`
  ADD CONSTRAINT `FK__rating__userId__73BA3083` FOREIGN KEY (`userId`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK__rating__videoId__74AE54BC` FOREIGN KEY (`videoId`) REFERENCES `video` (`id`);

--
-- Các ràng buộc cho bảng `share`
--
ALTER TABLE `share`
  ADD CONSTRAINT `FK__share__userId__33D4B598` FOREIGN KEY (`userId`) REFERENCES `user` (`id`),
  ADD CONSTRAINT `FK__share__videoId__34C8D9D1` FOREIGN KEY (`videoId`) REFERENCES `video` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
