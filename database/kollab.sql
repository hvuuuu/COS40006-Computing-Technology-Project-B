-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: ictstu-db1.cc.swin.edu.au
-- Thời gian đã tạo: Th3 15, 2025 lúc 05:14 AM
-- Phiên bản máy phục vụ: 5.5.68-MariaDB
-- Phiên bản PHP: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `s104180317_db`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `AcceptedApplication`
--
CREATE DATABASE IF NOT EXISTS kollab_db;
USE kollab_db;

CREATE TABLE `AcceptedApplication` (
  `application_id` int(11) NOT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `BusinessAccount`
--

CREATE TABLE `BusinessAccount` (
  `business_id` int(11) NOT NULL,
  `business_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `BusinessAccount`
--

INSERT INTO `BusinessAccount` (`business_id`, `business_name`, `email`, `password`, `phone_number`) VALUES
(1, 'VNPT', 'vnpt@gmail.com', '$2a$10$lV3LHMzKN5W3yonhjHQh3uvNLyC/eRuDU2p2pKOgWHsJLUHK4iVHu', '0934234651'),
(2, 'Riot', 'riot@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0987654321'),
(3, 'VinGroup', 'vingroup@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0912345678'),
(4, 'Lada', 'lada@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0934567890'),
(5, 'Bosch', 'bosch@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0965123789'),
(6, 'Mobifone', 'mobifone@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0909123456'),
(7, 'PetroVietnam', 'petrovietnam@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0978543210'),
(8, 'BIDV', 'bidv@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0956789012'),
(9, 'Techcombank', 'techcombank@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0981122334'),
(10, 'Vietcombank', 'vietcombank@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0911223344'),
(11, 'ACB', 'acb@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0944556677'),
(12, 'Samsung Vietnam', 'samsungvn@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0971234567'),
(13, 'Honda Vietnam', 'hondavn@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0961234567'),
(14, 'Toyota Vietnam', 'toyotavn@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0951234567'),
(15, 'VinFast', 'vinfast@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0941234567'),
(16, 'Vietnam Airlines', 'vnairlines@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0931234567'),
(17, 'Masan Group', 'masangroup@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0921234567'),
(18, 'Bamboo Airways', 'bambooairways@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0911234567'),
(19, 'Sacombank', 'sacombank@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0901234567'),
(20, 'VNG Corporation', 'vng@gmail.com', '$2a$10$krK9eGEGocBKVjE1wqJtlOBCurbtDYUqlseH29pJijuRy6AglzNQi', '0891234567');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `BusinessProfile`
--

CREATE TABLE `BusinessProfile` (
  `business_id` int(11) NOT NULL,
  `tax_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `introduction` mediumtext COLLATE utf8mb4_unicode_ci,
  `verification_status` tinyint(1) DEFAULT NULL,
  `creation_date` date DEFAULT NULL,
  `field` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `background_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `BusinessProfile`
--

INSERT INTO `BusinessProfile` (`business_id`, `tax_number`, `introduction`, `verification_status`, `creation_date`, `field`, `area`, `link_website`, `avatar_image`, `background_image`) VALUES
(1, '08237422222', 'VNPT - Tập đoàn Bưu chính Viễn thông Việt Nam.', 0, '2025-03-10', 'Công nghệ', 'Toàn quốc', 'vnpt.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(2, '3242325235324', 'Riot - Người chơi luôn đứng đầu.', 0, '2025-03-13', 'Công nghệ', 'Hà Nội', 'riotgames.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(3, '2345678901', 'Vingroup - Tập đoàn tư nhân lớn nhất Việt Nam.', 0, '2024-02-01', 'Tiêu dùng, Thời trang', 'Hà Nội', 'https://vingroup.net', 'business/54/avatar_image.png', 'business/4/background_image.png'),
(4, '3456789012', 'Lada - Công ty ô tô hàng đầu tại Nga.', 0, '2024-03-01', 'Công nghệ', 'Toàn Quốc', 'https://lada.com.vn', 'business/5/avatar_image.png', 'business/5/background_image.png'),
(5, '4567890123', 'Bosch - Công ty công nghệ hàng đầu.', 0, '2024-04-01', 'Công nghệ', 'Toàn Quốc', 'https://bosch.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(6, '5678901234', 'Mobifone - Nhà cung cấp dịch vụ di động hàng đầu.', 0, '2024-05-01', 'Công nghệ', 'Toàn Quốc', 'https://mobifone.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(7, '6789012345', 'PetroVietnam - Công ty dầu khí quốc gia.', 0, '2024-06-01', 'Tiêu dùng', 'Toàn Quốc', 'https://petrovietnam.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(8, '7890123456', 'BIDV - Ngân hàng thương mại hàng đầu Việt Nam.', 0, '2024-07-01', 'Tài chính', 'Hà Nội', 'https://bidv.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(9, '8901234567', 'Techcombank - Ngân hàng công nghệ.', 0, '2024-08-01', 'Tài chính', 'Sài Gòn', 'https://techcombank.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(10, '9012345678', 'Vietcombank - Một trong những ngân hàng lớn nhất Việt Nam.', 0, '2024-09-01', 'Tài chính', 'Đà Nẵng', 'https://vietcombank.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(11, '0123456789', 'ACB - Ngân hàng Á Châu.', 0, '2024-10-01', 'Tài chính', 'Cần Thơ', 'https://acb.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(12, '2233445566', 'Samsung - Giải pháp điện tử và di động tại Việt Nam.', 0, '2024-02-10', 'Công nghệ, Tiêu dùng', 'Hà Nội', 'https://samsung.com/vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(13, '3344556677', 'Honda - Nhà sản xuất xe máy hàng đầu tại Việt Nam.', 0, '2024-03-10', 'Công nghiệp', 'Toàn Quốc', 'https://honda.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(14, '4455667788', 'Toyota - Độ tin cậy và đổi mới tại Việt Nam.', 0, '2024-04-10', 'Ô tô', 'Toàn Quốc', 'https://toyota.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(15, '5566778899', 'VinFast - Tiên phong xe điện tại Việt Nam.', 0, '2024-05-10', 'Ô tô, Công nghệ', 'Toàn Quốc', 'https://vinfastauto.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(16, '6677889900', 'Vietnam Airlines - Hãng hàng không quốc gia Việt Nam.', 0, '2024-06-10', 'Hàng không', 'Toàn Quốc', 'https://vietnamairlines.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(17, '7788990011', 'Masan Group - Tập đoàn hàng tiêu dùng và chế biến thực phẩm hàng đầu.', 0, '2024-07-10', 'Tiêu dùng', 'Hà Nội', 'https://masangroup.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(18, '8899001122', 'Bamboo Airways - Hãng hàng không thế hệ mới tại Việt Nam.', 0, '2024-08-10', 'Hàng không', 'Toàn Quốc', 'https://bambooairways.com', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(19, '9900112233', 'Sacombank - Ngân hàng thương mại hàng đầu cung cấp dịch vụ tài chính.', 0, '2024-09-10', 'Tài chính', 'Hồ Chí Minh', 'https://sacombank.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png'),
(20, '0011223344', 'VNG - Công ty internet và công nghệ hàng đầu Việt Nam.', 0, '2024-10-10', 'Công nghệ', 'Toàn Quốc', 'https://vng.com.vn', 'business/54/avatar_image.png', 'business/54/background_image.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Campaign`
--

CREATE TABLE `Campaign` (
  `campaign_id` int(11) NOT NULL,
  `business_id` int(11) DEFAULT NULL,
  `campaign_title` mediumtext COLLATE utf8mb4_unicode_ci,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `create_date` date DEFAULT NULL,
  `platform` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `number_of_application` int(11) DEFAULT NULL,
  `industry` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `campaignImage` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `followerCount` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `prize` mediumtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `Campaign`
--

INSERT INTO `Campaign` (`campaign_id`, `business_id`, `campaign_title`, `description`, `create_date`, `platform`, `location`, `number_of_application`, `industry`, `campaignImage`, `followerCount`, `prize`) VALUES
(1, 1, 'Tươi Mát Mùa Hè Cùng La Roche-Posay', ' La Roche-Posay Effaclar Serum – 7 ngày cải thiện làn da!\nLa Roche-Posay giới thiệu dòng Effaclar Serum mới giúp giảm mụn, làm dịu da nhạy cảm và cải thiện hàng rào bảo vệ da, đặc biệt phù hợp với làn da dễ kích ứng tại Việt Nam.\n\n💡 Nhiệm vụ của KOLs:\n✅ Quay video hoặc chụp ảnh so sánh trước & sau 7 ngày sử dụng sản phẩm.\n✅ Chia sẻ trải nghiệm cải thiện mụn, giảm dầu thừa và làm dịu da trên Instagram hoặc TikTok.\n✅ Sử dụng hashtag #EffaclarSerum #LaRochePosayVN #7NgayCaiThienDa để tăng mức độ nhận diện thương hiệu.\n\n🎯 Yêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 100.000 người theo dõi\nĐạt từ 50.000 triệu đến 90.000 lượt xem trên mỗi bài đăng\nMỗi bài đăng cần có ít nhất 10.000 và tối đa 30.000 lượt thích\nĐạt 30.000 đến 50.000 bình luận trên mỗi bài viết\nĐảm bảo tối thiểu 5.000 lượt chia sẻ trên mạng xã hội', '2025-03-10', 'Instagram, TikTok', 'Toàn quốc', 10, 'Mỹ phẩm, Tiêu dùng', 'campaign/65/avatar_image.jpeg', '100K+', 'Tiền mặt, Bộ sản phẩm chăm sóc da từ La Roche-Posay'),
(2, 2, 'Đậm Vị Việt Cùng Cà Phê Trung Nguyên Legend', 'Trung Nguyên Legend mong muốn lan tỏa tinh thần \"Cà phê năng lượng - Cà phê đổi đời\", tôn vinh nét đẹp văn hóa cà phê Việt Nam thông qua những câu chuyện truyền cảm hứng.\n\n💡 Nhiệm vụ của KOLs:\n✅ Nhận hộp quà đặc biệt gồm các dòng sản phẩm cao cấp như Legend Special Edition, Trung Nguyên Sáng Tạo, G7.\n✅ Review sản phẩm kết hợp với câu chuyện cá nhân về niềm đam mê cà phê.\n✅ Quay video trải nghiệm pha cà phê theo phong cách riêng (từ phin truyền thống đến máy pha hiện đại).\n✅ Sử dụng hashtag #TrungNguyenLegend #DamViViet #CaPheDoiDoi để tăng độ phủ sóng.\n\n🎯 Yêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 20.000 người theo dõi trên TikTok, Facebook hoặc Youtube\nĐạt ít nhất 1 triệu đến 3 triệu lượt xem trên mỗi bài đăng\nMỗi bài đăng cần có tối thiểu 100.000 và tối đa 250.000 lượt thích\nĐạt 25.000 đến 40.000 bình luận trên mỗi bài viết\nĐảm bảo tối thiểu 3.000 lượt chia sẻ', '2025-03-11', 'TikTok, Facebook, Youtube', 'Hà Nội, Sài Gòn', 15, 'Ẩm thực, Tiêu dùng', 'campaign/66/avatar_image.jpeg', '5K+', 'Tiền mặt, 1 năm sử dụng cà phê miễn phí từ Trung Nguyên Legend'),
(3, 3, 'Chạy Bộ Nhẹ Nhàng Cùng Giày Bitis Hunter', 'Biti’s Hunter giới thiệu dòng giày Hunter X Xtreme, với thiết kế siêu nhẹ, êm ái, đàn hồi tốt, lý tưởng cho chạy bộ và tập luyện. Mục tiêu của chiến dịch là truyền cảm hứng sống năng động và khuyến khích giới trẻ tham gia thử thách chạy bộ.\n\n💡 Nhiệm vụ của KOLs:\n✅ Nhận giày Hunter X Xtreme miễn phí và thử nghiệm sản phẩm\n✅ Quay video thử thách chạy bộ hoặc tập luyện với concept \"1 tuần cùng Hunter X\"\n✅ Chia sẻ cảm nhận cá nhân về sự thoải mái, thiết kế và hiệu suất của giày\n✅ Sáng tạo nội dung độc đáo: kick test, nhảy cao, chạy freestyle hoặc kết hợp với street style\n✅ Sử dụng hashtag #BitisHunter #ChayBoCungHunterX #NhayCungBitis để tăng độ nhận diện\n\n🎯 Yêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 50.000 người theo dõi trên TikTok, Instagram, Youtube hoặc Facebook\nĐạt 1 triệu đến 5 triệu lượt xem trên mỗi bài đăng\nMỗi bài đăng cần có tối thiểu 200.000 và tối đa 500.000 lượt thích\nĐạt 50.000 đến 80.000 bình luận trên mỗi bài viết\nĐảm bảo tối thiểu 10.000 lượt chia sẻ', '2025-03-11', 'TikTok, Instagram, Youtube, Facebook', 'Hà Nội, Đà Nẵng, Sài Gòn', 12, 'Thể thao, Thời trang', 'campaign/67/avatar_image.jpeg', '50K+', 'Tiền mặt, 1 đôi giày Bitis Hunter X miễn phí'),
(4, 4, 'Cùng Vinamilk Đánh Thức Năng Lượng Buổi Sáng', 'Vinamilk giới thiệu dòng sản phẩm sữa tươi tiệt trùng và sữa chua uống mới, bổ sung lợi khuẩn giúp hỗ trợ tiêu hóa và cung cấp năng lượng mỗi sáng.\n\nMục tiêu chiến dịch:\n\nKhuyến khích thói quen uống sữa vào buổi sáng để cung cấp dinh dưỡng tối ưu\nQuảng bá các lợi ích sức khỏe của sản phẩm Vinamilk đến nhóm khách hàng trẻ tuổi\nYêu cầu nội dung từ KOLs:\n- Quay video thử thách \"7 Ngày Năng Lượng Cùng Vinamilk\", chia sẻ cách bạn bắt đầu ngày mới cùng sữa Vinamilk\n- Chia sẻ công thức sáng tạo như smoothie, overnight oats sử dụng sữa Vinamilk\n- Sử dụng hashtag #Vinamilk #KhoiDauDayNangLuong #SuaTotChoMoiNha\n\nYêu cầu hiệu suất:\n1 triệu - 5 triệu lượt xem trên mỗi bài đăng\nTối thiểu 300.000 lượt thích trên mỗi bài viết\n50.000 - 100.000 lượt bình luận để tạo tương tác mạnh mẽ\nTối thiểu 20.000 lượt chia sẻ để tăng độ viral', '2025-03-11', 'TikTok, Instagram, Facebook', 'Toàn quốc', 20, 'Tiêu dùng, Ẩm thực', 'campaign/68/avatar_image.jpeg', '500K+', 'Tiền mặt, Bộ sản phẩm Vinamilk trị giá 3.000.000 VNĐ'),
(5, 5, 'Định Hình Phong Cách Cùng Levi’s 501 Originals', 'Levi’s tái ra mắt dòng quần jean huyền thoại 501 Originals, đại diện cho phong cách denim cổ điển nhưng vẫn mang hơi thở hiện đại.\n\nMục tiêu chiến dịch:\n\nTăng độ nhận diện thương hiệu Levi’s 501 trong giới trẻ\nKhuyến khích sáng tạo outfit cá nhân với quần jeans 501\nYêu cầu nội dung từ KOLs:\n- Quay video mix & match outfit với quần Levi’s 501 Originals theo phong cách cá nhân\n- Chia sẻ câu chuyện cá nhân về thời trang và lý do chọn Levi’s 501\n- Sử dụng hashtag #Levis501 #MyDenimStory #DinhHinhPhongCach\n\nYêu cầu chiến dịch:\n\nTối thiểu 100.000 followers trên Instagram, TikTok hoặc Facebook\nMỗi bài đăng đạt từ 50.000 – 100.000 lượt xem\nTối thiểu 10.000 lượt thích & 20.000 lượt bình luận\nĐạt 5.000 lượt chia sẻ để mở rộng viral', '2025-03-11', 'TikTok, Instagram, Facebook', 'Toàn quốc', 20, 'Thời trang', 'campaign/69/avatar_image.jpeg', '100K+', 'Tiền mặt, Quần Levi’s 501 Originals'),
(6, 6, 'Sống Đậm Chất Cùng Heineken Silver', 'Chiến dịch ra mắt Heineken Silver với hương vị êm mượt, phù hợp cho các bữa tiệc và khoảnh khắc thư giãn.\nKOLs tham gia sẽ:\n- Quay video trải nghiệm Heineken Silver trong không gian sôi động\n- Tạo nội dung sáng tạo với thử thách “Sống Đậm Chất Heineken”\n- Dùng hashtag #HeinekenSilver #SongDamChat #HeinekenParty\n\nYêu cầu chiến dịch:\n\nTối thiểu 1.000.000 followers trên TikTok, Facebook, Instagram hoặc Youtube\nMỗi bài đăng đạt từ 100.000 – 200.000 lượt xem\nTối thiểu 20.000 lượt thích & 30.000 lượt bình luận\nĐạt 10.000 lượt chia sẻ để mở rộng viral\n', '2025-03-11', 'TikTok, Facebook, Instagram, Youtube', 'Toàn quốc', 20, 'Ẩm thực, Tiêu dùng', 'campaign/70/avatar_image.jpeg', '1M+', 'Tiền mặt, Quà tặng Heineken Silver, Vé VIP sự kiện Heineken'),
(7, 7, 'Trải Nghiệm Gaming Cực Đỉnh Cùng ASUS ROG', 'ASUS ROG giới thiệu dòng laptop gaming mới với hiệu suất mạnh mẽ, phù hợp cho các game thủ chuyên nghiệp.\n\nKOLs tham gia sẽ:\n- Unbox & review hiệu suất laptop khi chơi các tựa game hot nhất (LOL, PUBG, Valorant)\n- Thực hiện thử thách \"Gaming Marathon 24h\" - chơi game liên tục và đánh giá hiệu suất\n- Dùng hashtag #ASUSROG #GameCucDinh #ROGVietnam\n\nYêu cầu chiến dịch:\n\nTối thiểu 1.000.000 followers trên Youtube hoặc Facebook\nMỗi bài đăng đạt từ 200.000 – 500.000 lượt xem\nÍt nhất 50.000 lượt thích & 20.000 lượt bình luận\nĐạt 5.000 lượt chia sẻ để tăng độ viral', '2025-03-11', 'Youtube, Facebook', 'Toàn quốc', 20, 'Công nghệ', 'campaign/71/avatar_image.jpeg', '1M+', 'Tiền mặt, Laptop ASUS ROG phiên bản mới nhất'),
(8, 8, 'MILO - Tiếp Năng Lượng, Dẫn Đầu Cuộc Chơi', 'Nestlé MILO giới thiệu phiên bản mới với công thức cải tiến Activ-Go, giúp trẻ phát triển thể chất và trí tuệ vượt trội.\n\nMục tiêu chiến dịch:\n\nTăng nhận diện thương hiệu MILO trong cộng đồng phụ huynh và học sinh\nKhuyến khích trẻ em duy trì thói quen vận động hàng ngày\nYêu cầu nội dung từ KOLs:\n- Quay video thử thách thể thao \"1 Tuần Cùng MILO\", chia sẻ hoạt động yêu thích\n- Hướng dẫn công thức pha chế MILO ngon hơn\n- Sử dụng hashtag #MILO #NangLuongTuNhien #DanDauCuocChoi\n\nYêu cầu chiến dịch:\n\nTối thiểu 50.000 followers trên TikTok hoặc Instagram\nMỗi bài đăng đạt từ 50.000 – 150.000 lượt xem\nÍt nhất 10.000 lượt thích & 5.000 lượt bình luận\nĐạt tối thiểu 3.000 lượt chia sẻ để tăng độ nhận diện thương hiệu', '2025-03-11', 'TikTok, Instagram', 'Toàn quốc', 25, 'Tiêu dùng, Ẩm thực, Thể thao', 'campaign/72/avatar_image.jpeg', '50K+', 'Tiền mặt, Sản phẩm MILO miễn phí trong 6 tháng'),
(9, 9, 'Pepsi Music Fest - Đánh Thức Cảm Xúc', 'Pepsi tổ chức Pepsi Music Fest 2024, nơi tụ hội các nghệ sĩ hàng đầu Việt Nam như Sơn Tùng M-TP, Tóc Tiên, Đen Vâu.\n\nMục tiêu chiến dịch:\n\nQuảng bá sự kiện hoành tráng của Pepsi\nThu hút giới trẻ tham gia và lan tỏa năng lượng âm nhạc\nYêu cầu nội dung từ KOLs:\n- Quay video nhảy hoặc lip-sync theo bài hát chủ đề của Pepsi Music Fest\n- Trải nghiệm hậu trường, chia sẻ khoảnh khắc đáng nhớ tại sự kiện\n- Sử dụng hashtag #PepsiMusicFest #DanhThucCamXuc #PepsiVietnam\n\nYêu cầu chiến dịch:\n\nÍt nhất 1 triệu followers trên TikTok, Facebook hoặc Instagram\nVideo đạt tối thiểu 200.000 lượt xem\nĐạt ít nhất 20.000 lượt tương tác trên mỗi bài đăng', '2025-03-11', 'TikTok, Facebook, Instagram', 'Hà Nội, Sài Gòn', 20, 'Ẩm thực, Du lịch', 'campaign/73/avatar_image.jpeg', '1M+', 'Tiền mặt, Vé VIP Pepsi Music Fest'),
(10, 10, 'L’Oréal - Tỏa Sáng Cùng Làn Da Hoàn Hảo', 'L’Oréal Paris giới thiệu serum chống lão hóa Hyaluronic Acid & Retinol, giúp da căng bóng, mịn màng chỉ sau 7 ngày.\n\nMục tiêu chiến dịch:\n\nChứng minh hiệu quả sản phẩm qua trải nghiệm thực tế từ KOLs\nTăng nhận diện thương hiệu trong cộng đồng yêu thích skincare\nYêu cầu nội dung từ KOLs:\n- Quay video thử thách \"7 Ngày Căng Bóng Cùng L’Oréal\"\n- Chia sẻ before & after về làn da sau 1 tuần sử dụng sản phẩm\n- Hướng dẫn cách sử dụng serum đúng cách để đạt hiệu quả tối ưu\n- Sử dụng hashtag #ToaSangCungLOreal #7NgayCangBong #SerumLOreal\n\n Thưởng hấp dẫn:\n\nYêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 500.000 người theo dõi.\nĐạt từ 50.000 đến 100.000 lượt xem trên mỗi bài đăng.\nMỗi bài đăng cần có tối thiểu 10.000 lượt thích.\nĐạt 20.000 đến 40.000 bình luận trên mỗi bài viết.\nĐảm bảo tối thiểu 5.000 lượt chia sẻ trên mạng xã hội.', '2025-03-11', 'Instagram', 'Đà Nẵng, Sài Gòn, Cần Thơ', 30, 'Mỹ phẩm', 'campaign/74/avatar_image.jpeg', '500K+', 'Tiền mặt, Bộ sản phẩm chăm sóc da trị giá 4.000.000 VNĐ'),
(11, 11, 'Bảo Vệ Làn Da Cùng Anessa', 'Anessa – thương hiệu kem chống nắng số 1 Nhật Bản – ra mắt dòng Perfect UV Sunscreen với công nghệ Aqua Booster EX giúp bảo vệ da tối ưu dưới ánh nắng gay gắt.\n\nKOLs tham gia chiến dịch sẽ:\n- Quay video hoặc chụp ảnh review khi sử dụng Anessa trong các hoạt động ngoài trời (du lịch, thể thao, dạo phố)\n- Chia sẻ cảm nhận cá nhân về độ bền lâu, khả năng kiềm dầu & dưỡng ẩm của sản phẩm trên Instagram hoặc TikTok\n- Sử dụng hashtag #AnessaVN #BaoVeDaMoiNgay #PerfectUVSunscreen để tăng nhận diện thương hiệu\n\nYêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 1.000.000 người theo dõi.\nMỗi bài đăng cần đạt tối thiểu 80.000 lượt xem.\nĐảm bảo 20.000 - 50.000 lượt thích trên mỗi bài viết.\nNhận được 10.000 - 30.000 bình luận về trải nghiệm sản phẩm.\nTối thiểu 5.000 lượt chia sẻ trên TikTok.', '2025-03-13', 'TikTok', 'Cần Thơ', 12, 'Mỹ phẩm', 'campaign/75/avatar_image.jpeg', '1M+', 'Tiền mặt, Bộ sản phẩm chống nắng cao cấp từ Anessa'),
(12, 12, 'Trải Nghiệm Dầu Gội Thảo Dược Nguyên Xuân', ' Tóc dày mượt, khỏe mạnh từ thiên nhiên – Dầu gội Nguyên Xuân với công thức 10 loại thảo dược quý giúp giảm rụng tóc, kích thích mọc tóc và làm sạch nhẹ nhàng mà không gây khô xơ.\n\n Nhiệm vụ của KOLs:\n- Quay video hoặc chụp ảnh so sánh trước & sau 14 ngày sử dụng sản phẩm.\n- Chia sẻ cảm nhận về hiệu quả giảm rụng tóc, độ suôn mượt và mùi hương thảo dược dễ chịu.\n- Tạo nội dung hấp dẫn trên Instagram, TikTok, Facebook kèm hashtag #DauGoiThaoDuoc #NguyenXuan #TocKhoemanh.\n\nYêu cầu chiến dịch:\n\nHợp tác với KOLs có tối thiểu 5 triệu người theo dõi\nĐạt từ 1,5 triệu đến 3 triệu lượt xem trên mỗi bài đăng\nMỗi bài đăng phải có ít nhất 100.000 lượt thích, tối đa 250.000 lượt thích\nTạo từ 20.000 đến 40.000 bình luận trên mỗi bài viết\nĐảm bảo tối thiểu 3.000 lượt chia sẻ trên mạng xã hội', '2025-03-13', 'TikTok, Facebook', 'Toàn quốc', 15, 'Mỹ phẩm', 'campaign/76/avatar_image.jpeg', '100K+, 1M+', 'Tiền mặt, Bộ sản phẩm chăm sóc tóc từ Nguyên Xuân'),
(13, 13, 'Clear - Đánh Bay Gàu, Tự Tin Tỏa Sáng', 'Clear giới thiệu dầu gội mới với công thức than hoạt tính giúp làm sạch da đầu sâu hơn, đánh bay gàu hiệu quả.\n\nNhiệm vụ của KOLs:\n\nQuay video review sản phẩm, chia sẻ trải nghiệm \"da đầu sạch - tóc khỏe\" sau 7 ngày sử dụng.\nTạo video biến hình từ mái tóc nhiều gàu sang suôn mượt và tự tin hơn.\nSử dụng hashtag #ClearVietnam #DanhBayGau #TuTinToaSang trên TikTok và Instagram.\nYêu cầu chiến dịch:\n\nBài đăng đạt 50.000 - 100.000 lượt xem.\nTối thiểu 10.000 - 30.000 lượt thích.\nNhận được 5.000 - 15.000 bình luận về hiệu quả sản phẩm.\nTối thiểu 3.000 lượt chia sẻ.', '2025-03-13', 'Instagram, Youtube', 'Toàn quốc', 25, 'Mỹ phẩm', 'campaign/77/avatar_image.jpeg', '500K+', 'Tiền mặt, Bộ sản phẩm Clear trị giá 2.000.000 VNĐ'),
(14, 14, 'Adidas - Chinh Phục Mọi Giới Hạn', 'Adidas ra mắt dòng giày thể thao công nghệ mới, giúp tối ưu hóa từng bước chạy và nâng cao trải nghiệm vận động.\n\nNhiệm vụ của KOLs:\n\nQuay video thử thách chạy bộ 10km trong 7 ngày với giày Adidas mới.\nChia sẻ cảm nhận về sự êm ái, bền bỉ và khả năng hỗ trợ của giày.\nĐăng bài lên Instagram/TikTok kèm hashtag #AdidasVN #ChinhPhucMoiGioiHan #RunWithAdidas.\nYêu cầu chiến dịch:\n\nMỗi bài đăng cần đạt 80.000 - 150.000 lượt xem.\nĐảm bảo 15.000 - 40.000 lượt thích.\nNhận 8.000 - 20.000 bình luận từ cộng đồng.\nTối thiểu 5.000 lượt chia sẻ trên nền tảng.', '2025-03-13', 'TikTok', 'Sài Gòn', 15, 'Thời trang', 'campaign/78/avatar_image.jpeg', '500K+', 'Tiền mặt, Bộ sản phẩm Adidas trị giá 5.000.000 VNĐ'),
(15, 15, 'Highlands Coffee - Đánh Thức Năng Lượng', 'Highlands Coffee ra mắt bộ đôi trà sữa Hương Việt với vị đặc trưng từ trà Thái Nguyên và sữa tươi nguyên chất.\n\nNhiệm vụ của KOLs:\n\nQuay video thử thách \"Pha chế Highlands tại nhà\" hoặc review vị trà sữa mới.\nKể câu chuyện về năng lượng buổi sáng với ly cà phê Highlands.\nĐăng bài kèm hashtag #HighlandsCoffee #DanhThucNangLuong #TraSuaHươngViet.\nYêu cầu chiến dịch:\n\nMỗi bài đăng đạt 30.000 - 70.000 lượt xem.\nĐảm bảo 8.000 - 20.000 lượt thích.\nTối thiểu 5.000 lượt bình luận về trải nghiệm sản phẩm.\nĐạt 3.000 lượt chia sẻ trên mạng xã hội.', '2025-03-13', 'Instagram, Facebook, TikTok, Youtube', 'Đà Nẵng, Cần Thơ', 20, 'Tiêu dùng, Ẩm thực', 'campaign/79/avatar_image.jpeg', '100K+', 'Tiền mặt, Thẻ quà tặng Highlands trị giá 2.000.000 VNĐ'),
(16, 16, 'Samsung Galaxy Z Flip – Phong Cách Đột Phá', 'Samsung ra mắt dòng Galaxy Z Flip thế hệ mới, mang đến trải nghiệm gập đột phá với thiết kế thời trang, camera đỉnh cao và màn hình linh hoạt.\n\nNhiệm vụ của KOLs:\n\nQuay video \"Biến hóa phong cách với Galaxy Z Flip\", thể hiện sự sáng tạo khi sử dụng điện thoại trong đời sống hàng ngày.\nThực hiện thử thách \"Gập lại để mở ra\", chia sẻ khoảnh khắc thú vị chỉ có trên Galaxy Z Flip.\nĐăng video kèm hashtag #GalaxyZFlip #PhongCachDotPha #SamsungVN.\nYêu cầu chiến dịch:\n\nMỗi video đạt 100.000 - 300.000 lượt xem.\nĐạt 20.000 - 50.000 lượt thích.\nNhận được 10.000 lượt bình luận về sự sáng tạo trong video.\nĐạt 5.000 lượt chia sẻ.', '2025-03-13', 'TikTok, Instagram', 'Toàn quốc', 20, 'Công nghệ', 'campaign/80/avatar_image.jpeg', '1M+', 'Tiền mặt, Samsung Galaxy Z Flip mới nhất'),
(17, 17, 'Red Bull – Tiếp Năng Lượng, Bứt Phá Giới Hạn', 'Red Bull khởi động chiến dịch \"Tiếp Năng Lượng - Bứt Phá Giới Hạn\", cổ vũ tinh thần chiến thắng, dám thử thách và vượt qua chính mình.\n\nNhiệm vụ của KOLs:\n\nQuay video \"Trước & Sau khi uống Red Bull\", thể hiện sự thay đổi năng lượng mạnh mẽ.\nThực hiện thử thách \"Red Bull Bứt Phá\", hoàn thành một hoạt động thể thao đầy thử thách.\nĐăng bài kèm hashtag #RedBullVN #ButPhaGioiHan #TiengHoCuaChienThang.\nYêu cầu chiến dịch:\n\nVideo đạt 100.000 - 250.000 lượt xem.\nĐạt 20.000 - 50.000 lượt thích.\nCó ít nhất 8.000 bình luận từ người xem.\nĐạt 5.000 lượt chia sẻ.', '2025-03-13', 'TikTok, Facebook, Instagram, Youtube', 'Toàn quốc', 15, 'Ẩm thực, Thể thao', 'campaign/81/avatar_image.jpeg', '100K+', 'Tiền mặt, Sản phẩm Red Bull miễn phí trong 6 tháng'),
(18, 18, 'OMO – Thử Thách Đánh Bay Vết Bẩn', 'OMO muốn truyền tải thông điệp \"Lấm bẩn là tốt\", khuyến khích mọi người trải nghiệm và khám phá cuộc sống mà không sợ vết bẩn.\n\nNhiệm vụ của KOLs:\n\nQuay video \"Thử thách vết bẩn\", tạo ra những tình huống thực tế để kiểm chứng sức mạnh của OMO.\nThực hiện thử thách \"Chinh phục vết bẩn khó nhằn\", thử giặt các vết bẩn khó như dầu mỡ, bùn đất, mực bút.\nĐăng video kèm hashtag #OMOVN #ThửTháchVếtBẩn #LấmBẩnLàTốt.\nYêu cầu chiến dịch:\n\nVideo đạt 80.000 - 200.000 lượt xem.\nĐạt 20.000 - 40.000 lượt thích.\nNhận được 8.000 bình luận từ người xem.\nĐạt 4.000 lượt chia sẻ.', '2025-03-13', 'TikTok', 'Toàn quốc', 25, 'Tiêu dùng', 'campaign/82/avatar_image.jpeg', '100K+', ' Tiền mặt, sản phẩm OMO miễn phí 1 năm'),
(19, 19, 'Viettel – Gen Z Digital Life', 'Viettel muốn nhấn mạnh tốc độ 4G siêu nhanh, giúp Gen Z \"online mọi lúc, mọi nơi\".\n\nNhiệm vụ của KOLs:\n\nQuay video \"1 ngày không Wi-Fi\", trải nghiệm chỉ sử dụng Viettel 4G.\nTạo video \"Thử thách stream 24 giờ\", livestream liên tục không gián đoạn.\nĐăng bài kèm hashtag #Viettel4G #GenZDigitalLife #OnlineKhôngGiớiHạn.\nYêu cầu chiến dịch:\n\nVideo đạt 100.000 - 300.000 lượt xem.\nĐạt 25.000 - 50.000 lượt thích.\nNhận được 10.000 bình luận từ người xem.\nĐạt 5.000 lượt chia sẻ.', '2025-03-13', 'Instagram, Facebook', 'Toàn quốc', 15, 'Tiêu dùng, Công nghệ', 'campaign/83/avatar_image.jpeg', '500K+', ' Tiền mặt, SIM 4G Viettel miễn phí 1 năm'),
(20, 20, 'Samsung – Công Nghệ Thông Minh Cho Cuộc Sống Xanh', 'Samsung muốn giới thiệu các sản phẩm thông minh, tiết kiệm năng lượng, thân thiện với môi trường, như tủ lạnh AI Energy Mode, điều hòa tiết kiệm điện, máy giặt EcoBubble.\n\nNhiệm vụ của KOLs:\n\nQuay video \"Trải nghiệm cuộc sống xanh cùng Samsung\", ghi lại một ngày với thiết bị thông minh.\nChia sẻ \"5 mẹo tiết kiệm năng lượng\" khi dùng đồ điện tử.\nĐăng video kèm hashtag #SamsungGreenTech #SốngXanhCùngSamsung.\nYêu cầu chiến dịch:\n\nVideo đạt 200.000 - 700.000 lượt xem.\nĐạt 40.000 - 100.000 lượt thích.\nĐạt 15.000 lượt chia sẻ.', '2025-03-13', 'TikTok', 'Toàn quốc', 15, 'Tiêu dùng, Công nghệ', 'campaign/84/avatar_image.jpeg', '100K+', 'Tiền mặt, sản phẩm Samsung miễn phí'),
(21, 1, 'Sunlight – Thử Thách Đánh Bay Dầu Mỡ', 'Sunlight muốn lan tỏa thông điệp \"Đánh tan dầu mỡ, bếp sạch bóng\", giúp mọi người tự tin nấu ăn mà không lo dầu mỡ bám dính.\n\nNhiệm vụ của KOLs:\n\nQuay video thử thách \"Đánh bay dầu mỡ\", sử dụng Sunlight để rửa sạch các vật dụng bị bám dầu mỡ nặng như chảo, nồi, khay nướng.\nSáng tạo nội dung thử thách với các món ăn nhiều dầu mỡ như gà rán, lẩu cay, BBQ...\nĐăng video kèm hashtag #SunlightVN #ThửTháchDầuMỡ #BếpSạchBóng.\nYêu cầu chiến dịch:\n\nVideo đạt 90.000 - 250.000 lượt xem.\nĐạt 25.000 - 50.000 lượt thích.\nNhận được 10.000 bình luận từ người xem.\nĐạt 5.000 lượt chia sẻ.\n', '2025-03-13', 'Facebook', 'Toàn quốc', 30, 'Tiêu dùng', 'campaign/85/avatar_image.jpeg', '100K+', 'Tiền mặt, sản phẩm Sunlight miễn phí 1 năm\n\n'),
(22, 2, 'Nike - Run For Life', 'Nike tìm kiếm KOLs thể thao để quảng bá giày chạy bộ mới. KOLs tham gia sẽ:\r\n- Tạo video trải nghiệm chạy với giày Nike mới\r\n- Chia sẻ cảm nhận về độ êm ái và hỗ trợ\r\n- Tổ chức mini-challenge \"Run with Nike\" trên kênh cá nhân\r\n- Sử dụng hashtag #NikeRunVN #RunForLife\r\nYêu cầu chiến dịch:\r\n- Tối thiểu 80.000 lượt xem mỗi video\r\n- Đạt 20.000 lượt tham gia thử thách\r\n- Thu hút 30.000 lượt thích và bình luận\r\n- Tăng lượng truy cập website Nike 15%', '2025-03-13', 'Instagram, Youtube', 'Sài Gòn, Đà Nẵng', 8, 'Thể thao', 'campaign/83/avatar_image.jpeg', '50K+', 'Giày Nike phiên bản giới hạn, 15 triệu đồng'),
(23, 3, 'FPT Smart Home - Nhà Thông Minh', 'FPT cần KOLs công nghệ để giới thiệu giải pháp nhà thông minh mới. KOLs tham gia sẽ:\r\n- Review các thiết bị nhà thông minh FPT\r\n- Tạo video hướng dẫn cài đặt và sử dụng\r\n- Chia sẻ trải nghiệm thực tế khi sống trong không gian thông minh\r\n- Dùng hashtag #FPTSmartHome #NhàThôngMinh\r\nYêu cầu chiến dịch:\r\n- Mỗi video đạt tối thiểu 120.000 lượt xem\r\n- Thu hút 40.000 lượt tương tác\r\n- Tăng 25% lượt đăng ký dùng thử dịch vụ\r\n- Đạt 8.000 lượt chia sẻ', '2025-03-15', 'Youtube, Facebook', 'Hà Nội', 5, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'Bộ thiết bị nhà thông minh trị giá 50 triệu đồng'),
(24, 4, 'VinFast - Khám Phá Việt Nam Xanh', 'VinFast cần KOLs để quảng bá dòng xe điện mới. KOLs tham gia sẽ:\r\n- Tạo video review xe VinFast\r\n- Thực hiện chuyến đi khám phá với xe điện VinFast\r\n- Chia sẻ trải nghiệm sạc điện và vận hành\r\n- Dùng hashtag #VinFastGreen #KhámPháViệtNamXanh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 250.000 lượt xem\r\n- Thu hút 60.000 lượt tương tác\r\n- Tăng lượt đăng ký lái thử 30%\r\n- Đạt 15.000 lượt chia sẻ', '2025-03-25', 'Youtube, Facebook', 'Hà Nội, Sài Gòn', 7, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '500K+', 'Được sử dụng xe VinFast 3 tháng, 30 triệu đồng'),
(25, 5, 'Agoda - Khám Phá Việt Nam', 'Agoda tìm kiếm travel KOLs để quảng bá du lịch nội địa. KOLs tham gia sẽ:\r\n- Tạo video review 3 khách sạn độc đáo tại Việt Nam\r\n- Chia sẻ kinh nghiệm đặt phòng qua Agoda\r\n- Gợi ý lịch trình du lịch tiết kiệm\r\n- Dùng hashtag #AgodaVietnam #KhámPháViệtNam\r\nYêu cầu chiến dịch:\r\n- Mỗi video đạt tối thiểu 100.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt đặt phòng qua mã giới thiệu 20%\r\n- Đạt 7.000 lượt chia sẻ', '2025-04-01', 'Instagram, Youtube, TikTok', 'Đà Nẵng, Cần Thơ', 10, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Voucher khách sạn 5 sao, 20 triệu đồng'),
(26, 6, 'Sendo - Mua Sắm Thông Minh', 'Sendo cần KOLs để quảng bá nền tảng mua sắm. KOLs tham gia sẽ:\r\n- Tạo video \"Haul sản phẩm Sendo\"\r\n- Review chất lượng và giá cả\r\n- Chia sẻ mẹo mua sắm tiết kiệm\r\n- Dùng hashtag #SendoHaul #MuaSắmThôngMinh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 75.000 lượt xem\r\n- Thu hút 20.000 lượt tương tác\r\n- Tăng lượt đăng ký mới 15%\r\n- Đạt 4.000 lượt chia sẻ', '2025-04-05', 'TikTok, Facebook', 'Hà Nội, Sài Gòn', 15, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '50K+', 'Voucher mua sắm 10 triệu đồng'),
(27, 7, 'Hạ Long Bay Tour - Kỳ Quan Thiên Nhiên', 'Công ty du lịch cần KOLs để quảng bá tour Hạ Long cao cấp. KOLs tham gia sẽ:\r\n- Tạo vlog trải nghiệm du thuyền Hạ Long\r\n- Review dịch vụ và cảnh đẹp\r\n- Chia sẻ tips du lịch Hạ Long tiết kiệm\r\n- Dùng hashtag #HạLongBay #KỳQuanThiênNhiên\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 80.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt đặt tour 25%\r\n- Đạt 5.000 lượt chia sẻ', '2025-04-15', 'Youtube, Facebook, Instagram', 'Hà Nội', 10, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Tour du lịch Hạ Long 5 sao, 15 triệu đồng'),
(28, 8, 'Lazada Super Sale - Săn Sale Thả Ga', 'Lazada cần KOLs để quảng bá sự kiện giảm giá lớn. KOLs tham gia sẽ:\r\n- Tạo video \"Săn sale cùng Lazada\"\r\n- Chia sẻ mẹo săn flash deal và mã giảm giá\r\n- Unbox các sản phẩm mua được trong sự kiện\r\n- Dùng hashtag #LazadaSuperSale #SănSaleThảGa\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 150.000 lượt xem\r\n- Thu hút 30.000 lượt tương tác\r\n- Tạo 10.000 lượt click vào link sự kiện\r\n- Đạt 8.000 lượt chia sẻ', '2025-04-25', 'TikTok, Instagram, Facebook', 'Hà Nội, Sài Gòn, Đà Nẵng', 20, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'Voucher mua sắm 20 triệu đồng'),
(29, 9, 'Starbucks Việt Nam - Hương Vị Mới', 'Starbucks giới thiệu dòng đồ uống mới lấy cảm hứng từ hương vị Việt Nam. KOLs tham gia sẽ:\r\n- Thử và review các đồ uống mới của Starbucks\r\n- Chia sẻ không gian làm việc tại Starbucks\r\n- Tạo content \"Coffee Tour\" tại 5 cửa hàng Starbucks\r\n- Dùng hashtag #StarbucksVietnam #HươngVịMới\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 60.000 lượt xem\r\n- Thu hút 15.000 lượt tương tác\r\n- Tăng lượt check-in tại Starbucks 20%\r\n- Đạt 3.000 lượt chia sẻ', '2025-05-01', 'Instagram, TikTok', 'Hà Nội, Sài Gòn', 10, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '50K+', 'Thẻ uống cà phê miễn phí 6 tháng, 8 triệu đồng'),
(30, 10, 'Tràng An Tour - Di Sản Việt Nam', 'Công ty du lịch cần KOLs để quảng bá tour Tràng An. KOLs tham gia sẽ:\r\n- Tạo vlog trải nghiệm du lịch Tràng An - Ninh Bình\r\n- Review trải nghiệm đi thuyền và khám phá hang động\r\n- Chia sẻ lịch trình chi tiết và tips du lịch\r\n- Dùng hashtag #TràngAn #DiSảnViệtNam\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 70.000 lượt xem\r\n- Thu hút 20.000 lượt tương tác\r\n- Tăng lượt đặt tour 20%\r\n- Đạt 4.000 lượt chia sẻ', '2025-05-10', 'Youtube, Instagram', 'Hà Nội', 8, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Tour du lịch Ninh Bình 3 ngày, 12 triệu đồng'),
(31, 11, 'Shopee Food - Món Ngon Mỗi Ngày', 'Shopee Food cần KOLs để quảng bá dịch vụ giao đồ ăn. KOLs tham gia sẽ:\r\n- Tạo video \"Food Tour qua app Shopee Food\"\r\n- Review tốc độ giao hàng và chất lượng món ăn\r\n- Chia sẻ mã giảm giá độc quyền với follower\r\n- Dùng hashtag #ShopeeFood #MónNgonMỗiNgày\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 85.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt tải app 20%\r\n- Đạt 6.000 lượt chia sẻ', '2025-05-20', 'TikTok, Instagram, Facebook', 'Hà Nội, Sài Gòn, Đà Nẵng', 15, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '50K+', 'Voucher đặt đồ ăn 1 năm, 12 triệu đồng'),
(32, 12, 'Under Armour - Chinh Phục Giới Hạn', 'Under Armour tìm kiếm fitness KOLs để quảng bá dòng sản phẩm mới. KOLs tham gia sẽ:\r\n- Tạo video workout chuyên sâu với đồ Under Armour\r\n- Review độ bền và hiệu suất của sản phẩm\r\n- Chia sẻ journey tập luyện cá nhân\r\n- Dùng hashtag #UnderArmourVN #ChinhPhụcGiớiHạn\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 80.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt truy cập website 20%\r\n- Đạt 4.000 lượt chia sẻ', '2025-06-01', 'Instagram, Youtube, TikTok', 'Sài Gòn', 8, 'Thể thao', 'campaign/83/avatar_image.jpeg', '50K+', 'Bộ sưu tập Under Armour mới, 15 triệu đồng'),
(33, 13, 'Bamboo Airways - Bay Cùng Đẳng Cấp', 'Bamboo Airways cần KOLs để quảng bá dịch vụ hàng không. KOLs tham gia sẽ:\r\n- Review trải nghiệm bay cùng Bamboo Airways\r\n- Chia sẻ dịch vụ trên máy bay và tại sân bay\r\n- Tạo video so sánh với các hãng hàng không khác\r\n- Dùng hashtag #BambooAirways #BayCùngĐẳngCấp\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 150.000 lượt xem\r\n- Thu hút 40.000 lượt tương tác\r\n- Tăng lượt đặt vé 25%\r\n- Đạt 10.000 lượt chia sẻ', '2025-06-05', 'Youtube, Facebook, Instagram', 'Hà Nội, Sài Gòn', 7, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Vé máy bay khứ hồi quốc tế, 25 triệu đồng'),
(34, 14, 'Dự án Ecopark - Sống Xanh Thịnh Vượng', 'Ecopark cần KOLs để quảng bá khu đô thị xanh. KOLs tham gia sẽ:\r\n- Tour review khu đô thị Ecopark\r\n- Chia sẻ trải nghiệm sống trong không gian xanh\r\n- Tạo video về các tiện ích và dịch vụ tại Ecopark\r\n- Dùng hashtag #Ecopark #SốngXanhThịnhVượng\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 120.000 lượt xem\r\n- Thu hút 30.000 lượt tương tác\r\n- Tăng lượt đăng ký tham quan 30%\r\n- Đạt 8.000 lượt chia sẻ', '2025-05-25', 'Youtube, Facebook', 'Hà Nội', 5, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', '50 triệu đồng'),
(35, 15, 'Grab - Di Chuyển Thông Minh', 'Grab cần KOLs để quảng bá dịch vụ di chuyển. KOLs tham gia sẽ:\r\n- Tạo \"Ngày không xe riêng\" chỉ sử dụng Grab\r\n- Review các dịch vụ của Grab (GrabBike, GrabCar, GrabFood)\r\n- Chia sẻ mẹo tiết kiệm khi sử dụng Grab\r\n- Dùng hashtag #GrabVietnam #DiChuyểnThôngMinh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 100.000 lượt xem\r\n- Thu hút 30.000 lượt tương tác\r\n- Tăng lượt tải app 20%\r\n- Đạt 7.000 lượt chia sẻ', '2025-07-01', 'Facebook, Instagram, TikTok', 'Hà Nội, Sài Gòn, Đà Nẵng', 15, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'Voucher Grab 1 năm, 15 triệu đồng'),
(36, 16, 'Maybelline - Trang Điểm Siêu Tốc', 'Maybelline tìm kiếm beauty KOLs để quảng bá dòng makeup mới. KOLs tham gia sẽ:\r\n- Tạo video \"Makeup Siêu Tốc\" dưới 10 phút\r\n- Review độ bền và chất lượng sản phẩm\r\n- Chia sẻ tips trang điểm nhanh cho ngày bận rộn\r\n- Dùng hashtag #MaybellineVN #TrangĐiểmSiêuTốc\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 80.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt mua hàng 20%\r\n- Đạt 5.000 lượt chia sẻ', '2025-07-05', 'Instagram, TikTok, Youtube', 'Hà Nội, Sài Gòn', 12, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '50K+', 'Bộ sản phẩm Maybelline đầy đủ, 12 triệu đồng'),
(37, 17, 'Pizza Hut - Pizza Yêu Thích', 'Pizza Hut cần KOLs để quảng bá menu mới. KOLs tham gia sẽ:\r\n- Tạo video \"Pizza Party\" tại nhà hoặc Pizza Hut\r\n- Review hương vị các loại pizza mới\r\n- Chia sẻ trải nghiệm dịch vụ tại Pizza Hut\r\n- Dùng hashtag #PizzaHutVN #PizzaYêuThích\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 70.000 lượt xem\r\n- Thu hút 20.000 lượt tương tác\r\n- Tăng lượt đặt hàng 25%\r\n- Đạt 4.000 lượt chia sẻ', '2025-07-10', 'TikTok, Instagram, Facebook', 'Hà Nội, Sài Gòn, Đà Nẵng', 10, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '50K+', 'Voucher Pizza Hut 1 năm, 10 triệu đồng'),
(38, 18, 'Mobifone - Kết Nối Không Giới Hạn', 'Mobifone cần KOLs để quảng bá gói cước mới. KOLs tham gia sẽ:\r\n- Tạo video \"Sống không giới hạn data\"\r\n- Review tốc độ mạng và dịch vụ của Mobifone\r\n- Chia sẻ tips tiết kiệm cước và tối ưu data\r\n- Dùng hashtag #Mobifone #KếtNốiKhôngGiớiHạn\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 90.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt đăng ký gói cước 30%\r\n- Đạt 6.000 lượt chia sẻ', '2025-07-15', 'Facebook, Youtube, TikTok', 'Hà Nội, Sài Gòn, Đà Nẵng, Cần Thơ', 15, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'iPhone mới nhất, 20 triệu đồng'),
(39, 19, 'Kangaroo - Nước Sạch Mỗi Ngày', 'Kangaroo cần KOLs để quảng bá máy lọc nước mới. KOLs tham gia sẽ:\r\n- Tạo video so sánh nước máy và nước lọc Kangaroo\r\n- Review công nghệ lọc và thiết kế sản phẩm\r\n- Chia sẻ tầm quan trọng của nước sạch với sức khỏe\r\n- Dùng hashtag #Kangaroo #NướcSạchMỗiNgày\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 60.000 lượt xem\r\n- Thu hút 15.000 lượt tương tác\r\n- Tăng lượt mua hàng 20%\r\n- Đạt 3.000 lượt chia sẻ', '2025-07-20', 'Facebook, Youtube', 'Hà Nội, Sài Gòn', 8, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '50K+', 'Máy lọc nước Kangaroo cao cấp, 12 triệu đồng'),
(40, 20, 'Sanofi - Sức Khỏe Toàn Diện', 'Sanofi cần KOLs để quảng bá dòng sản phẩm bổ sung vitamin. KOLs tham gia sẽ:\r\n- Chia sẻ hành trình cải thiện sức khỏe với Sanofi\r\n- Review thành phần và tác dụng của sản phẩm\r\n- Tạo video \"21 ngày thay đổi thói quen\"\r\n- Dùng hashtag #Sanofi #SứcKhỏeToànDiện\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 70.000 lượt xem\r\n- Thu hút 20.000 lượt tương tác\r\n- Tăng lượt tư vấn sản phẩm 25%\r\n- Đạt 4.000 lượt chia sẻ', '2025-07-25', 'Facebook, Instagram, Youtube', 'Hà Nội, Sài Gòn', 10, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '100K+', 'Bộ sản phẩm Sanofi 1 năm, 15 triệu đồng'),
(41, 1, 'MyTour - Kỳ Nghỉ Trong Mơ', 'MyTour cần KOLs để quảng bá dịch vụ đặt phòng. KOLs tham gia sẽ:\r\n- Tạo vlog \"Staycation cùng MyTour\"\r\n- Review 3 khách sạn 5 sao tại Việt Nam\r\n- Chia sẻ kinh nghiệm đặt phòng giá tốt\r\n- Dùng hashtag #MyTour #KỳNghỉTrongMơ\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 80.000 lượt xem\r\n- Thu hút 25.000 lượt tương tác\r\n- Tăng lượt đặt phòng 30%\r\n- Đạt 5.000 lượt chia sẻ', '2025-08-01', 'Instagram, Youtube, Facebook', 'Hà Nội, Sài Gòn, Đà Nẵng', 12, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Voucher khách sạn 5 sao, 20 triệu đồng'),
(42, 2, 'Nestlé - Vị Ngon Từ Thiên Nhiên', 'Nestlé cần KOLs để quảng bá dòng sản phẩm organic mới. KOLs tham gia sẽ:\r\n- Tạo video nấu ăn sử dụng sản phẩm Nestlé\r\n- Review độ ngon và lợi ích sức khỏe\r\n- Chia sẻ tips chế biến món ăn nhanh chóng\r\n- Dùng hashtag #NestléVietnam #VịNgonTừThiênNhiên\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 65.000 lượt xem\r\n- Thu hút 20.000 lượt tương tác\r\n- Tăng nhận diện thương hiệu 15%\r\n- Đạt 3.500 lượt chia sẻ', '2025-06-15', 'Youtube, Facebook, TikTok', 'Hà Nội, Sài Gòn', 10, 'Ẩm thực', 'campaign/83/avatar_image.jpeg', '50K+', 'Bộ sản phẩm Nestlé cao cấp, 10 triệu đồng'),
(43, 3, 'Oppo - Chụp Đẹp Mọi Khoảnh Khắc', 'Oppo cần KOLs công nghệ và nhiếp ảnh để quảng bá smartphone mới. KOLs tham gia sẽ:\r\n- Review chi tiết camera và tính năng chụp ảnh\r\n- Tạo bộ ảnh \"Một ngày với Oppo\"\r\n- So sánh chất lượng ảnh với các thiết bị khác\r\n- Dùng hashtag #OPPOVietnam #ChụpĐẹpMọiKhoảnhKhắc\r\nYêu cầu chiến dịch:\r\n- Content đạt tối thiểu 180.000 lượt xem\r\n- Thu hút 45.000 lượt tương tác\r\n- Tăng lượt truy cập website 25%\r\n- Đạt 9.000 lượt chia sẻ', '2025-06-20', 'Instagram, Youtube, TikTok', 'Hà Nội, Sài Gòn', 6, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'Smartphone Oppo mới nhất, 20 triệu đồng'),
(44, 4, 'Hội An Discovery - Phố Cổ Lung Linh', 'Công ty du lịch cần KOLs để quảng bá tour Hội An cao cấp. KOLs tham gia sẽ:\r\n- Tạo vlog khám phá Hội An về đêm\r\n- Review các điểm tham quan và ẩm thực nổi tiếng\r\n- Chia sẻ trải nghiệm làm đèn lồng và ẩm thực truyền thống\r\n- Dùng hashtag #HộiAn #PhốCổLungLinh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 85.000 lượt xem\r\n- Thu hút 28.000 lượt tương tác\r\n- Tăng lượt đặt tour 22%\r\n- Đạt 6.000 lượt chia sẻ', '2025-06-25', 'Youtube, Instagram', 'Đà Nẵng', 10, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Tour du lịch Hội An - Đà Nẵng, 15 triệu đồng'),
(45, 5, 'MoMo - Thanh Toán Thông Minh', 'MoMo cần KOLs để quảng bá tính năng ví điện tử mới. KOLs tham gia sẽ:\r\n- Hướng dẫn sử dụng các tính năng mới của MoMo\r\n- Chia sẻ trải nghiệm thanh toán không tiền mặt\r\n- Tạo thử thách \"Một ngày không dùng tiền mặt\"\r\n- Dùng hashtag #MoMo #ThanhToánThôngMinh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 100.000 lượt xem\r\n- Thu hút 30.000 lượt tương tác\r\n- Tăng lượt tải app 30%\r\n- Đạt 7.000 lượt chia sẻ', '2025-07-01', 'Facebook, Instagram, TikTok', 'Hà Nội, Sài Gòn, Đà Nẵng', 15, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', '25 triệu đồng'),
(46, 6, 'Tiki - Mua Sắm Không Giới Hạn', 'Tiki cần KOLs để quảng bá nền tảng thương mại điện tử. KOLs tham gia sẽ:\r\n- Tạo video mở hộp \"TikiNOW unboxing\"\r\n- Review tốc độ giao hàng và chất lượng sản phẩm\r\n- Chia sẻ mẹo săn sale hiệu quả trên Tiki\r\n- Dùng hashtag #Tiki #MuaSắmKhôngGiớiHạn\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 120.000 lượt xem\r\n- Thu hút 35.000 lượt tương tác\r\n- Tăng lượt truy cập app 20%\r\n- Đạt 8.000 lượt chia sẻ', '2025-07-05', 'Youtube, Facebook, TikTok', 'Hà Nội, Sài Gòn', 10, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '100K+', 'Voucher mua sắm 15 triệu đồng'),
(47, 7, 'Mercedes-Benz - Sang Trọng Đẳng Cấp', 'Mercedes-Benz cần KOLs để quảng bá dòng xe mới. KOLs tham gia sẽ:\r\n- Review chi tiết nội thất và tính năng công nghệ\r\n- Trải nghiệm lái xe trên các cung đường đẹp\r\n- Chia sẻ cảm nhận về động cơ và khả năng vận hành\r\n- Dùng hashtag #MercedesBenzVN #SangTrọngĐẳngCấp\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 300.000 lượt xem\r\n- Thu hút 70.000 lượt tương tác\r\n- Tăng lượt đăng ký lái thử 35%\r\n- Đạt 15.000 lượt chia sẻ', '2025-07-10', 'Youtube, Facebook', 'Hà Nội, Sài Gòn', 5, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '500K+', 'Được sử dụng xe Mercedes 2 tháng, 50 triệu đồng'),
(48, 8, 'Phú Quốc Tour - Thiên Đường Nhiệt Đới', 'Công ty du lịch cần KOLs để quảng bá tour Phú Quốc cao cấp. KOLs tham gia sẽ:\r\n- Tạo vlog khám phá các bãi biển và resort đẳng cấp\r\n- Review trải nghiệm lặn biển và khám phá đảo\r\n- Chia sẻ ẩm thực đặc trưng và lịch trình chi tiết\r\n- Dùng hashtag #PhúQuốc #ThiênĐườngNhiệtĐới\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 90.000 lượt xem\r\n- Thu hút 30.000 lượt tương tác\r\n- Tăng lượt đặt tour 28%\r\n- Đạt 7.000 lượt chia sẻ', '2025-07-15', 'Youtube, Instagram, Facebook', 'Sài Gòn, Cần Thơ', 12, 'Du lịch', 'campaign/83/avatar_image.jpeg', '100K+', 'Tour du lịch Phú Quốc 5 sao, 20 triệu đồng'),
(49, 9, 'Netflix Vietnam - Nội Dung Đỉnh Cao', 'Netflix cần KOLs để quảng bá series phim Việt Nam mới. KOLs tham gia sẽ:\r\n- Review không spoil nội dung phim\r\n- Tạo video reaction khi xem phim\r\n- Tổ chức thảo luận trực tuyến về phim\r\n- Dùng hashtag #NetflixVietnam #NộiDungĐỉnhCao\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 200.000 lượt xem\r\n- Thu hút 50.000 lượt tương tác\r\n- Tăng lượt đăng ký Netflix 20%\r\n- Đạt 12.000 lượt chia sẻ', '2025-07-20', 'Youtube, TikTok, Instagram', 'Hà Nội, Sài Gòn', 8, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '500K+', '40 triệu đồng, 2 năm Netflix Premium'),
(50, 10, 'VinFast - Xe Điện Thông Minh', 'VinFast cần KOLs để quảng bá dòng xe điện mới. KOLs tham gia sẽ:\r\n- Review chi tiết nội thất và tính năng công nghệ\r\n- Trải nghiệm lái xe trên các cung đường đẹp\r\n- Chia sẻ cảm nhận về động cơ và khả năng vận hành\r\n- Dùng hashtag #VinFast #XeĐiệnThôngMinh\r\nYêu cầu chiến dịch:\r\n- Video đạt tối thiểu 250.000 lượt xem\r\n- Thu hút 60.000 lượt tương tác\r\n- Tăng lượt đăng ký lái thử 30%\r\n- Đạt 14.000 lượt chia sẻ', '2025-07-25', 'Youtube, Facebook', 'Hà Nội, Sài Gòn', 5, 'Công nghệ', 'campaign/83/avatar_image.jpeg', '500K+', 'Được sử dụng xe VinFast 2 tháng, 50 triệu đồng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `CampaignApplication`
--

CREATE TABLE `CampaignApplication` (
  `application_id` int(11) NOT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL,
  `apply_campaign_reason` mediumtext COLLATE utf8mb4_unicode_ci,
  `work_location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `application_date` date DEFAULT NULL,
  `resume_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` tinyint(1) NOT NULL DEFAULT '0',
  `similarity_score` float DEFAULT NULL,
  `explanation` mediumtext COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

INSERT INTO `CampaignApplication` (`application_id`, `influencer_id`, `campaign_id`, `apply_campaign_reason`, `work_location`, `application_date`, `resume_file`, `state`, `similarity_score`, `explanation`) VALUES
(1, 1, 1, 'Tôi là một YouTuber chuyên về ẩm thực và du lịch. Tôi đã từng tham gia nhiều chiến dịch quảng cáo với các thương hiệu lớn như VinFast, Grab, và Shopee. Tôi tin rằng với kinh nghiệm của mình, tôi sẽ giúp chiến dịch của bạn đạt hiệu quả cao nhất.', 'Hà Nội', '2025-04-01', 'https://tvkband-s3bucket.s3.ap-southeast-1.amazonaws.com/campaign/65/cv/cv_79.pdf', 0, 95.37, 'TungVlog có độ phù hợp 95.37% với chiến dịch nhờ kinh nghiệm hợp tác với các thương hiệu lớn và nội dung liên quan đến du lịch, ẩm thực—lĩnh vực dễ dàng kết hợp với sản phẩm chăm sóc da. Dù chưa đạt yêu cầu về lượng người theo dõi, anh có tỷ lệ tương tác 5.98%, số lượt thích, bình luận, và chia sẻ ấn tượng, cho thấy khả năng lan tỏa nội dung tốt. Điều này giúp chiến dịch tăng mức độ nhận diện thương hiệu và tiếp cận đúng đối tượng quan tâm đến làm đẹp.'),
(2, 2, 1, 'Tôi là một TikToker nổi tiếng với hơn 200.000 người theo dõi. Tôi đã từng tham gia nhiều chiến dịch quảng cáo với các thương hiệu lớn như VinFast, Grab, và Shopee. Tôi tin rằng với kinh nghiệm của mình, tôi sẽ giúp chiến dịch của bạn đạt hiệu quả cao nhất.', 'Sài Gòn', '2025-04-02', 'https://tvkband-s3bucket.s3.ap-southeast-1.amazonaws.com/campaign/65/cv/cv_79.pdf', 0, 96.94, 'HuongFoodie có độ phù hợp 96.94% với chiến dịch nhờ sở hữu lượng theo dõi lớn (359.300 người) và kinh nghiệm quảng bá cho các thương hiệu lớn. Với tổng lượt xem, lượt thích và lượt chia sẻ vượt xa yêu cầu, cô có khả năng tạo ra nội dung viral, giúp nâng cao nhận diện thương hiệu. Dù tỷ lệ tương tác 3.83% chưa quá cao, nhưng nhờ tệp người theo dõi rộng và nội dung ẩm thực dễ kết hợp với làm đẹp, HuongFoodie vẫn là lựa chọn mạnh mẽ cho chiến dịch.'),
(3, 3, 1, 'Tôi là một Instagrammer chuyên về thể thao và fitness. Tôi đã từng tham gia nhiều chiến dịch quảng cáo với các thương hiệu lớn như VinFast, Grab, và Shopee. Tôi tin rằng với kinh nghiệm của mình, tôi sẽ giúp chiến dịch của bạn đạt hiệu quả cao nhất.', 'Toàn quốc', '2025-04-03', 'https://tvkband-s3bucket.s3.ap-southeast-1.amazonaws.com/campaign/65/cv/cv_79.pdf', 0, 93.38, 'DucTech có độ phù hợp 93.38% với chiến dịch nhờ sở hữu lượng theo dõi lớn (268.700 người) và tỷ lệ tương tác 5.76%, cho thấy khả năng thu hút người xem tốt. Tuy nhiên, nội dung tập trung vào thể thao và fitness có thể không hoàn toàn phù hợp với sản phẩm chăm sóc da. Dù vậy, làn da khỏe mạnh cũng là mối quan tâm của người yêu thể thao, giúp mở rộng tệp khách hàng tiềm năng. Với kinh nghiệm quảng bá thương hiệu lớn, DucTech vẫn có thể mang lại hiệu quả cho chiến dịch.'),
(4, 4, 1, 'Tôi là một YouTuber chuyên về ẩm thực và du lịch. Tôi đã từng tham gia nhiều chiến dịch quảng cáo với các thương hiệu lớn như Be, Lazada. Tôi tin rằng với kinh nghiệm của mình, tôi sẽ giúp chiến dịch của bạn đạt hiệu quả cao nhất.', 'Hà Nội', '2025-04-01', 'https://tvkband-s3bucket.s3.ap-southeast-1.amazonaws.com/campaign/65/cv/cv_79.pdf', 0, NULL, NULL);
--
-- Cấu trúc bảng cho bảng `CampaignMilestone`
--


--
-- Cấu trúc bảng cho bảng `CampaignMilestone`
--

CREATE TABLE `CampaignMilestone` (
  `campaign_id` int(11) DEFAULT NULL,
  `milestone_start_date` date DEFAULT NULL,
  `milestone_end_date` date DEFAULT NULL,
  `milestone_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `milestoneNum` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `CampaignMilestone`
--

INSERT INTO `CampaignMilestone` (`campaign_id`, `milestone_start_date`, `milestone_end_date`, `milestone_title`, `milestoneNum`) VALUES
(1, '2025-03-31', '2025-04-06', 'Đăng ký chiến dịch', 1),
(2, '2025-04-12', '2025-04-29', 'Nhận sản phẩm & tạo nội dung ', 2),
(3, '2025-04-30', '2025-05-29', 'Đánh giá & thanh toán', 3),
(4, '2025-05-09', '2025-05-16', 'Đăng ký & xét duyệt KOL', 4),
(5, '2025-05-17', '2025-05-30', 'Chia sẻ trải nghiệm', 5),
(6, '2025-05-31', '2025-05-31', 'Công bố KOL xuất sắc & trao thưởng', 6),
(7, '2025-03-19', '2025-03-26', 'Tuyển chọn KOL', 7),
(8, '2025-03-30', '2025-04-29', 'Quay video trải nghiệm', 8),
(9, '2025-04-30', '2025-05-07', ' Công bố KOL chiến thắng & nhận thưởng', 9),
(10, '2025-03-10', '2025-03-17', 'Đăng ký & xét duyệt KOL', 10),
(11, '2025-03-18', '2025-04-18', 'Chia sẻ trải nghiệm', 11),
(12, '2025-04-25', '2025-05-02', 'Công bố KOL chiến thắng & nhận thưởng', 12),
(13, '2025-03-15', '2025-03-22', 'Tuyển chọn KOLs', 13),
(14, '2025-03-23', '2025-04-23', 'Nhận sản phẩm & tạo nội dung', 14),
(15, '2025-04-24', '2025-05-25', 'Đánh giá & thanh toán', 15),
(16, '2025-06-30', '2025-07-07', 'Đăng ký chiến dịch', 16),
(17, '2025-07-08', '2025-08-08', 'Nhận sản phẩm & tạo nội dung', 17),
(18, '2025-08-09', '2025-08-30', 'Đánh giá & thanh toán', 18),
(19, '2025-03-30', '2025-04-06', 'Đăng ký chiến dịch', 19),
(20, '2025-04-07', '2025-05-07', 'Nhận sản phẩm & tạo nội dung', 20),
(21, '2025-05-08', '2025-06-08', 'Đánh giá & thanh toán', 21),
(22, '2025-03-25', '2025-04-01', 'Tuyển chọn KOLs', 22),
(23, '2025-04-02', '2025-05-02', 'KOLs tạo nội dung', 23),
(24, '2025-04-05', '2025-05-05', ' Đánh giá và công bố kết quả', 24),
(25, '2025-04-03', '2025-04-10', 'Tuyển chọn KOLs', 25),
(26, '2025-03-11', '2025-05-11', 'KOLs tạo nội dung', 26),
(27, '2025-05-12', '2025-05-25', 'Công bố người thắng cuộc', 27),
(28, '2025-04-15', '2025-04-22', 'Tuyển chọn KOLs', 28),
(29, '2025-04-23', '2025-05-30', 'KOLs trải nghiệm và tạo nội dung', 29),
(30, '2025-05-31', '2025-06-29', 'Công bố kết quả', 30),
(31, '2025-04-27', '2025-05-04', 'Đăng ký chiến dịch', 31),
(32, '2025-05-05', '2025-06-05', 'Nhận sản phẩm & tạo nội dung', 32),
(33, '2025-06-06', '2025-06-29', 'Đánh giá & thanh toán', 33),
(34, '2025-03-12', '2025-03-19', 'Đăng ký chiến dịch', 34),
(35, '2025-03-20', '2025-04-20', 'Nhận sản phẩm & tạo nội dung', 35),
(36, '2025-05-21', '2025-06-17', 'Đánh giá & thanh toán', 36),
(37, '2025-05-01', '2025-05-08', 'Tuyển chọn KOLs', 37),
(38, '2025-05-09', '2025-06-09', 'Nhận sản phẩm & tạo nội dung', 38),
(39, '2025-06-10', '2025-06-30', 'Công bố bài đăng xuất sắc nhất', 39),
(40, '2025-03-14', '2025-03-21', 'Đăng ký tham gia', 40),
(41, '2025-03-22', '2025-04-23', 'Nhận sản phẩm & thử thách vận động', 41),
(42, '2025-04-24', '2025-05-20', 'Công bố người thắng cuộc', 42),
(43, '2025-05-07', '2025-05-14', 'uyển chọn KOLs', 43),
(44, '2025-05-15', '2025-06-15', 'Trải nghiệm & sáng tạo nội dung', 44),
(45, '2025-06-16', '2025-06-30', 'Công bố người thắng cuộc', 45),
(46, '2025-08-01', '2025-08-08', 'Đăng ký tham gia', 46),
(47, '2025-08-09', '2025-09-09', 'Nhận sản phẩm & tạo nội dung', 47),
(48, '2025-09-10', '2025-09-30', 'Công bố video ấn tượng nhất', 48),
(49, '2025-03-13', '2025-03-20', 'Tuyển chọn KOLs', 49),
(50, '2025-03-21', '2025-04-21', 'Quay video thử thách Red Bull', 50),
(50, '2025-04-22', '2025-05-14', 'Công bố người thắng cuộc', 51),
(49, '2025-03-12', '2025-03-19', 'Đăng ký chiến dịch', 52),
(48, '2025-03-20', '2025-04-20', 'KOLs tạo nội dung', 53),
(47, '2025-05-21', '2025-06-19', ' Đánh giá và công bố kết quả', 54),
(46, '2025-03-12', '2025-03-19', 'Đăng ký chiến dịch', 55),
(45, '2025-03-20', '2025-04-20', 'KOLs tạo nội dung', 56),
(44, '2025-05-21', '2025-06-19', ' Đánh giá và công bố kết quả', 57),
(43, '2025-03-12', '2025-03-19', 'Đăng ký chiến dịch', 58),
(42, '2025-03-20', '2025-04-20', 'KOLs tạo nội dung', 59),
(41, '2025-05-21', '2025-06-19', ' Đánh giá và công bố kết quả', 60),
(40, '2025-03-11', '2025-03-18', 'Đăng ký chiến dịch', 61),
(39, '2025-03-19', '2025-04-19', 'KOLs tạo nội dung', 62),
(38, '2025-05-20', '2025-06-18', ' Đánh giá và công bố kết quả', 63),
(37, '2025-03-14', '2025-03-22', 'test', 64),
(36, '2025-03-04', '2025-03-19', 'test', 65);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `CampaignSavelist`
--

CREATE TABLE `CampaignSavelist` (
  `savelist_id` int(11) NOT NULL,
  `influencer_id` int(11) NOT NULL,
  `campaign_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `InfluencerAccount`
--

CREATE TABLE `InfluencerAccount` (
  `influencer_id` int(11) NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nick_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `InfluencerAccount`
--

INSERT INTO `InfluencerAccount` (`influencer_id`, `name`, `nick_name`, `email`, `password`, `phone_number`) VALUES
(1, 'Nguyễn Văn Tùng', 'TungVlog', 'tungvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0912345678'),
(2, 'Trần Thị Hương', 'HuongFoodie', 'huongfoodie@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0987654321'),
(3, 'Lê Minh Đức', 'DucTech', 'ductech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0909123456'),
(4, 'Phạm Thị Lan Anh', 'LanAnhBeauty', 'lananh@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0978123456'),
(5, 'Vũ Quang Huy', 'HuySports', 'huysports@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0932123456'),
(6, 'Đặng Ngọc Mai', 'MaiTravel', 'maitravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0976123456'),
(7, 'Hoàng Văn Minh', 'MinhFashion', 'minhfashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0923123456'),
(8, 'Ngô Thị Thanh', 'ThanhFood', 'thanhfood@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0934123456'),
(9, 'Bùi Quốc Việt', 'VietGadgets', 'vietgadgets@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0945123456'),
(10, 'Trịnh Thị Hà', 'HaCosmetics', 'hacosmetics@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0989123456'),
(11, 'Đinh Công Nam', 'NamTravel', 'namtravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0967123456'),
(12, 'Lý Thị Ngọc', 'NgocStyle', 'ngocstyle@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0924123456'),
(13, 'Dương Văn Thắng', 'ThangTech', 'thangtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0936123456'),
(14, 'Cao Thị Linh', 'LinhBeauty', 'linhbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0947123456'),
(15, 'Đỗ Văn Hùng', 'HungFitness', 'hungfitness@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0921123456'),
(16, 'Hồ Thị Trang', 'TrangFood', 'trangfood@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0931123456'),
(17, 'Chu Văn Khánh', 'KhanhTech', 'khanhtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0956123456'),
(18, 'Mai Thị Hồng', 'HongFashion', 'hongfashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0912345987'),
(19, 'Võ Thanh Tùng', 'TungExplorer', 'tungexplorer@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0912876543'),
(20, 'Phan Thị Mỹ Linh', 'LinhLifestyle', 'linhlifestyle@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0987612345'),
(21, 'Trần Quốc Bảo', 'BaoTechie', 'baotechie@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0909678912'),
(22, 'Nguyễn Thị Hồng Nhung', 'NhungBeauty', 'nhungbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0978234567'),
(23, 'Lê Văn Hoàng', 'HoangSport', 'hoangsport@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0932987654'),
(24, 'Đoàn Thị Thanh Tâm', 'TamTravel', 'tamtravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0976345678'),
(25, 'Huỳnh Minh Khoa', 'KhoaFashion', 'khoafashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0923456789'),
(26, 'Bùi Thị Ngọc Trâm', 'TramCooking', 'tramcooking@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0934567890'),
(27, 'Nguyễn Văn Thành', 'ThanhGamer', 'thanhgamer@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0945678901'),
(28, 'Vũ Thị Thúy Hằng', 'HangMakeup', 'hangmakeup@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0989012345'),
(29, 'Phạm Minh Hiếu', 'HieuAdventure', 'hieuadventure@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0967890123'),
(30, 'Trương Ngọc Ánh', 'AnhTrendy', 'anhtrendy@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0924567890'),
(31, 'Hoàng Minh Tuấn', 'TuanReviews', 'tuanreviews@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0936789012'),
(32, 'Đặng Thu Thảo', 'ThaoGlam', 'thaoglam@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0947890123'),
(33, 'Mai Xuân Thịnh', 'ThinhFitness', 'thinhfitness@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0921234567'),
(34, 'Lý Thị Bích Ngọc', 'NgocDelicious', 'ngocdelicious@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0931456789'),
(35, 'Đinh Văn Long', 'LongTech', 'longtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0956789012'),
(36, 'Chu Thị Hương Giang', 'GiangChic', 'giangchic@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0912987654'),
(37, 'Nguyễn Thị Kim Chi', 'ChiGourmet', 'chigourmet@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0913567890'),
(38, 'Trần Văn Hòa', 'HoaActive', 'hoaactive@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0987345612'),
(39, 'Lê Thị Thu Hà', 'HaStyle', 'hastyle@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0909345678'),
(40, 'Phạm Văn Đức', 'DucDigital', 'ducdigital@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0978567891'),
(41, 'Hoàng Thị Lan', 'LanBeauty', 'lanbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0932678912'),
(42, 'Vũ Đình Quân', 'QuanTravel', 'quantravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0976891234'),
(43, 'Đặng Minh Tuấn', 'TuanTrend', 'tuantrend@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0923912345'),
(44, 'Ngô Thanh Thảo', 'ThaoFoodie', 'thaofoodie@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0934123678'),
(45, 'Bùi Anh Dũng', 'DungTech', 'dungtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0945234789'),
(46, 'Trịnh Hoài Thu', 'ThuSkin', 'thuskin@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0989345890'),
(47, 'Đinh Hồng Sơn', 'SonAdventure', 'sonadventure@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0967456901'),
(48, 'Lý Tú Anh', 'AnhFashion', 'anhfashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0924567012'),
(49, 'Dương Hải Long', 'LongGaming', 'longgaming@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0936678123'),
(50, 'Cao Mai Phương', 'PhuongMakeup', 'phuongmakeup@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0947789234'),
(51, 'Đỗ Xuân Bách', 'BachFit', 'bachfit@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0921890345'),
(52, 'Hồ Thị Hương', 'HuongCook', 'huongcook@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0931901456'),
(53, 'Chu Đức Thịnh', 'ThinhGeek', 'thinhgeek@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0956012567'),
(54, 'Mai Thị Huyền', 'HuyenChic', 'huyenchic@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '0912123678'),
(55, 'Nguyễn Văn An', 'AnVlog', 'anvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '3627843789'),
(56, 'Trần Minh Khang', 'KhangReview', 'khangreview@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '1091575208'),
(57, 'Lê Thị Hạnh', 'HanhBeauty', 'hanhbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '9621304493'),
(58, 'Đặng Quang Duy', 'DuySport', 'duysport@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7512024543'),
(59, 'Phạm Hoàng Anh', 'HoangFashion', 'hoangfashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '8669134808'),
(60, 'Vũ Thị Trang', 'TrangFood', 'trangfood@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '4481835130'),
(61, 'Bùi Đức Thành', 'ThanhTech', 'thanhtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6770325990'),
(62, 'Hoàng Mỹ Linh', 'LinhMakeup', 'linhmakeup@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7792871061'),
(63, 'Trần Bảo Châu', 'ChauTravel', 'chautravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2102467414'),
(64, 'Nguyễn Hải Nam', 'NamGaming', 'namgaming@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '1278619481'),
(65, 'Đỗ Thu Thảo', 'ThaoFitness', 'thaofitness@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2196761886'),
(66, 'Lý Hoàng Long', 'LongGadget', 'longgadget@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7609417961'),
(67, 'Cao Ngọc Bảo', 'BaoFashion', 'baofashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7044480579'),
(68, 'Tô Quang Minh', 'MinhVlog', 'minhvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7390081388'),
(69, 'Hồ Thanh Hương', 'HuongCuisine', 'huongcuisine@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '4909986132'),
(70, 'Nguyễn Văn Sơn', 'SonReview', 'sonreview@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '3453285106'),
(71, 'Trịnh Ngọc Lan', 'LanStyle', 'lanstyle@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6145723936'),
(72, 'Nguyễn Thanh Phúc', 'PhucSport', 'phucsport@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '5594560209'),
(73, 'Lê Hoàng Yến', 'YenBeauty', 'yenbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '8465901657'),
(74, 'Phan Quốc Hùng', 'HungTech', 'hungtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6823184511'),
(75, 'Mai Xuân Tùng', 'TungFood', 'tungfood@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '8096088852'),
(76, 'Đặng Hữu Đức', 'DucGamer', 'ducgamer@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '915272031'),
(77, 'Lý Thanh Duy', 'DuyTravel', 'duytravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '5023563202'),
(78, 'Bùi Hồng Ngọc', 'NgocMakeup', 'ngocmakeup@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2489885101'),
(79, 'Trương Thế Anh', 'AnhFitness', 'anhfitness@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6236332211'),
(80, 'Ngô Thanh Hằng', 'HangReview', 'hangreview@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '3750448612'),
(81, 'Phạm Bảo Lâm', 'LamStyle', 'lamstyle@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '8257115742'),
(82, 'Đỗ Vân Khánh', 'KhanhCuisine', 'khanhcuisine@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '9497677039'),
(83, 'Cao Hoàng Minh', 'MinhTech', 'minhtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '1617440133'),
(84, 'Tô Thanh Tùng', 'TungVlog', 'tungvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '9297130822'),
(85, 'Nguyễn Văn An', 'AnVlog', 'anvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2570527657'),
(86, 'Trần Minh Khang', 'KhangReview', 'khangreview@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '1228042321'),
(87, 'Lê Thị Hạnh', 'HanhBeauty', 'hanhbeauty@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6061508244'),
(88, 'Đặng Quang Duy', 'DuySport', 'duysport@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '7355185658'),
(89, 'Phạm Hoàng Anh', 'HoangFashion', 'hoangfashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '3935235545'),
(90, 'Vũ Thị Trang', 'TrangFood', 'trangfood@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '1779555889'),
(91, 'Bùi Đức Thành', 'ThanhTech', 'thanhtech@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '8313220341'),
(92, 'Hoàng Mỹ Linh', 'LinhMakeup', 'linhmakeup@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2382704502'),
(93, 'Trần Bảo Châu', 'ChauTravel', 'chautravel@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '4915763139'),
(94, 'Nguyễn Hải Nam', 'NamGaming', 'namgaming@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '9773504169'),
(95, 'Đỗ Thu Thảo', 'ThaoFitness', 'thaofitness@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2582815984'),
(96, 'Lý Hoàng Long', 'LongGadget', 'longgadget@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6752472947'),
(97, 'Cao Ngọc Bảo', 'BaoFashion', 'baofashion@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2691325464'),
(98, 'Tô Quang Minh', 'MinhVlog', 'minhvlog@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6918349437'),
(99, 'Hồ Thanh Hương', 'HuongCuisine', 'huongcuisine@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '2620686676'),
(100, 'Nguyễn Văn Sơn', 'SonReview', 'sonreview@gmail.com', '$2a$10$A3nKE/ZWU5.BeHie1PRDxuoM1DoEIXkIt.VnxPbBL8ws4dyoE4/la', '6137975313');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `InfluencerProfile`
--

CREATE TABLE `InfluencerProfile` (
  `influencer_id` int(11) NOT NULL,
  `avatar_image` mediumtext COLLATE utf8mb4_unicode_ci,
  `background_image` mediumtext COLLATE utf8mb4_unicode_ci,
  `biography` mediumtext COLLATE utf8mb4_unicode_ci,
  `experience_field` mediumtext COLLATE utf8mb4_unicode_ci,
  `work_location` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ratings_star` int(11) DEFAULT NULL,
  `num_of_joined_campaign` int(11) DEFAULT NULL,
  `tiktok_url` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `InfluencerProfile`
--

INSERT INTO `InfluencerProfile` (`influencer_id`, `avatar_image`, `background_image`, `biography`, `experience_field`, `work_location`, `ratings_star`, `num_of_joined_campaign`, `tiktok_url`) VALUES
(1, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Tôi là một travel blogger với niềm đam mê khám phá những địa điểm mới và trải nghiệm văn hóa độc đáo.', 'Du lịch', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@trungx555'),
(2, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Foodie chuyên review các nhà hàng và quán ăn ngon ở Sài Gòn, đặc biệt là món ăn đường phố.', 'Ẩm thực', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@auaudouyin'),
(3, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia công nghệ với kinh nghiệm 5 năm review sản phẩm điện tử, smartphone và máy tính.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@quangtran9284'),
(4, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Beauty blogger chia sẻ kinh nghiệm về mỹ phẩm và cách chăm sóc da phù hợp với phụ nữ Việt Nam.', 'Mỹ phẩm', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@thibanglaixecaugiayhn'),
(5, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Vlogger thể thao với chuyên môn về fitness và lối sống lành mạnh, động viên mọi người rèn luyện sức khỏe.', 'Thể thao', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@thapcamtivisports'),
(6, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Người đam mê du lịch bụi, thích khám phá những điểm đến hoang sơ và ít người biết đến.', 'Du lịch', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@hoigym88'),
(7, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách hiện đại và độc đáo, luôn cập nhật xu hướng thời trang mới nhất.', 'Thời trang', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@laptopgamingtranhanh'),
(8, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia ẩm thực với niềm đam mê nấu ăn và khám phá công thức mới từ khắp nơi trên thế giới.', 'Ẩm thực', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@tvtv6789'),
(9, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Tech reviewer với kiến thức chuyên sâu về gadget và thiết bị công nghệ cao cấp.', 'Công nghệ', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@phamphapp'),
(10, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia về mỹ phẩm hữu cơ và thiên nhiên, hướng dẫn cách chăm sóc da an toàn.', 'Mỹ phẩm', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@sattarcbf'),
(11, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Blogger du lịch với kinh nghiệm khám phá các di sản văn hóa và thiên nhiên Việt Nam.', 'Du lịch', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@hjvtg56'),
(12, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Stylist chuyên nghiệp với kinh nghiệm tư vấn phong cách cho nhiều người nổi tiếng.', 'Thời trang', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@viets.bamboo'),
(13, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia đánh giá phần mềm và ứng dụng trên các nền tảng di động.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@huyentrangmutat'),
(14, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Beauty blogger chuyên về makeup và hướng dẫn các kỹ thuật trang điểm cơ bản và nâng cao.', 'Mỹ phẩm', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@sazairr'),
(15, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình với kinh nghiệm xây dựng chế độ tập luyện và dinh dưỡng.', 'Thể thao', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@genz.slay'),
(16, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Food blogger với đam mê nấu ăn và khám phá các món ăn truyền thống Việt Nam.', 'Ẩm thực', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@billiards1234'),
(17, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia công nghệ với kiến thức sâu rộng về trí tuệ nhân tạo và các xu hướng công nghệ mới.', 'Công nghệ', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@fnews_pickleball'),
(18, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách thời trang đường phố và các xu hướng thời trang quốc tế.', 'Thời trang', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@namcodon.21.yenbai'),
(19, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Travel blogger chuyên khám phá các điểm đến ít người biết đến và chia sẻ kinh nghiệm du lịch tiết kiệm.', 'Du lịch', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@kixutuancongpc'),
(20, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Lifestyle blogger với phong cách sống tối giản và bền vững, chia sẻ nhiều mẹo sống xanh.', 'Tiêu dùng', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@motbadminton'),
(21, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Reviewer công nghệ chuyên về các thiết bị IoT và nhà thông minh với nhiều năm kinh nghiệm.', 'Công nghệ', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(22, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Beauty blogger chuyên về skincare và review các sản phẩm dưỡng da Hàn Quốc, Nhật Bản.', 'Mỹ phẩm', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(23, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia thể thao với kinh nghiệm thi đấu chuyên nghiệp và huấn luyện nhiều năm.', 'Thể thao', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(24, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Travel blogger chuyên về du lịch văn hóa và lịch sử, khám phá các di sản thế giới.', 'Du lịch', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(25, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách thời trang unisex và cá tính, đã tham gia nhiều sự kiện thời trang.', 'Thời trang', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(26, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Foodie chuyên về nấu ăn tại nhà, chia sẻ nhiều công thức nấu ăn đơn giản và ngon miệng.', 'Ẩm thực', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(27, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Game streamer với cộng đồng fan hùng hậu, chuyên về các game FPS và battle royale.', 'Công nghệ', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(28, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Makeup artist chuyên nghiệp với nhiều kinh nghiệm làm việc với các thương hiệu mỹ phẩm nổi tiếng.', 'Mỹ phẩm', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(29, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Blogger du lịch mạo hiểm, chuyên về các hoạt động ngoài trời như leo núi, trekking, lặn biển.', 'Du lịch', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(30, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách tối giản và thanh lịch, chuyên về thời trang công sở.', 'Thời trang', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(31, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Tech reviewer với nhiều năm kinh nghiệm trong lĩnh vực công nghệ, từng làm việc cho nhiều tạp chí công nghệ.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(32, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Beauty blogger chuyên về makeup và làm đẹp, với nhiều kinh nghiệm trong ngành thời trang.', 'Mỹ phẩm', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(33, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình với chứng chỉ quốc tế, chuyên về tập luyện hiệu quả và dinh dưỡng thể thao.', 'Thể thao', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(34, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Food blogger chuyên về ẩm thực truyền thống Việt Nam và fusion, từng có kinh nghiệm làm việc tại nhiều nhà hàng.', 'Ẩm thực', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(35, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia phân tích và đánh giá các sản phẩm công nghệ mới, có kiến thức sâu rộng về phần cứng máy tính.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(36, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách thời trang độc đáo và sáng tạo, thường xuyên thử nghiệm các xu hướng mới.', 'Thời trang', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(37, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Food blogger chuyên về ẩm thực quốc tế, đặc biệt là các món ăn châu Á và fusion.', 'Ẩm thực', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(38, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Sports enthusiast với niềm đam mê các môn thể thao ngoài trời và phiêu lưu.', 'Thể thao', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(39, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách vintage và retro, luôn tìm kiếm những món đồ độc đáo.', 'Thời trang', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(40, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Digital marketer và công nghệ enthusiast, luôn cập nhật những xu hướng công nghệ mới nhất.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(41, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Beauty blogger chuyên về mỹ phẩm tự nhiên và hữu cơ, chia sẻ nhiều tips chăm sóc da.', 'Mỹ phẩm', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(42, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Travel blogger với kinh nghiệm du lịch backpacking và khám phá các điểm đến off-the-beaten-path.', 'Du lịch', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(43, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion influencer đam mê các xu hướng thời trang đường phố và streetwear.', 'Thời trang', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(44, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Food reviewer với tình yêu dành cho ẩm thực đường phố và các quán ăn bình dân ngon.', 'Ẩm thực', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(45, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Tech reviewer chuyên về smartphone và thiết bị di động, có kiến thức sâu về phần cứng.', 'Công nghệ', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(46, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Skincare enthusiast với chuyên môn về các sản phẩm dưỡng da Hàn Quốc và Nhật Bản.', 'Mỹ phẩm', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(47, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Adventure blogger chuyên về các hoạt động ngoài trời như hiking, camping và trải nghiệm thiên nhiên.', 'Du lịch', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(48, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion stylist với kinh nghiệm làm việc trong ngành thời trang và các sự kiện thời trang lớn.', 'Thời trang', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(49, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Gaming streamer với cộng đồng người theo dõi lớn, chuyên về các game online và esports.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(50, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Makeup artist với nhiều năm kinh nghiệm, chuyên về trang điểm dự tiệc và sự kiện đặc biệt.', 'Mỹ phẩm', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(51, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fitness trainer với chuyên môn về workout hiệu quả tại nhà và dinh dưỡng lành mạnh.', 'Thể thao', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(52, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Cooking vlogger với đam mê nấu ăn, chuyên về các món ăn gia đình và công thức đơn giản.', 'Ẩm thực', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(53, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Geek tech reviewer chuyên về các gadget mới nhất và đánh giá chi tiết về hiệu năng.', 'Công nghệ', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(54, 'influencer/78/avatar_image.jpeg', 'influencer/78/background_image.jpeg', 'Fashion blogger với phong cách thời trang tối giản và sang trọng, hướng đến sustainable fashion.', 'Thời trang', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(55, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Blogger du lịch ghi lại những điểm đến tuyệt đẹp và trải nghiệm văn hóa.', 'Công nghệ', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(56, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia làm đẹp chia sẻ mẹo chăm sóc da và trang điểm.', 'Ẩm thực, Thời trang', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(57, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người đam mê công nghệ, mang đến những bài đánh giá về thiết bị mới nhất.', 'Thời trang, Công nghệ', 'Hà Nội, Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(58, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Công nghệ, Tiêu dùng, Thời trang', 'Sài Gòn, Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(59, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Tiêu dùng, Du lịch', 'Cần Thơ, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(60, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia mạng xã hội giúp các thương hiệu phát triển trực tuyến.', 'Ẩm thực, Công nghệ, Tiêu dùng', 'Cần Thơ, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(61, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình giúp mọi người đạt được mục tiêu sức khỏe.', 'Ẩm thực', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(62, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Mỹ phẩm', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(63, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Tiêu dùng', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(64, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Du lịch, Thời trang, Mỹ phẩm', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(65, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình giúp mọi người đạt được mục tiêu sức khỏe.', 'Tiêu dùng', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(66, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Tiêu dùng', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(67, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người hâm mộ thể thao chuyên cập nhật các sự kiện lớn và mẹo tập luyện.', 'Công nghệ, Thời trang', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(68, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Thời trang, Du lịch, Công nghệ', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(69, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Du lịch, Mỹ phẩm', 'Cần Thơ, Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(70, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Tiêu dùng, Ẩm thực', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(71, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Tín đồ ẩm thực khám phá những món ăn ngon từ khắp nơi trên thế giới.', 'Thể thao', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(72, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Tín đồ ẩm thực khám phá những món ăn ngon từ khắp nơi trên thế giới.', 'Du lịch, Mỹ phẩm', 'Cần Thơ, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(73, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia mạng xã hội giúp các thương hiệu phát triển trực tuyến.', 'Tiêu dùng', 'Đà Nẵng, Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(74, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người hâm mộ thể thao chuyên cập nhật các sự kiện lớn và mẹo tập luyện.', 'Thời trang, Du lịch', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(75, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Tín đồ ẩm thực khám phá những món ăn ngon từ khắp nơi trên thế giới.', 'Công nghệ, Ẩm thực, Tiêu dùng', 'Hà Nội, Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(76, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Doanh nhân chia sẻ những bài học kinh doanh và câu chuyện thành công.', 'Mỹ phẩm', 'Đà Nẵng, Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(77, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình giúp mọi người đạt được mục tiêu sức khỏe.', 'Công nghệ, Tiêu dùng, Du lịch', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(78, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Ẩm thực', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(79, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia mạng xã hội giúp các thương hiệu phát triển trực tuyến.', 'Tiêu dùng, Du lịch, Công nghệ', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(80, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Blogger du lịch ghi lại những điểm đến tuyệt đẹp và trải nghiệm văn hóa.', 'Thời trang', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(81, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia làm đẹp chia sẻ mẹo chăm sóc da và trang điểm.', 'Thể thao', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(82, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người đam mê công nghệ, mang đến những bài đánh giá về thiết bị mới nhất.', 'Ẩm thực', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(83, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Tín đồ ẩm thực khám phá những món ăn ngon từ khắp nơi trên thế giới.', 'Mỹ phẩm', 'Sài Gòn, Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(84, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình giúp mọi người đạt được mục tiêu sức khỏe.', 'Công nghệ, Mỹ phẩm, Tiêu dùng', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(85, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Ẩm thực', 'Đà Nẵng, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(86, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Doanh nhân chia sẻ những bài học kinh doanh và câu chuyện thành công.', 'Mỹ phẩm, Thể thao, Tiêu dùng', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(87, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Doanh nhân chia sẻ những bài học kinh doanh và câu chuyện thành công.', 'Ẩm thực, Tiêu dùng, Thời trang', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(88, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Thể thao', 'Hà Nội, Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(89, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia làm đẹp chia sẻ mẹo chăm sóc da và trang điểm.', 'Thời trang', 'Cần Thơ, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(90, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Nhà sáng tạo nội dung đam mê chia sẻ về thời trang và phong cách sống.', 'Thể thao', 'Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(91, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người đam mê công nghệ, mang đến những bài đánh giá về thiết bị mới nhất.', 'Du lịch', 'Đà Nẵng, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(92, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người đam mê công nghệ, mang đến những bài đánh giá về thiết bị mới nhất.', 'Thể thao', 'Sài Gòn, Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(93, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Doanh nhân chia sẻ những bài học kinh doanh và câu chuyện thành công.', 'Du lịch, Thời trang', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(94, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia làm đẹp chia sẻ mẹo chăm sóc da và trang điểm.', 'Mỹ phẩm', 'Cần Thơ', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(95, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Blogger du lịch ghi lại những điểm đến tuyệt đẹp và trải nghiệm văn hóa.', 'Mỹ phẩm, Du lịch, Ẩm thực', 'Sài Gòn, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(96, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia làm đẹp chia sẻ mẹo chăm sóc da và trang điểm.', 'Tiêu dùng, Ẩm thực, Du lịch', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(97, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Huấn luyện viên thể hình giúp mọi người đạt được mục tiêu sức khỏe.', 'Thời trang, Du lịch, Tiêu dùng', 'Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(98, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Streamer game chơi những trò chơi mới nhất và thịnh hành.', 'Tiêu dùng, Ẩm thực, Mỹ phẩm', 'Sài Gòn', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(99, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Người hâm mộ thể thao chuyên cập nhật các sự kiện lớn và mẹo tập luyện.', 'Thể thao', 'Sài Gòn, Hà Nội', 0, 0, 'https://www.tiktok.com/@mixigaming'),
(100, 'influencer/78/background_image.jpeg', 'influencer/78/background_image.jpeg', 'Chuyên gia mạng xã hội giúp các thương hiệu phát triển trực tuyến.', 'Du lịch, Công nghệ, Mỹ phẩm', 'Cần Thơ, Đà Nẵng', 0, 0, 'https://www.tiktok.com/@mixigaming');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `InfluencerSavelist`
--

CREATE TABLE `InfluencerSavelist` (
  `savelist_id` int(11) NOT NULL,
  `influencer_id` int(11) NOT NULL,
  `business_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ReviewTask`
--

CREATE TABLE `ReviewTask` (
  `review_id` int(11) NOT NULL,
  `business_id` int(11) DEFAULT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `task_id` int(11) DEFAULT NULL,
  `comment_text` mediumtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `Task`
--

CREATE TABLE `Task` (
  `task_id` int(11) NOT NULL,
  `campaign_id` int(11) NOT NULL,
  `business_id` int(11) NOT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `title` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `time_deadline` datetime DEFAULT NULL,
  `creation_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `uploaded_files` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tiktok_data`
--

CREATE TABLE `tiktok_data` (
  `id` int(11) NOT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `followers` float DEFAULT NULL,
  `num_views` float DEFAULT NULL,
  `num_likes` float DEFAULT NULL,
  `num_comments` float DEFAULT NULL,
  `num_shares` float DEFAULT NULL,
  `engagement_rate` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tiktok_data`
--

INSERT INTO `tiktok_data` (`id`, `influencer_id`, `name`, `followers`, `num_views`, `num_likes`, `num_comments`, `num_shares`, `engagement_rate`) VALUES
(1, 1, 'trungx555', 21200,	815570,	256300,	8970,	9786,	5.98),
(2, 2, 'auaudouyin', 359300,	76157000,	19500000,	682500,	913884,	3.83),
(3, 3, 'quangtran9284', 268700,	24552400,	9400000,	329000,	294628,	5.76),
(4, 4, 'thibanglaixecaugiayhn', 23400,	3455520,	934100,	32693,	41466,	5.13),
(5, 5, 'thapcamtivisports', 81800,	22089100,	5700000,	199500,	265070,	4.37),
(6, 6, 'hoigym88', 324200,	31963400,	13900000,	486500,	383561,	6.41),
(7, 7, 'laptopgamingtranhanh', 41200,	1937290,	788200,	27587,	23247,	7.18),
(8, 8, 'tvtv6789', 56000,	6239330,	1800000,	63000,	74872,	5.02),
(9, 9, 'phamphapp', 87700,	16473600,	7300000,	255500,	197683,	7.28),
(10, 10, 'sattarcbf', 39200,	4454110,	1300000,	45500,	53449,	5.25),
(11, 11, 'hjvtg56', 2769,	364201,	105000,	3675,	4370,	6.92),
(12, 12, 'viets.bamboo', 5203,	645905,	223700,	7829,	7750,	7.64),
(13, 13, 'huyentrangmutat', 165300,	8383960,	2400000,	84000,	100608,	4.54),
(14, 14, 'sazairr', 20000,	10295900,	2600000,	91000,	123551,	4.89),
(15, 15, 'genz.slay', 1773,	1068390,	344000,	12040,	12820,	8.14),
(16, 16, 'billiards1234', 11400,	1132800,	474000,	16590,	13593,	8.39),
(17, 17, 'fnews_pickleball', 5503,	739524,	189000,	6615,	8874,	5.68),
(18, 18, 'namcodon.21.yenbai', 59500,	2905240,	1200000,	42000,	34862,	7.04),
(19, 19, 'kixutuancongpc', 1382,	672065,	275600,	9646,	8064,	10.62),
(20, 20, 'motbadminton', 69200,	3817720,	1400000,	49000,	45812,	6.2),
(21, 21, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(22, 22, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(23, 23, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(24, 24, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(25, 25, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(26, 26, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(27, 27, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(28, 28, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(29, 29, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(30, 30, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(31, 31, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(32, 32, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(33, 33, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(34, 34, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(35, 35, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(36, 36, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(37, 37, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(38, 38, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(39, 39, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(40, 40, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(41, 41, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(42, 42, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(43, 43, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(44, 44, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(45, 45, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(46, 46, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(47, 47, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(48, 48, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(49, 49, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(50, 50, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(51, 51, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(52, 52, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(53, 53, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(54, 54, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(55, 55, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(56, 56, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(57, 57, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(58, 58, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(59, 59, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(60, 60, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(61, 61, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(62, 62, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(63, 63, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(64, 64, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(65, 65, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(66, 66, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(67, 67, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(68, 68, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(69, 69, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(70, 70, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(71, 71, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(72, 72, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(73, 73, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(74, 74, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(75, 75, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(76, 76, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(77, 77, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(78, 78, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(79, 79, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(80, 80, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(81, 81, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(82, 82, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(83, 83, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(84, 84, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(85, 85, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(86, 86, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(87, 87, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(88, 88, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(89, 89, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(90, 90, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(91, 91, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(92, 92, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(93, 93, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(94, 94, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(95, 95, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(96, 96, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(97, 97, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(98, 98, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(99, 99, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17),
(100, 100, 'mixigaming', 7200000, 746039000, 260500000, 9117500, 8952470, 4.17);


-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `WorkUpload`
--

CREATE TABLE `WorkUpload` (
  `upload_id` int(11) NOT NULL,
  `influencer_id` int(11) DEFAULT NULL,
  `campaign_id` int(11) DEFAULT NULL,
  `work_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` mediumtext COLLATE utf8mb4_unicode_ci,
  `upload_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `AcceptedApplication`
--
ALTER TABLE `AcceptedApplication`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `influencer_id` (`influencer_id`),
  ADD KEY `campaign_id` (`campaign_id`);

--
-- Chỉ mục cho bảng `BusinessAccount`
--
ALTER TABLE `BusinessAccount`
  ADD PRIMARY KEY (`business_id`);

--
-- Chỉ mục cho bảng `BusinessProfile`
--
ALTER TABLE `BusinessProfile`
  ADD PRIMARY KEY (`business_id`);

--
-- Chỉ mục cho bảng `Campaign`
--
ALTER TABLE `Campaign`
  ADD PRIMARY KEY (`campaign_id`);

--
-- Chỉ mục cho bảng `CampaignApplication`
--
ALTER TABLE `CampaignApplication`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `fk_campaign_application_influencer` (`influencer_id`),
  ADD KEY `fk_campaign_application_campaign` (`campaign_id`);

--
-- Chỉ mục cho bảng `CampaignMilestone`
--
ALTER TABLE `CampaignMilestone`
  ADD PRIMARY KEY (`milestoneNum`),
  ADD KEY `campaign_id` (`campaign_id`);

--
-- Chỉ mục cho bảng `CampaignSavelist`
--
ALTER TABLE `CampaignSavelist`
  ADD PRIMARY KEY (`savelist_id`),
  ADD KEY `influencer_id` (`influencer_id`),
  ADD KEY `campaign_id` (`campaign_id`);

--
-- Chỉ mục cho bảng `InfluencerAccount`
--
ALTER TABLE `InfluencerAccount`
  ADD PRIMARY KEY (`influencer_id`);

--
-- Chỉ mục cho bảng `InfluencerProfile`
--
ALTER TABLE `InfluencerProfile`
  ADD PRIMARY KEY (`influencer_id`);

--
-- Chỉ mục cho bảng `InfluencerSavelist`
--
ALTER TABLE `InfluencerSavelist`
  ADD PRIMARY KEY (`savelist_id`),
  ADD KEY `influencer_id` (`influencer_id`),
  ADD KEY `business_id` (`business_id`);

--
-- Chỉ mục cho bảng `ReviewTask`
--
ALTER TABLE `ReviewTask`
  ADD PRIMARY KEY (`review_id`),
  ADD KEY `business_id` (`business_id`),
  ADD KEY `influencer_id` (`influencer_id`),
  ADD KEY `task_id` (`task_id`);

--
-- Chỉ mục cho bảng `Task`
--
ALTER TABLE `Task`
  ADD PRIMARY KEY (`task_id`),
  ADD KEY `fk_campaign` (`campaign_id`),
  ADD KEY `fk_business` (`business_id`),
  ADD KEY `fk_influencer` (`influencer_id`);

--
-- Chỉ mục cho bảng `tiktok_data`
--
ALTER TABLE `tiktok_data`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `WorkUpload`
--
ALTER TABLE `WorkUpload`
  ADD PRIMARY KEY (`upload_id`),
  ADD KEY `influencer_id` (`influencer_id`),
  ADD KEY `campaign_id` (`campaign_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `AcceptedApplication`
--
ALTER TABLE `AcceptedApplication`
  MODIFY `application_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `BusinessAccount`
--
ALTER TABLE `BusinessAccount`
  MODIFY `business_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `Campaign`
--
ALTER TABLE `Campaign`
  MODIFY `campaign_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `CampaignApplication`
--
ALTER TABLE `CampaignApplication`
  MODIFY `application_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `CampaignMilestone`
--
ALTER TABLE `CampaignMilestone`
  MODIFY `milestoneNum` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `CampaignSavelist`
--
ALTER TABLE `CampaignSavelist`
  MODIFY `savelist_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `InfluencerAccount`
--
ALTER TABLE `InfluencerAccount`
  MODIFY `influencer_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `InfluencerSavelist`
--
ALTER TABLE `InfluencerSavelist`
  MODIFY `savelist_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `Task`
--
ALTER TABLE `Task`
  MODIFY `task_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `tiktok_data`
--
ALTER TABLE `tiktok_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
