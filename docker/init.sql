-- 摄影公司预约平台数据库初始化脚本

-- 用户表
CREATE TABLE IF NOT EXISTS `user` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `phone` VARCHAR(20) UNIQUE,
  `email` VARCHAR(255),
  `wechat_openid` VARCHAR(100) UNIQUE,
  `name` VARCHAR(100),
  `avatar_url` VARCHAR(500),
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_phone (phone),
  INDEX idx_wechat_openid (wechat_openid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- 摄影师表
CREATE TABLE IF NOT EXISTS `photographer` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `bio` TEXT,
  `avatar_url` VARCHAR(500),
  `specialties` VARCHAR(500) COMMENT 'JSON数组',
  `rating` DECIMAL(3,2) DEFAULT 0,
  `total_orders` INT DEFAULT 0,
  `is_active` TINYINT(1) DEFAULT 1,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='摄影师表';

-- 服务分类表
CREATE TABLE IF NOT EXISTS `service_category` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `slug` VARCHAR(100) UNIQUE NOT NULL,
  `description` TEXT,
  `icon_url` VARCHAR(500),
  `sort_order` INT DEFAULT 0,
  INDEX idx_sort_order (sort_order)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='服务分类表';

-- 服务套餐表
CREATE TABLE IF NOT EXISTS `service_package` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `category_id` BIGINT,
  `name` VARCHAR(200) NOT NULL,
  `description` TEXT,
  `price` DECIMAL(10,2) NOT NULL,
  `deposit_amount` DECIMAL(10,2) NOT NULL,
  `duration_minutes` INT,
  `included_items` TEXT COMMENT 'JSON格式',
  `is_active` TINYINT(1) DEFAULT 1,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES service_category(id),
  INDEX idx_category_id (category_id),
  INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='服务套餐表';

-- 作品集表
CREATE TABLE IF NOT EXISTS `portfolio_work` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `category_id` BIGINT,
  `photographer_id` BIGINT,
  `title` VARCHAR(200),
  `description` TEXT,
  `cover_image_url` VARCHAR(500) NOT NULL,
  `images` TEXT COMMENT 'JSON数组',
  `tags` VARCHAR(500) COMMENT 'JSON数组',
  `view_count` INT DEFAULT 0,
  `favorite_count` INT DEFAULT 0,
  `is_featured` TINYINT(1) DEFAULT 0,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES service_category(id),
  FOREIGN KEY (photographer_id) REFERENCES photographer(id),
  INDEX idx_category_id (category_id),
  INDEX idx_is_featured (is_featured)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='作品集表';

-- 订单表
CREATE TABLE IF NOT EXISTS `order` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `order_number` VARCHAR(50) UNIQUE NOT NULL,
  `user_id` BIGINT,
  `package_id` BIGINT,
  `photographer_id` BIGINT,
  `status` VARCHAR(50) NOT NULL COMMENT 'PENDING_PAYMENT, CONFIRMED, IN_PROGRESS, COMPLETED, CANCELLED',
  `total_amount` DECIMAL(10,2) NOT NULL,
  `deposit_paid` DECIMAL(10,2) DEFAULT 0,
  `balance_paid` DECIMAL(10,2) DEFAULT 0,
  `booking_date` DATE NOT NULL,
  `booking_time_slot` VARCHAR(20) NOT NULL,
  `location` VARCHAR(500),
  `special_requirements` TEXT,
  `cancellation_reason` TEXT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at` DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES user(id),
  FOREIGN KEY (package_id) REFERENCES service_package(id),
  FOREIGN KEY (photographer_id) REFERENCES photographer(id),
  INDEX idx_user_id (user_id),
  INDEX idx_status (status),
  INDEX idx_booking_date (booking_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- 摄影师档期表
CREATE TABLE IF NOT EXISTS `photographer_schedule` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `photographer_id` BIGINT,
  `date` DATE NOT NULL,
  `time_slot` VARCHAR(20) NOT NULL,
  `is_available` TINYINT(1) DEFAULT 1,
  FOREIGN KEY (photographer_id) REFERENCES photographer(id),
  UNIQUE KEY uk_photographer_date_time (photographer_id, date, time_slot),
  INDEX idx_date (date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='摄影师档期表';

-- 支付记录表
CREATE TABLE IF NOT EXISTS `payment` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `order_id` BIGINT,
  `payment_type` VARCHAR(20) NOT NULL COMMENT 'DEPOSIT, BALANCE',
  `amount` DECIMAL(10,2) NOT NULL,
  `payment_method` VARCHAR(50) COMMENT 'ALIPAY, WECHAT, STRIPE',
  `transaction_id` VARCHAR(200),
  `status` VARCHAR(50) NOT NULL COMMENT 'PENDING, COMPLETED, FAILED, REFUNDED',
  `paid_at` DATETIME,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES `order`(id),
  INDEX idx_order_id (order_id),
  INDEX idx_transaction_id (transaction_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='支付记录表';

-- 用户收藏表
CREATE TABLE IF NOT EXISTS `user_favorite` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `user_id` BIGINT,
  `work_id` BIGINT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES user(id),
  FOREIGN KEY (work_id) REFERENCES portfolio_work(id),
  UNIQUE KEY uk_user_work (user_id, work_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户收藏表';

-- 优惠券表
CREATE TABLE IF NOT EXISTS `coupon` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `code` VARCHAR(50) UNIQUE NOT NULL,
  `discount_type` VARCHAR(20) NOT NULL COMMENT 'PERCENTAGE, FIXED',
  `discount_value` DECIMAL(10,2) NOT NULL,
  `min_order_amount` DECIMAL(10,2),
  `max_discount_amount` DECIMAL(10,2),
  `valid_from` DATETIME NOT NULL,
  `valid_until` DATETIME NOT NULL,
  `usage_limit` INT,
  `used_count` INT DEFAULT 0,
  `is_active` TINYINT(1) DEFAULT 1,
  INDEX idx_code (code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='优惠券表';

-- 用户优惠券表
CREATE TABLE IF NOT EXISTS `user_coupon` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `user_id` BIGINT,
  `coupon_id` BIGINT,
  `is_used` TINYINT(1) DEFAULT 0,
  `used_at` DATETIME,
  `order_id` BIGINT,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES user(id),
  FOREIGN KEY (coupon_id) REFERENCES coupon(id),
  FOREIGN KEY (order_id) REFERENCES `order`(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户优惠券表';

-- 管理员表
CREATE TABLE IF NOT EXISTS `admin_user` (
  `id` BIGINT PRIMARY KEY AUTO_INCREMENT,
  `username` VARCHAR(100) UNIQUE NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `role` VARCHAR(50) NOT NULL COMMENT 'SUPER_ADMIN, ADMIN, OPERATOR',
  `name` VARCHAR(100),
  `is_active` TINYINT(1) DEFAULT 1,
  `last_login_at` DATETIME,
  `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='管理员表';

-- 插入初始数据

-- 插入服务分类
INSERT INTO `service_category` (`name`, `slug`, `description`, `sort_order`) VALUES
('婚纱摄影', 'wedding', '专业婚纱摄影服务', 1),
('儿童摄影', 'children', '儿童写真、百天照、周岁照', 2),
('个人写真', 'portrait', '个人艺术照、形象照', 3),
('商业摄影', 'commercial', '产品拍摄、企业宣传照', 4),
('证件照', 'id-photo', '各类证件照拍摄', 5);

-- 插入摄影师
INSERT INTO `photographer` (`name`, `bio`, `specialties`, `rating`, `total_orders`, `is_active`) VALUES
('张伟', '10年婚纱摄影经验，擅长捕捉情感瞬间', '["wedding", "portrait"]', 4.9, 156, 1),
('李娜', '专注儿童摄影8年，善于与孩子沟通', '["children"]', 4.8, 203, 1),
('王强', '商业摄影专家，服务过多家知名品牌', '["commercial", "portrait"]', 4.7, 89, 1);

-- 插入服务套餐
INSERT INTO `service_package` (`category_id`, `name`, `description`, `price`, `deposit_amount`, `duration_minutes`, `included_items`) VALUES
(1, '经典婚纱套餐', '包含3套服装，50张精修照片，2个拍摄场景', 3999.00, 1000.00, 240, '{"photos": 50, "retouched": 50, "outfits": 3, "locations": 2}'),
(1, '豪华婚纱套餐', '包含5套服装，100张精修照片，3个拍摄场景，赠送相册', 6999.00, 2000.00, 360, '{"photos": 100, "retouched": 100, "outfits": 5, "locations": 3, "album": true}'),
(2, '儿童写真套餐', '包含2套服装，30张精修照片', 1299.00, 300.00, 120, '{"photos": 30, "retouched": 30, "outfits": 2}'),
(3, '个人写真套餐', '包含2套服装，20张精修照片', 999.00, 200.00, 90, '{"photos": 20, "retouched": 20, "outfits": 2}'),
(4, '商业产品拍摄', '20张产品照片，含后期处理', 1599.00, 500.00, 180, '{"photos": 20, "retouched": 20}');

-- 插入管理员账户 (密码: admin123, 使用BCrypt加密)
INSERT INTO `admin_user` (`username`, `password`, `role`, `name`, `is_active`) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 'SUPER_ADMIN', '系统管理员', 1);
