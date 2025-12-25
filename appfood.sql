

CREATE TABLE `food` (
  `food_id` int NOT NULL AUTO_INCREMENT,
  `food_name` varchar(50) ,
  `image` varchar(255) ,
  `price` float ,
  `desciption` varchar(255) ,
  `type_id` int ,
  PRIMARY KEY (`food_id`),
  KEY `type_id` (`type_id`))
  
  CREATE TABLE `food_type` (
  `type_id` int NOT NULL AUTO_INCREMENT,
  `type_name` varchar(50) ,
  PRIMARY KEY (`type_id`))
  
  CREATE TABLE `like_res` (
  `like_res_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int ,
  `res_id` int ,
  `date_like` datetime ,
  `dis_like` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`like_res_id`),
  KEY `user_id` (`user_id`),
  KEY `res_id` (`res_id`))
  
  CREATE TABLE `orders` (
  `orders_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int ,
  `food_id` int ,
  `amount` int ,
  `code` varchar(50) ,
  `arr_sub_id` varchar(255) ,
  PRIMARY KEY (`orders_id`),
  KEY `user_id` (`user_id`),
  KEY `food_id` (`food_id`))
  
  CREATE TABLE `rate_res` (
  `rate_res_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int ,
  `res_id` int ,
  `amount` int ,
  `date_rate` datetime ,
  PRIMARY KEY (`rate_res_id`),
  KEY `user_id` (`user_id`),
  KEY `res_id` (`res_id`))
  
  CREATE TABLE `restaurant` (
  `res_id` int NOT NULL AUTO_INCREMENT,
  `res_name` varchar(50) ,
  `image` varchar(255) ,
  `desciption` varchar(255) ,
  PRIMARY KEY (`res_id`))
  
  CREATE TABLE `sub_food` (
  `sub_id` int NOT NULL AUTO_INCREMENT,
  `sub_name` varchar(50) ,
  `sub_price` float ,
  `food_id` int ,
  PRIMARY KEY (`sub_id`),
  KEY `food_id` (`food_id`))
  
  CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(50) ,
  `email` varchar(50) ,
  `password` varchar(255) ,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`))
  
  
  INSERT INTO `food` (`food_name`, `image`, `price`, `desciption`, `type_id`) VALUES
('Burger bò', 'burger_bo.jpg', 45000, 'Burger bò phô mai', 1),
('Pizza hải sản', 'pizza_haisan.jpg', 120000, 'Pizza hải sản phô mai', 2),
('Mì Ý sốt bò', 'mi_y_bo.jpg', 75000, 'Mì Ý sốt bò bằm', 2),
('Gà rán', 'ga_ran.jpg', 50000, 'Gà rán giòn cay', 1),
('Trà sữa trân châu', 'tra_sua.jpg', 30000, 'Trà sữa truyền thống', 3),
('Cà phê sữa', 'ca_phe_sua.jpg', 25000, 'Cà phê sữa đá', 3),
('Bún bò Huế', 'bun_bo.jpg', 60000, 'Bún bò Huế cay', 4),
('Phở bò', 'pho_bo.jpg', 55000, 'Phở bò tái nạm', 4);

INSERT INTO `food_type` (`type_id`, `type_name`) VALUES
(1, 'Món chính'),
(2, 'Ăn nhanh'),
(3, 'Đồ uống'),
(4, 'Tráng miệng'),
(5, 'Hải sản'),
(6, 'Chay');


INSERT INTO `like_res` (`user_id`, `res_id`, `date_like`, `dis_like`) VALUES
(1, 1, '2025-01-10 10:15:00', 0),
(2, 1, '2025-01-10 11:20:00', 0),
(3, 2, '2025-01-11 09:05:00', 1),
(1, 3, '2025-01-12 18:30:00', 0),
(4, 2, '2025-01-13 20:10:00', 0),
(5, 3, '2025-01-14 12:45:00', 1);

INSERT INTO `orders` (`user_id`, `food_id`, `amount`, `code`, `arr_sub_id`) VALUES
(1, 3, 2, 'ORD001', '1,2'),
(2, 5, 1, 'ORD002', '2'),
(3, 1, 4, 'ORD003', '1,3'),
(1, 2, 1, 'ORD004', NULL),
(4, 4, 3, 'ORD005', '2,4');

INSERT INTO `rate_res` (`user_id`, `res_id`, `amount`, `date_rate`) VALUES
(1, 1, 5, '2025-01-05 10:30:00'),
(2, 1, 4, '2025-01-06 12:15:00'),
(3, 2, 3, '2025-01-07 18:45:00'),
(1, 3, 5, '2025-01-08 20:10:00'),
(4, 2, 4, '2025-01-09 09:00:00'),
(5, 3, 2, '2025-01-10 14:25:00');

INSERT INTO `restaurant` (`res_name`, `image`, `desciption`) VALUES
('Nhà hàng Phố Việt', 'pho_viet.jpg', 'Chuyên món ăn truyền thống Việt Nam'),
('Pizza Corner', 'pizza_corner.jpg', 'Pizza và món Âu phong cách Ý'),
('Hải Sản Biển Xanh', 'hai_san.jpg', 'Hải sản tươi sống mỗi ngày'),
('Quán Cơm Gia Đình', 'com_gia_dinh.jpg', 'Cơm nhà đậm vị truyền thống'),
('BBQ Street', 'bbq_street.jpg', 'Đồ nướng than hoa phong cách đường phố'),
('Veggie Life', 'veggie_life.jpg', 'Ẩm thực chay lành mạnh');

INSERT INTO `sub_food` (`sub_name`, `sub_price`, `food_id`) VALUES
('Thêm phô mai', 10000, 1),
('Thêm trứng', 8000, 1),
('Thêm xúc xích', 12000, 2),
('Thêm thịt bò', 20000, 3),
('Thêm rau', 5000, 4),
('Thêm tôm', 25000, 5);

INSERT INTO `users` (`full_name`, `email`, `password`) VALUES
('Nguyễn Văn A', 'a@gmail.com', '123456'),
('Nguyễn Văn B', 'b@gmail.com', '123456'),
('Nguyễn Văn C', 'c@gmail.com', '123456'),
('Trần Thị D', 'd@gmail.com', '123456'),
('Lê Văn E', 'e@gmail.com', '123456');