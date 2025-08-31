-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 24, 2024 at 05:48 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `instrumentstore`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `productName` varchar(100) NOT NULL,
  `productPrice` decimal(10,0) NOT NULL,
  `productImage` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cart`
--

INSERT INTO `cart` (`id`, `userId`, `productId`, `qty`, `productName`, `productPrice`, `productImage`) VALUES
(65, 1, 140, 1, 'Kalimba 21 Phím Hluru KY21-BlackWalnut', 800000, '014d062686.png'),
(66, 1, 3, 1, 'Kawai ND-21', 85000000, '8d2e8819d7.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `status`) VALUES
(2, 'Piano', 1),
(4, 'Guitar', 1),
(5, 'Organ', 1),
(6, 'Kalimba', 1),
(7, 'Sáo', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'bob', 'kh@gmail.com', 'lô', '2024-11-22 14:45:50'),
(2, 'tài xỉu', 'taixiu@gmail.com', 'ụ ụ ọe ọe', '2024-11-23 14:35:18');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `userId` int(11) NOT NULL,
  `createdDate` date NOT NULL,
  `receivedDate` date DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `userId`, `createdDate`, `receivedDate`, `status`) VALUES
(39, 31, '2021-12-07', '2021-12-07', 'Complete'),
(41, 1, '2024-11-20', '2024-11-23', 'Canceled'),
(42, 1, '2024-11-22', NULL, 'Canceled'),
(43, 1, '2024-11-23', NULL, 'Canceled');

-- --------------------------------------------------------

--
-- Table structure for table `order_details`
--

CREATE TABLE `order_details` (
  `id` int(11) NOT NULL,
  `orderId` int(11) NOT NULL,
  `productId` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `productPrice` decimal(10,0) NOT NULL,
  `productName` varchar(100) NOT NULL,
  `productImage` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_details`
--

INSERT INTO `order_details` (`id`, `orderId`, `productId`, `qty`, `productPrice`, `productName`, `productImage`) VALUES
(36, 39, 7, 2, 3190000, 'GUITAR YAMAHA CX40', 'd3ac08c33e.jpg'),
(37, 39, 4, 1, 749000000, 'Boston GP-156', 'a30bcd79d7.jpg'),
(38, 39, 8, 3, 19000000, 'Taylor 114E', 'cb50eef0d8.jpg'),
(39, 39, 9, 4, 4200000, 'Takamine D2D', '758ded2800.jpg'),
(41, 41, 3, 2, 85000000, 'Kawai ND-21', '8d2e8819d7.jpg'),
(42, 42, 6, 1, 230000000, 'Essex EUP-123EA1', '4c301f519e.jpg'),
(43, 42, 3, 2, 85000000, 'Kawai ND-21', '8d2e8819d7.jpg'),
(44, 43, 3, 3, 85000000, 'Kawai ND-21', '8d2e8819d7.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `originalPrice` decimal(10,0) NOT NULL,
  `promotionPrice` decimal(10,0) NOT NULL,
  `image` varchar(50) NOT NULL,
  `createdBy` int(11) NOT NULL,
  `createdDate` date NOT NULL,
  `cateId` int(11) NOT NULL,
  `qty` int(11) NOT NULL,
  `des` varchar(1000) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `soldCount` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `originalPrice`, `promotionPrice`, `image`, `createdBy`, `createdDate`, `cateId`, `qty`, `des`, `status`, `soldCount`) VALUES
(2, 'Kohler & Campbell KIG50D', 233000000, 220000000, '95548b09b3.jpg', 1, '0000-00-00', 2, 96, 'Với kích thước linh hoạt, giúp người chơi dễ dàng bố trí phù hợp cho mọi không gian. Giờ đây, người chơi sẽ không còn lo ngại với diện tích không gian chật hẹp. Từ phòng khách, sảnh nhà hàng, khách sạn,.. hay bất cứ đâu Kohler & Campbell KiG50D sẽ góp phần làm nổi bật không gian thêm phần sang trọng.', 1, 4),
(3, 'Kawai ND-21', 90500000, 85000000, '8d2e8819d7.jpg', 1, '0000-00-00', 2, 2, 'Đàn Piano Kawai ND-21 hiện thân cho vẻ đẹp của một cây Piano Acoustic ở phân khúc giá rẻ. Khoác bên ngoài vẻ đẹp sang trọng của một cây đàn upright piano.', 1, 8),
(4, 'Boston GP-156', 749000000, 749000000, 'a30bcd79d7.jpg', 1, '0000-00-00', 2, 19, 'Đàn piano Boston là một thương hiệu con của hãng Piano lừng danh Steinway & Sons, mang cùng một tiêu chuẩn xuất sắc của tất cả các công cụ được thiết kế bởi hãng này. GP-156 PE được thừa hưởng những thiết kế ưu việt của thương hiệu Steinway, mang âm sắc cổ điện với thiết kế tinh tế, đẹp và hiện đại.', 1, 1),
(5, 'Kohler & Campbell J310B', 98000000, 90000000, '109cc07e03.jpg', 1, '0000-00-00', 2, 8, 'Công ty Công nghiệp Kohler & Campbell, Inc đã được thành lập vào năm 1896 tại New York bởi 2 nhà đồng thời sáng lập là Charles Kohler và John Campbell. Campbell là một thợ máy đã phát minh ra một số máy chế biến gỗ và sắt và sau đó đã áp dụng vào việc chế tạo đàn piano.', 1, 2),
(6, 'Essex EUP-123EA1', 230000000, 230000000, '4c301f519e.jpg', 1, '0000-00-00', 2, 5, 'Piano Essex EUP-123E nổi bật với phong cách cổ điển, sang trọng. Cây đàn được thiết kế bởi thương hiệu Steinway & Sons, phối hợp với nhà thiết kế đồ nội thất nổi tiếng William Faber tạo nên sự đẳng cấp, tinh tế của cây đàn.aah', 1, 5),
(7, 'GUITAR YAMAHA CX40', 3190000, 3190000, 'd3ac08c33e.jpg', 1, '2021-12-07', 4, 8, 'Đàn Classic Guitar Yamaha CX40', 1, 2),
(8, 'Taylor 114E', 19000000, 19000000, 'cb50eef0d8.jpg', 1, '2021-12-07', 4, 7, 'Đàn guitar Taylor 114E là một dòng sản phẩm acoustic thuộc dòng series 1 của taylor với thiết kế độc đáo đó chính là khớp nối cần đàn và sử dụng gỗ sitka spruce tạo âm thanh vô cùng trong trẻo, sống động, giúp người chơi có thể cảm nhận được tốt hơn và đây cũng là ưu điểm nổi bật tạo lên sự thành công cho thương hiệu Taylor.', 1, 3),
(9, 'Takamine D2D', 4200000, 4200000, '758ded2800.jpg', 1, '2021-12-07', 4, 6, 'Đàn guitar Takamine D2D là sản phẩm nổi bật của thương hiệu Takamine Nhật Bản và được rất nhiều tín đồ săn đón trong thời gian gần đây. Không những mang đến một thiết kế dáng đàn đẹp mắt, vừa vặn với mọi dáng người mà âm thanh tuyệt vời mà bạn không thể chê vào đâu được.', 1, 4),
(10, 'Takamine ED2DCNAT', 6350000, 6200000, '1dfd0eec5c.jpg', 1, '2021-12-07', 4, 10, 'Đàn guitar Takamine ED2DCNAT là một sản phẩm được thiết kế hoàn hảo đến từng chi tiết với mặt đàn được làm từ gỗ Spruce, mặt sau và hông đàn được làm từ gỗ Mahogany, cùng hệ thống điện tử khuếch đại âm thanh để truyền tải âm thanh đến cho người nghe một cách rõ ràng và chân thật nhất.\r\n\r\nChắc hẳn, đây chính là cây đàn guitar tuyệt vời dành riên cho bạn, bất kể bạn là người mới học hay là người chơi đàn guitar có nhiều kinh nghiệm.', 1, 0),
(11, 'TAYLOR 150E 12 String', 21100000, 21100000, '9bc38b3364.jpg', 1, '2021-12-07', 4, 10, 'Đàn Guitar Taylor 150E 12 String là cây đàn acoustic sở hữu 12 dây đàn đã tạo ra âm thanh tốt, chuẩn xác, thiết kế độc đáo, tinh tế cùng với việc cân bằng ánh sáng octave sắc nét đã tạo ra tông màu tươi sáng, tốt và rõ ràng. Đây chắc hẳn là những tính năng nổi bật đã tạo nên sự khác biệt trong các loại đàn khác.', 1, 0),
(12, 'TAYLOR 214CE DLX', 34700000, 34700000, 'e235fe0bc6.jpg', 1, '2021-12-07', 4, 10, 'Đàn guitar Taylor 214CE DLX sở hữu thiết kế độc đáo với đường nét trên cơ thể mượt mà mang đến âm thanh trung thực, giai điệu rõ ràng và sử dụng chất liệu gỗ rosewood đem lại giai điệu tuyệt vời trong một loại nhạc cụ tuyệt đẹp.', 1, 0),
(13, 'Roland BK-9', 31000000, 31000000, 'bf843e62a9.jpg', 1, '2021-12-07', 5, 20, 'Đàn organ Roland BK-9 là công cụ hàng đầu mới trong loạt dòng BK nổi tiếng, mang lại âm thanh giật gân, nhịp điệu hàng đầu, và một lựa chọn đáng kinh ngạc của các tính năng cao cấp. Bạn có một thế giới âm nhạc dưới sự kiểm soát của ngón tay, với một lựa chọn âm thanh tuyệt vời - bao gồm âm thanh SuperNATURAL nổi tiếng của Roland - và một loạt các giai điệu đệm hoàn toàn remastered trong gần như mọi thể loại âm nhạc, từ cổ điển đến hiện đại.', 1, 0),
(14, 'Roland E-A7', 29000000, 29000000, 'd1a3f61f87.jpg', 1, '2021-12-07', 5, 15, 'Đàn organ Roland E-A7 là cây đàn cao cấp dùng để biểu diễn hoặc đi show với hơn 1.500 âm sắc nhạc cụ đến từ khắp nơi trên thế giới, 156 nút chuyên dụng để truy cập tức thì vào chức năng cho hiệu suất trình diễn mạnh mẽ.', 1, 0),
(15, 'Roland FA-06', 29500000, 29500000, '8f40bd6405.jpg', 1, '2021-12-07', 5, 10, 'Đàn organ Roland FA-06 là một sản phẩm cao cấp đến từ Roland với âm thanh tốt và nhiều tính năng hấp dẫn hỗ trợ người sử dụng để trình diễn trên sân khấu một cách xuất sắc nhất. Ngoài ra với thiết kế nhỏ gọn nên dễ dàng mang đi di chuyển để biểu diễn mà không lo cồng kềnh hư hỏng.', 1, 0),
(16, 'Roland FA-08', 44300000, 44300000, 'a12f8914dc.jpg', 1, '2021-12-07', 5, 10, 'Đàn organ Roland FA-08 sở hữu đầy đủ chức năng của một Music Workstation với thiết kế chắc chắn, tính linh hoat cao cùng với hiệu ứng Studio chất lượng cao, điều khiển thời gian thực, hỗ trợ chức năng Sampling và phát lại âm thanh ngay lập tức từ 16 mặt pad có trang bị đèn tín hiệu.', 1, 0),
(17, 'Roland AXSYNTH', 25100000, 25100000, '422b3a5da2.jpg', 1, '2021-12-07', 5, 20, 'Đàn organ Roland AXSYNTH mang một phong cách mới của Roland, với việc sử dụng âm thanh mạnh mẽ, phong cách solo mới nhất của Roland và có thể đeo lên vai thực hiện phần trình diễn được hiệu quả hơn trên sân khấu.', 1, 0),
(18, 'Roland GAIA SH-01', 14300000, 14300000, 'c43d221a7b.jpg', 1, '2021-12-07', 5, 5, 'Đàn organ Roland GAIA SH-01 cung cấp cho bạn một tấn hiệu ứng (reverb, biến dạng, lông tơ, tai nạn bit, flanger, phaser, pitch shifter, tăng thấp và trì hoãn) để khám phá âm những giới hạn âm thanh tuyệt vời, với những nút tính năng điều chỉnh dễ dàng mang lại sự sáng tạo vô biên của người chơi khi sử dụng cây đàn organ này.', 1, 0),
(19, 'Yamaha P-45', 11000000, 10000000, 'b3adcf0989.png', 1, '2024-11-13', 2, 100, 'Piano điện với 88 phím, phù hợp cho người mới học.', 1, 0),
(20, 'Casio Privia PX-160', 9700000, 9500000, 'ed329561ce.png', 1, '2024-11-13', 2, 100, 'Piano điện gọn nhẹ, âm thanh trung thực.', 1, 0),
(21, 'Roland FP-30X', 15000000, 14500000, '59edf98fbb.png', 1, '2024-11-13', 2, 100, 'Piano điện cao cấp, cảm giác phím giống piano cơ.', 1, 0),
(22, 'Kawai ES110', 15000000, 14000000, 'fb57790c06.png', 1, '2024-11-13', 2, 100, 'Piano điện có thiết kế mỏng nhẹ, thích hợp cho biểu diễn.', 1, 0),
(23, 'Yamaha YDP-144 Arius', 17300000, 17000000, 'ccc30144b5.png', 1, '2024-11-13', 2, 1000, 'Piano điện gia đình, có âm thanh chất lượng cao.', 1, 0),
(24, 'Korg B2SP', 15000000, 14500000, 'ae92f75f7b.png', 1, '2024-11-13', 2, 100, 'Piano điện với âm thanh sống động, bao gồm chân đế và pedal.', 1, 0),
(25, 'Fender CD-60S', 6000000, 5800000, '703efc3242.jpg', 1, '2024-11-13', 4, 100, 'Guitar acoustic, thiết kế đơn giản, phù hợp cho người mới học.', 1, 0),
(26, 'yamaha f310', 3200000, 3000000, '975df76710.jpg', 1, '2024-11-13', 4, 100, 'Guitar acoustic có âm thanh hay, giá cả phải chăng.', 1, 0),
(27, 'Ibanez GRX20', 5000000, 4500000, '1742d6e5ce.png', 1, '2024-11-13', 4, 100, 'Guitar điện với thiết kế mạnh mẽ, dành cho nhạc rock.', 1, 0),
(28, 'Gibson Les Paul Standard', 5000000, 4500000, 'cd4c432dca.png', 1, '2024-11-13', 4, 100, 'Guitar điện cao cấp, âm thanh mạnh mẽ và đặc trưng.', 1, 0),
(29, 'Taylor GS Mini', 12000000, 11200000, '6b5078988e.png', 1, '2024-11-13', 4, 100, 'Guitar acoustic mini, dễ mang theo và âm thanh hay', 1, 0),
(30, 'Epiphone DR-100', 3000000, 2700000, 'a0f1231566.png', 1, '2024-11-13', 4, 100, 'Guitar acoustic với âm thanh ấm, phù hợp cho người mới', 1, 0),
(31, 'Yamaha PSR-E373', 4500000, 4300000, '8315e160ba.png', 1, '2024-11-13', 5, 100, 'Organ điện tử với nhiều âm thanh và tính năng học tập.', 1, 0),
(32, 'Casio CTK-3500', 4300000, 4000000, '26f68cdf61.png', 1, '2024-11-13', 5, 100, 'Organ dễ sử dụng, phù hợp cho trẻ em và người mới học.', 1, 0),
(33, 'Roland E-X20', 6500000, 6400000, 'f278dbfcf1.png', 1, '2024-11-13', 5, 100, 'Organ với nhiều âm sắc và tính năng để biểu diễn.', 1, 0),
(34, 'Korg EK-50', 10000000, 9800000, 'a25414baea.png', 1, '2024-11-13', 5, 100, 'Organ có âm thanh phong phú, phù hợp cho người bán chuyên.', 1, 0),
(35, 'Yamaha YPT-270', 10000000, 9900000, 'bf66174194.png', 1, '2024-11-13', 5, 100, ' Organ dành cho người mới học, có nhiều chế độ chơi.', 1, 0),
(36, 'Casio WK-6600', 9000000, 8700000, '8996cc3566.png', 1, '2024-11-13', 5, 100, 'Organ với nhiều tính năng ghi âm và âm sắc đa dạng.', 1, 0),
(132, 'DIZI DONGXUEHUA 8881', 2000000, 1800000, 'a11cdb6318.png', 1, '2024-11-23', 7, 1000, '- Dong Xue Hua 8881 - Sáo Dizi Cao Cấp\r\n\r\n- Dong Xue Hua (Đổng Tuyết Hoa) là nghệ nhânchế tác sáo nổi tiếng  hàng đầu Trung Hoa, Dong Xue Hua được các nghệ sỹ tại nhạc viện Thượng Hải, Bắc Kinh sử dùng nhiều trong giảng dạy và biểu diễn.\r\n\r\n- 8881 là dòng sáo cao cấp phân khúc giá rẻ trong dòng 888 thường xuyên được sử dụng trong giảng dạy cũng như biểu diễn tại nhạc viện.\r\n\r\n- Dong Xue Hua trở thành hãng sản xuất nhạc cụ hơi nổi tiếng hàng đầu TQ từ những năm đầu thập niên 90, có thể nói về sáo Dizi hiện tại DXH có doanh số đứng số 1 tại Trung Quốc đại lục.\r\n\r\n- Nghệ sỹ trẻ Dong Min và nhiều nghệ sỹ nổi tiếng cũng thường xuyên sử dụng sáo của Dong Xue Hua\r\n\r\n- Giờ đây việc sở hữu những cây sáo Dizi chuyên nghiệp không còn khó khăn nữa, Sáo Trúc Cao Định tự hào là một trong những shop sáo đầu tiên phân phối chính hãng các sản phẩm sáo Dizi chuyên nghiệp về Việt Nam', 1, 0),
(133, 'DIZI DONGXUEHUA  8882', 2200000, 2000000, '3c6d1748d3.png', 1, '2024-11-23', 7, 1000, 'Dong Xuehua 8882 - Sáo Dizi Cao Cấp \r\n\r\n- Dong Xuehua là hãng sản xuất sáo Dizi hàng đầu Trung Hoa, được các nghệ sỹ chuyên dùng biểu diễn tại các dàn nhạc lớn, những ca khúc khó nhất.\r\n\r\nLingsheng Dong Xue Hua 8882 là dòng sáo phổ thông trong giảng dạy của nhạc viện Trung Hoa, Dong Xue Hua được các nghệ sỹ tại nhạc viện Thượng Hải và Bắc Kinh tin dùng\r\n\r\n- Sáo Dizi DXH 8882 là dòng sáo cao cấp phân khúc giá tầm trung.\r\n\r\n- Giờ đây việc sở hữu những cây sáo Dizi chuyên nghiệp không còn khó khăn như trước, Sáo Trúc Cao Định tự hào là một trong những shop sáo đầu tiên phân phối chính hãng các sản phẩm Dizi chuyên nghiệp về Việt Nam', 1, 0),
(134, 'DIZI DONGXUEHUA  8883', 3200000, 3000000, '9d78144377.png', 1, '2024-11-23', 7, 1000, '- Sáo Dizi Dong Xue Hua 8883\r\n\r\n- Dong Xue Hua là hãng sản xuất tiêu sáo nổi tiếng bậc nhất Trung Hoa\r\n\r\n- Lingsheng Dong Xue Hua 8883 là dòng sáo phổ biến nhất trong các nhạc viện hàng đầu Trung Hoa, Dong Xue Hua được các nghệ sỹ tại nhạc viện Thượng Hải và nhiều nghệ sỹ nổi tiếng tin dùng\r\n\r\n- 8883 là dòng sáo cao cấp phân khúc tầm trung, đứng sau dòng 8885 và 8886, 8886s.\r\n\r\n- Nghệ sỹ trẻ Dong Min cũng thường xuyên sử dụng (8883, 8885)\r\n\r\n- Giờ đây việc sở hữu những cây sáo Dizi chuyên nghiệp không còn khó khăn nữa, Sáo Trúc Cao Định tự hào là một trong những shop sáo đầu tiên phân phối chính hãng các sản phẩm Dizi chuyên nghiệp về Việt Nam', 1, 0),
(135, 'DIZI DONGXUEHUA  8885', 5000000, 5000000, '5df10defe1.png', 1, '2024-11-23', 7, 1000, '- Dong Xue Hua là hãng sản xuất tiêu sáo nổi tiếng bậc nhất Trung Hoa\r\n\r\n- DongXuehua 8885 là dòng sáo phổ biến trong các nhạc viện hàng đầu Trung Hoa (Nhạc viện Bắc Kinh, nhạc viện Thượng Hải)  Dong Xue Hua được các nghệ sỹ tại nhạc viện nhiều nghệ sỹ nổi tiếng tin dùng\r\n\r\n- 8885 là dòng  phân khúc tầm cao cấp, đứng sau dòng8886 và 8886s.\r\n\r\n- Nghệ sỹ trẻ Dong Min cũng thường xuyên sử dụng (8883, 8885)\r\n\r\n- Giờ đây việc sở hữu những cây sáo Dizi chuyên nghiệp không còn khó khăn nữa, Sáo Trúc Cao Định tự hào là một trong những shop sáo đầu tiên phân phối chính hãng các sản phẩm Dizi chuyên nghiệp về Việt Nam', 1, 0),
(136, 'DIZI DONGXUEHUA  8886', 8299999, 7999999, '2a9fb4264b.png', 1, '2024-11-23', 7, 1000, '- Dong Xue Hua là hãng sản xuất tiêu sáo nổi tiếng nhất Trung Hoa\r\n- Dong Xue hua 8886 là dòng sáo phổ biến trong các nhạc viện hàng đầu Trung Hoa (Nhạc viện Bắc Kinh, nhạc viện Thượng Hải)  Dong Xue Hua được các nghệ sỹ tại nhạc viện nhiều nghệ sỹ nổi tiếng tin dùng\r\n- 8886 là dòng phân khúc tầm cao cấp nhất mã 888 của Dong Xue Hua\r\n- Nghệ sỹ trẻ Dong Min, Xue Lei cũng thường xuyên sử dụng (8883, 8885, 8886)\r\n- Giờ đây việc sở hữu những cây sáo Dizi chuyên nghiệp không còn khó khăn nữa, Sáo Trúc Cao Định tự hào là một trong những shop sáo đầu tiên phân phối chính hãng các sản phẩm Dizi chuyên nghiệp về Việt Nam', 1, 0),
(137, 'DIZI Trần Tình Lệnh', 2000000, 1980000, '786377ebe8.png', 1, '2024-11-23', 7, 10000, ' Sáo Dizi Trần Tình phiên bản giống bản gốc, được nhà sản xuất lấy ý tưởng tự bộ phim Trần tình lệnh cực kỳ hot. \r\n\r\n- Sản phẩm là hàng cao cấp, sản xuất từ trúc tím (Zizhu) sẵn sàng test âm khi khách có nhu cầu\r\n\r\n- Tặng đầy đủ bộ phụ kiện: \r\n\r\n+ Túi da cao cấp\r\n\r\n+ túi nhung\r\n\r\n+ dây treo Trần Tình\r\n\r\n+ ốp bảo vệ màng rung\r\n\r\n+ adao dán màng và màng rung cao cấp.\r\n\r\n- Hiện tại sáo có tone D (La trầm) và F (Đô)\r\n\r\n- Trên thị trường đã bắt đầu xuất hiện một số shop lấy hình gốc của hãng nhưng lại tự sản xuất dẫn đến chất lượng rất kém, đã có khách bảo hành tại shop nhưng sau đó phát hiện mua phải kém chất lượng bên ngoài nên các bạn cần cực kỳ lưu ý giúp shop nhé, shop mình là Sáo Trúc Cao Định, cửa hàng số 1 tại VN về các loại sáo Dizi, kênh YouTube: Sáo Trúc Cao Định\r\n\r\n- Để tránh trường hợp mua nhầm hàng các bạn nên inbox hoặc liên hệ anh Cao Định', 1, 0),
(138, 'DIZI chuyên nghiệp', 2000000, 1800000, 'ec9059681b.png', 1, '2024-11-23', 7, 1000, 'Sáo DIZI chuyên dùng cho biểu diễn chuyên nghiệp', 1, 0),
(139, 'DIZI LINGYIN TT02', 800000, 690000, '2ec13ec7d6.png', 1, '2024-11-23', 7, 100, '- Sản phẩm được chế tác bởi thương hiện Ling Yin Min Yue\r\n- Chất liệu trúc tím quý hiếm với bàn tay của các nghệ nhân sáo Dizi làm nên một tác phẩm tốt với giá thành hợp lý.\r\n- Sản phẩm mộc mạc không quấn cước, không logo, không bọc sừng, đơn giản tất cả các chi tiết\r\n- Tặng kèm bộ phụ kiện của hãng gồm: Sách hướng dẫn, catalog LingYin, dây treo liên hoa, a dao, màng rung cao cấp, túi nhung và ốp bảo vệ màng rung.', 1, 0),
(140, 'Kalimba 21 Phím Hluru KY21-BlackWalnut', 800000, 800000, '014d062686.png', 1, '2024-11-23', 6, 1000, 'Đàn Kalimba 21 Phím Hluru KY21-BlackWalnut Kèm hộp chống sốc - Chính hãng phân phối bởi Tiến Mạnh Music KY21\r\n\r\n- Số phím: 21\r\n\r\n- Chất liệu: Gỗ Walnut\r\n\r\n- Phím đàn sử dụng công thức độc quyền của Hluru với các phím được dập sẵn nốt lên phím, được mạ bảo vệ chống gỉ, do đó tạo âm thanh rất trong, vang và sáng, không rè hay tịt phím.\r\n\r\n- Sử dụng gỗ tự nhiên không sơn thân thiện với môi trường, màu sắc trang nhã, kết cấu đẹp.', 1, 0),
(141, 'Kalimba W-17K gỗ KOA', 600000, 580000, '66d5d347c9.jpg', 1, '2024-11-24', 6, 1000, 'Mô tả: Đàn Kalimba 17 phím được làm từ gỗ KOA nguyên tấm, mang đến âm thanh trong trẻo và ấm áp. Sản phẩm phù hợp cho cả người mới bắt đầu và những người chơi có kinh nghiệm.', 1, 0),
(142, 'Kalimba W-17M gỗ Mahogany', 560000, 550000, '16a6929011.jpg', 1, '2024-11-24', 6, 100, 'Sử dụng gỗ Mahogany nguyên tấm, đàn Kalimba này cho âm thanh ấm áp và vang vọng. Thiết kế tinh tế, dễ chơi, phù hợp cho mọi lứa tuổi. \r\n', 1, 0),
(143, 'Kalimba RABI RB08', 450000, 450000, 'a34a94a67e.jpg', 1, '2024-11-24', 6, 100, 'Mô tả: Đàn Kalimba trong suốt với thiết kế hiện đại, được làm từ chất liệu gỗ Mahogany bền đẹp. Phù hợp cho người mới bắt đầu và những người yêu thích sự mới lạ.', 1, 0),
(144, 'Kalimba Hoke 17 phím hình đẹp', 500000, 500000, 'd2ff450304.jpg', 1, '2024-11-24', 6, 100, 'Mô tả: Đàn Kalimba 17 phím với thiết kế hình ảnh độc đáo, mỗi sản phẩm là một tác phẩm nghệ thuật. Chất lượng âm thanh tốt, phù hợp cho người chơi ở mọi trình độ.', 1, 0),
(145, 'Kalimba Yael 17 phím', 400000, 400000, 'c5f69ffc95.jpg', 1, '2024-11-24', 6, 1000, 'Mô tả: Đàn Kalimba 17 phím với thiết kế đơn giản, dễ chơi, phù hợp cho người mới bắt đầu. Chất liệu gỗ nguyên tấm, âm thanh trong trẻo.', 1, 0),
(146, 'Kalimba Walter 17 phím', 820000, 800000, '9f29bb719f.jpg', 1, '2024-11-24', 6, 1000, 'Mô tả: Đàn Kalimba 17 phím với thiết kế chắc chắn, âm thanh rõ ràng và dễ chơi. Phù hợp cho người mới bắt đầu và những người yêu thích sự đơn giản.', 1, 0),
(147, 'Kalimba Ling Ting 17 phím', 1000000, 1000000, '7962f19adf.jpg', 1, '2024-11-24', 6, 1000, 'Mô tả: Đàn Kalimba với thiết kế độc đáo, chất liệu gỗ cao cấp, âm thanh trong trẻo và vang vọng. Phù hợp cho người chơi ở mọi trình độ.', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `name`) VALUES
(1, 'Admin'),
(2, 'Normal');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) CHARACTER SET armscii8 COLLATE armscii8_general_ci NOT NULL,
  `fullname` varchar(255) NOT NULL,
  `dob` date NOT NULL,
  `password` varchar(255) NOT NULL,
  `role_id` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL,
  `address` varchar(500) NOT NULL,
  `isConfirmed` tinyint(4) NOT NULL DEFAULT 0,
  `captcha` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `phone`, `fullname`, `dob`, `password`, `role_id`, `status`, `address`, `isConfirmed`, `captcha`) VALUES
(1, 'admin@gmail.com', '', 'Bob', '2024-11-01', 'e10adc3949ba59abbe56e057f20f883e', 1, 1, '', 1, ''),
(31, 'kh@gmail.com', '', 'kh', '2021-12-06', '123', 2, 1, 'HN', 1, '56661'),
(32, 'kh123@gmail.com', '', 'bob', '2024-11-29', '202cb962ac59075b964b07152d234b70', 2, 1, 'HN', 1, '47904'),
(33, 'bob@gmail.com', '0987350264', 'bob', '2024-12-05', '202cb962ac59075b964b07152d234b70', 2, 1, 'HN', 1, '82927');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`userId`),
  ADD KEY `product_id` (`productId`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`userId`);

--
-- Indexes for table `order_details`
--
ALTER TABLE `order_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`orderId`),
  ADD KEY `product_id` (`productId`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cate_id` (`cateId`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `role_id` (`role_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `order_details`
--
ALTER TABLE `order_details`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`productId`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_details`
--
ALTER TABLE `order_details`
  ADD CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`productId`) REFERENCES `products` (`id`),
  ADD CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`orderId`) REFERENCES `orders` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`cateId`) REFERENCES `categories` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
