-- ============================================================================
-- TỆP 02: DỮ LIỆU MẪU (>= 30 DÒNG CHO CÁC BẢNG CHÍNH)
-- Chạy sau 01_ddl.sql
-- ============================================================================

BEGIN;

-- 1. NGUOI_DUNG (35 dòng: 20 Khách hàng, 8 Chủ nhà hàng, 7 Tài xế)
INSERT INTO nguoi_dung (ho_ten, email, so_dien_thoai, mat_khau_hash, vai_tro) VALUES
('Nguyễn Việt Cường',     'cuong.nv@gmail.com',   '0901000001', 'hash_kh_01', 'KhachHang'),
('Trần Minh Anh',         'anh.tm@gmail.com',     '0901000002', 'hash_kh_02', 'KhachHang'),
('Lê Thị Thu Hà',         'ha.ltt@gmail.com',     '0901000003', 'hash_kh_03', 'KhachHang'),
('Phạm Đức Long',         'long.pd@gmail.com',    '0901000004', 'hash_kh_04', 'KhachHang'),
('Hoàng Gia Huy',         'huy.hg@gmail.com',     '0901000005', 'hash_kh_05', 'KhachHang'),
('Vũ Ngọc Linh',          'linh.vn@gmail.com',    '0901000006', 'hash_kh_06', 'KhachHang'),
('Đặng Quang Minh',       'minh.dq@gmail.com',    '0901000007', 'hash_kh_07', 'KhachHang'),
('Bùi Thanh Thảo',        'thao.bt@gmail.com',    '0901000008', 'hash_kh_08', 'KhachHang'),
('Ngô Tuấn Hưng',         'hung.nt@gmail.com',    '0901000009', 'hash_kh_09', 'KhachHang'),
('Đỗ Hải Yến',            'yen.dh@gmail.com',     '0901000010', 'hash_kh_10', 'KhachHang'),
('Tống Đức Nguyên',       'nguyen.td@gmail.com',  '0901000011', 'hash_kh_11', 'KhachHang'),
('Nguyễn Xuân Thành Trung','trung.nxt@gmail.com', '0901000012', 'hash_kh_12', 'KhachHang'),
('Lý Hoàng Nam',          'nam.lh@gmail.com',     '0901000013', 'hash_kh_13', 'KhachHang'),
('Phan Mai Phương',       'phuong.pm@gmail.com',  '0901000014', 'hash_kh_14', 'KhachHang'),
('Trịnh Quốc Bảo',        'bao.tq@gmail.com',     '0901000015', 'hash_kh_15', 'KhachHang'),
('Dương Khánh Chi',       'chi.dk@gmail.com',     '0901000016', 'hash_kh_16', 'KhachHang'),
('Chu Văn Kiên',          'kien.cv@gmail.com',    '0901000017', 'hash_kh_17', 'KhachHang'),
('Mai Bảo Trâm',          'tram.mb@gmail.com',    '0901000018', 'hash_kh_18', 'KhachHang'),
('Tạ Hữu Phước',          'phuoc.th@gmail.com',   '0901000019', 'hash_kh_19', 'KhachHang'),
('Lưu Bích Ngọc',         'ngoc.lb@gmail.com',    '0901000020', 'hash_kh_20', 'KhachHang'),
-- Chủ nhà hàng (id 21..28)
('Nguyễn Văn Hùng',       'chuhan1@food.vn',      '0912000001', 'hash_nh_01', 'ChuNhaHang'),
('Trần Thị Lan',          'chuhan2@food.vn',      '0912000002', 'hash_nh_02', 'ChuNhaHang'),
('Lê Quốc Tuấn',          'chuhan3@food.vn',      '0912000003', 'hash_nh_03', 'ChuNhaHang'),
('Phạm Minh Khôi',        'chuhan4@food.vn',      '0912000004', 'hash_nh_04', 'ChuNhaHang'),
('Võ Thị Hạnh',           'chuhan5@food.vn',      '0912000005', 'hash_nh_05', 'ChuNhaHang'),
('Đinh Gia Bảo',          'chuhan6@food.vn',      '0912000006', 'hash_nh_06', 'ChuNhaHang'),
('Bùi Văn Sơn',           'chuhan7@food.vn',      '0912000007', 'hash_nh_07', 'ChuNhaHang'),
('Hoàng Thu Trang',       'chuhan8@food.vn',      '0912000008', 'hash_nh_08', 'ChuNhaHang'),
-- Tài xế (id 29..35)
('Nguyễn Văn Tài',        'taixe1@ship.vn',       '0983000001', 'hash_tx_01', 'TaiXe'),
('Trần Đức Thắng',        'taixe2@ship.vn',       '0983000002', 'hash_tx_02', 'TaiXe'),
('Lê Văn Dũng',           'taixe3@ship.vn',       '0983000003', 'hash_tx_03', 'TaiXe'),
('Phạm Thành Đạt',        'taixe4@ship.vn',       '0983000004', 'hash_tx_04', 'TaiXe'),
('Hoàng Văn Phong',       'taixe5@ship.vn',       '0983000005', 'hash_tx_05', 'TaiXe'),
('Vũ Minh Hiếu',          'taixe6@ship.vn',       '0983000006', 'hash_tx_06', 'TaiXe'),
('Đỗ Mạnh Cường',         'taixe7@ship.vn',       '0983000007', 'hash_tx_07', 'TaiXe');

-- 2. KHACH_HANG (20 dòng)
INSERT INTO khach_hang (ma_nguoi_dung, dia_chi_mac_dinh, hang_thanh_vien) VALUES
(1,  '12 Nghiêm Xuân Yêm, Hoàng Mai, Hà Nội', 'Vang'),
(2,  '45 Nguyễn Trãi, Thanh Xuân, Hà Nội',     'Bac'),
(3,  '88 Giải Phóng, Hai Bà Trưng, Hà Nội',    'KimCuong'),
(4,  '102 Kim Mã, Ba Đình, Hà Nội',            'Dong'),
(5,  '19 Cầu Giấy, Cầu Giấy, Hà Nội',          'Bac'),
(6,  '77 Chùa Bộc, Đống Đa, Hà Nội',           'Vang'),
(7,  '210 Lạc Long Quân, Tây Hồ, Hà Nội',      'Dong'),
(8,  '33 Phố Huế, Hoàn Kiếm, Hà Nội',          'Bac'),
(9,  '15 Xuân Thủy, Cầu Giấy, Hà Nội',         'Dong'),
(10, '64 Tôn Đức Thắng, Đống Đa, Hà Nội',      'Vang'),
(11, '09 Đại La, Hai Bà Trưng, Hà Nội',        'Bac'),
(12, '52 Nguyễn Xiển, Thanh Xuân, Hà Nội',     'Dong'),
(13, '120 Trần Duy Hưng, Cầu Giấy, Hà Nội',    'Vang'),
(14, '27 Đội Cấn, Ba Đình, Hà Nội',            'Dong'),
(15, '91 Minh Khai, Hai Bà Trưng, Hà Nội',     'Bac'),
(16, '14 Hồ Tùng Mậu, Nam Từ Liêm, Hà Nội',    'Dong'),
(17, '80 Nguyễn Văn Cừ, Long Biên, Hà Nội',    'Bac'),
(18, '55 Hoàng Quốc Việt, Cầu Giấy, Hà Nội',   'KimCuong'),
(19, '39 Lê Văn Lương, Thanh Xuân, Hà Nội',    'Dong'),
(20, '72 Linh Đàm, Hoàng Mai, Hà Nội',         'Bac');

-- 3. NHA_HANG (10 dòng - 1 chủ quán có thể quản lý nhiều quán)
INSERT INTO nha_hang (ma_nguoi_dung, ten_nha_hang, dia_chi, so_dien_thoai, gio_mo_cua, gio_dong_cua, trang_thai) VALUES
(21, 'Phở Thìn Bờ Hồ',         '61 Đinh Tiên Hoàng, Hoàn Kiếm, Hà Nội', '0243825111', '06:00', '22:00', 'DangMoCua'),
(21, 'Bún Chả Hàng Quạt',      '74 Hàng Quạt, Hoàn Kiếm, Hà Nội',       '0243825222', '09:00', '21:00', 'DangMoCua'),
(22, 'Cơm Tấm Sườn Cốt Lết',   '18 Nguyễn Xiển, Thanh Xuân, Hà Nội',    '0243825333', '08:00', '22:30', 'DangMoCua'),
(23, 'Trà Sữa Tocotoco TLU',   '280 Nghiêm Xuân Yêm, Hoàng Mai, Hà Nội','0243825444', '08:30', '23:00', 'DangMoCua'),
(24, 'Gà Rán Popeyes Cầu Giấy','112 Cầu Giấy, Cầu Giấy, Hà Nội',        '0243825555', '09:00', '22:00', 'DangMoCua'),
(25, 'Bánh Mì Hội An Phố',     '35 Chùa Bộc, Đống Đa, Hà Nội',          '0243825666', '06:30', '21:30', 'DangMoCua'),
(26, 'Bún Bò Huế Ngự Bình',    '95 Giải Phóng, Hai Bà Trưng, Hà Nội',   '0243825777', '07:00', '21:00', 'DangMoCua'),
(27, 'Pizza 4Ps Mini',         '142 Trần Duy Hưng, Cầu Giấy, Hà Nội',   '0243825888', '10:00', '22:30', 'DangMoCua'),
(28, 'Highlands Coffee Linh Đàm','12 Linh Đàm, Hoàng Mai, Hà Nội',      '0243825999', '07:00', '23:00', 'TamNghi'),
(28, 'Mì Cay Seoul Thanh Xuân','201 Nguyễn Trãi, Thanh Xuân, Hà Nội',   '0243825000', '09:30', '22:30', 'DangMoCua');

-- 4. TAI_XE (7 dòng)
INSERT INTO tai_xe (ma_nguoi_dung, bien_so_xe, loai_xe, trang_thai_san_sang) VALUES
(29, '29B1-11111', 'Xe máy Honda Wave',   'SanSang'),
(30, '29B1-22222', 'Xe máy Yamaha Sirius','DangGiao'),
(31, '29C1-33333', 'Xe máy Honda Vision', 'SanSang'),
(32, '29D1-44444', 'Xe máy VinFast Klara','DangGiao'),
(33, '29E1-55555', 'Xe máy Honda AirBlade','SanSang'),
(34, '29F1-66666', 'Xe máy Honda Lead',   'NgoaiTuyen'),
(35, '29G1-77777', 'Xe máy Yamaha Exciter','SanSang');

-- 5. DANH_MUC_MON (12 dòng - đệ quy 3 cấp)
INSERT INTO danh_muc_mon (ma_danh_muc_cha, ten_danh_muc, mo_ta) VALUES
(NULL, 'Món chính',       'Các món ăn no bữa chính'),      -- 1
(NULL, 'Đồ uống',         'Nước giải khát, trà, cà phê'),   -- 2
(NULL, 'Đồ ăn nhanh',     'Thức ăn nhanh, ăn vặt'),         -- 3
(NULL, 'Tráng miệng',     'Chè, bánh ngọt, kem'),           -- 4
(1,    'Cơm',             'Các món cơm văn phòng, cơm tấm'),-- 5
(1,    'Bún - Phở - Mì',  'Các món nước truyền thống'),     -- 6
(2,    'Trà sữa',         'Các loại trà sữa trân châu'),    -- 7
(2,    'Cà phê',          'Cà phê pha máy và pha phin'),     -- 8
(3,    'Gà rán & Pizza',  'Gà giòn, pizza các loại'),       -- 9
(3,    'Bánh mì',         'Bánh mì kẹp truyền thống'),      -- 10
(6,    'Phở & Bún bò',    'Nhánh con cấp 3 dưới Bún-Phở-Mì'),-- 11
(7,    'Trà sữa topping', 'Nhánh con cấp 3 dưới Trà sữa');  -- 12

-- 6. MON_AN (36 dòng >= 30)
INSERT INTO mon_an (ma_nha_hang, ma_danh_muc, ten_mon, don_gia, mo_ta, trang_thai_phuc_vu) VALUES
-- Nhà hàng 1: Phở Thìn
(1, 11, 'Phở bò tái lăn',          55000, 'Thịt bò xào lăn thơm ngậy', 'ConMon'),
(1, 11, 'Phở bò chín nạm',         50000, 'Nước dùng xương ninh 12h',  'ConMon'),
(1, 11, 'Phở đặc biệt đầy đủ',     70000, 'Tái, chín, gầu, gân',       'ConMon'),
(1, 3,  'Quẩy giòn (đĩa)',         10000, 'Quẩy nóng ăn kèm phở',      'ConMon'),
-- Nhà hàng 2: Bún Chả Hàng Quạt
(2, 6,  'Bún chả thịt nướng',      45000, 'Chả viên và chả miếng',     'ConMon'),
(2, 6,  'Bún chả đặc biệt + nem',  60000, 'Thêm 2 nem cua bể',         'ConMon'),
(2, 3,  'Nem cua bể rán giòn',     25000, 'Phần 2 chiếc',              'ConMon'),
-- Nhà hàng 3: Cơm Tấm
(3, 5,  'Cơm tấm sườn bì chả',     55000, 'Sườn nướng mật ong',        'ConMon'),
(3, 5,  'Cơm tấm sườn trứng ốp',   48000, 'Sườn cốt lết + trứng',      'ConMon'),
(3, 5,  'Cơm gà xối mỡ',           50000, 'Đùi gà góc tư giòn rụm',    'ConMon'),
(3, 2,  'Trà đá chanh',            10000, 'Giải khát',                 'ConMon'),
-- Nhà hàng 4: Trà sữa Tocotoco
(4, 12, 'Trà sữa trân châu Hoàng Gia', 38000, 'Size M kèm trân châu đen', 'ConMon'),
(4, 12, 'Trà sữa Panda 2 loại trân châu',42000,'Size L',                  'ConMon'),
(4, 7,  'Hồng trà kem phô mai',        45000, 'Macchiato mặn',            'ConMon'),
(4, 7,  'Trà dứa nhiệt đới',           39000, 'Trà trái cây tươi',        'HetMon'),
-- Nhà hàng 5: Gà rán Popeyes
(5, 9,  'Combo Gà giòn 2 miếng + Pepsi', 89000, 'Kèm khoai tây chiên vừa', 'ConMon'),
(5, 9,  'Burger Gà Cajun',               55000, 'Sốt cay nhẹ',             'ConMon'),
(5, 9,  'Gà không xương 5 miếng',        75000, 'Kèm sốt chấm',            'ConMon'),
(5, 4,  'Bánh quy bơ mật ong',           18000, 'Biscuit nóng',            'ConMon'),
-- Nhà hàng 6: Bánh mì Hội An
(6, 10, 'Bánh mì thập cẩm đặc biệt', 32000, 'Pate, thịt xá xíu, chả',   'ConMon'),
(6, 10, 'Bánh mì gà nướng sả',       28000, 'Thịt gà ướp sả ớt',         'ConMon'),
(6, 10, 'Bánh mì ốp la 2 trứng',     25000, 'Thêm bơ pate',              'ConMon'),
(6, 2,  'Sữa đậu nành nhà nấu',      15000, 'Ít đường',                  'ConMon'),
-- Nhà hàng 7: Bún Bò Huế
(7, 11, 'Bún bò Huế giò heo',        55000, 'Giò heo, chả cua, tiết',    'ConMon'),
(7, 11, 'Bún bò Huế tái nạm',        50000, 'Thịt bò thái mỏng',         'ConMon'),
(7, 11, 'Bún bò đặc biệt tô lớn',    68000, 'Full topping',              'ConMon'),
-- Nhà hàng 8: Pizza 4Ps Mini
(8, 9,  'Pizza Margherita 4 loại phô mai', 165000, 'Đế mỏng nướng củi', 'ConMon'),
(8, 9,  'Pizza Hải sản Pesto',             185000, 'Tôm, mực tươi',     'ConMon'),
(8, 1,  'Mì Ý sốt cua kem',                145000, 'Thịt cua tươi',     'ConMon'),
(8, 4,  'Panna Cotta xoài',                45000,  'Tráng miệng Ý',     'HetMon'),
-- Nhà hàng 9: Highlands
(9, 8,  'Phin Sữa Đá (M)',           39000, 'Cà phê truyền thống',       'ConMon'),
(9, 8,  'Bạc Xỉu Đá (M)',            39000, 'Nhiều sữa ít cà phê',       'ConMon'),
(9, 7,  'Trà Sen Vàng (M)',          45000, 'Hạt sen củ năng',           'ConMon'),
-- Nhà hàng 10: Mì Cay Seoul
(10, 6, 'Mì cay hải sản cấp độ 2',   59000, 'Tôm, mực, bò viên',         'ConMon'),
(10, 6, 'Mì cay bò Mỹ cấp độ 1',     55000, 'Thịt bò Mỹ thái lát',      'ConMon'),
(10, 3, 'Tokbokki phô mai',          45000, 'Bánh gạo Hàn Quốc',         'ConMon');

-- 7. KHUYEN_MAI (8 dòng)
INSERT INTO khuyen_mai (ma_code, loai_giam, gia_tri_giam, don_toi_thieu, ngay_bat_dau, ngay_ket_thuc, so_luot_toi_da, so_luot_da_dung) VALUES
('GIAM20K',    'SoTienCoDinh', 20000, 80000,  '2026-11-01', '2026-12-31', 500, 10),
('GIAM15PT',   'PhanTram',     15,    100000, '2026-11-01', '2026-12-31', 300, 8),
('FREESHIP15', 'SoTienCoDinh', 15000, 50000,  '2026-12-01', '2026-12-31', 1000,12),
('CHAOBAO',    'SoTienCoDinh', 30000, 120000, '2026-12-01', '2026-12-25', 200, 5),
('TRASUA10',   'PhanTram',     10,    60000,  '2026-12-01', '2026-12-31', 400, 6),
('VIP50K',     'SoTienCoDinh', 50000, 250000, '2026-12-01', '2026-12-31', 100, 2),
('HETHAN10',   'SoTienCoDinh', 10000, 40000,  '2026-10-01', '2026-10-31', 100, 100),
('TET2027',    'PhanTram',     20,    150000, '2026-12-15', '2027-01-31', 500, 0);

-- 8. DON_HANG (32 dòng >= 30; lưu ý QT-15: chỉ tài xế 2 và 4 đang DangGiao, mỗi người 1 đơn)
INSERT INTO don_hang (ma_khach_hang, ma_nha_hang, ma_tai_xe, ma_khuyen_mai, dia_chi_giao, thoi_gian_dat, phi_giao_hang, tong_tien, trang_thai_don, ly_do_huy) VALUES
(1,  1, 1, 1,    '12 Nghiêm Xuân Yêm, Hoàng Mai', '2026-12-01 08:15:00', 15000, 115000, 'HoanThanh', NULL),
(2,  2, 3, NULL, '45 Nguyễn Trãi, Thanh Xuân',     '2026-12-01 11:30:00', 15000, 120000, 'HoanThanh', NULL),
(3,  3, 5, 3,    '88 Giải Phóng, Hai Bà Trưng',    '2026-12-02 12:05:00', 15000, 110000, 'HoanThanh', NULL),
(4,  4, 1, 5,    '102 Kim Mã, Ba Đình',            '2026-12-02 15:20:00', 15000, 86400,  'HoanThanh', NULL),
(5,  5, 3, 2,    '19 Cầu Giấy, Cầu Giấy',          '2026-12-03 18:45:00', 18000, 138700, 'HoanThanh', NULL),
(6,  6, 5, NULL, '77 Chùa Bộc, Đống Đa',           '2026-12-03 07:30:00', 12000, 72000,  'HoanThanh', NULL),
(7,  7, 7, 1,    '210 Lạc Long Quân, Tây Hồ',      '2026-12-04 12:15:00', 20000, 105000, 'HoanThanh', NULL),
(8,  8, 1, 6,    '33 Phố Huế, Hoàn Kiếm',          '2026-12-04 19:00:00', 20000, 320000, 'HoanThanh', NULL),
(9,  10,3, 4,    '15 Xuân Thủy, Cầu Giấy',         '2026-12-05 18:30:00', 15000, 144000, 'HoanThanh', NULL),
(10, 1, 5, NULL, '64 Tôn Đức Thắng, Đống Đa',      '2026-12-05 08:50:00', 15000, 125000, 'HoanThanh', NULL),
(11, 3, 7, 3,    '09 Đại La, Hai Bà Trưng',        '2026-12-06 11:40:00', 15000, 105000, 'HoanThanh', NULL),
(12, 4, 1, NULL, '52 Nguyễn Xiển, Thanh Xuân',     '2026-12-06 14:10:00', 15000, 95000,  'HoanThanh', NULL),
(13, 5, 3, 2,    '120 Trần Duy Hưng, Cầu Giấy',    '2026-12-07 19:20:00', 18000, 157400, 'HoanThanh', NULL),
(14, 7, 5, NULL, '27 Đội Cấn, Ba Đình',            '2026-12-07 12:00:00', 15000, 120000, 'HoanThanh', NULL),
(15, 8, 7, 6,    '91 Minh Khai, Hai Bà Trưng',     '2026-12-08 20:00:00', 20000, 300000, 'HoanThanh', NULL),
(1,  4, 1, 5,    '12 Nghiêm Xuân Yêm, Hoàng Mai', '2026-12-09 15:00:00', 15000, 90600,  'HoanThanh', NULL),
(2,  5, 3, 1,    '45 Nguyễn Trãi, Thanh Xuân',     '2026-12-09 18:10:00', 15000, 139000, 'HoanThanh', NULL),
(3,  8, 5, 6,    '88 Giải Phóng, Hai Bà Trưng',    '2026-12-10 19:30:00', 20000, 320000, 'HoanThanh', NULL),
(16, 2, 7, NULL, '14 Hồ Tùng Mậu, Nam Từ Liêm',    '2026-12-11 11:50:00', 15000, 105000, 'HoanThanh', NULL),
(17, 6, 1, 3,    '80 Nguyễn Văn Cừ, Long Biên',    '2026-12-11 08:05:00', 15000, 60000,  'HoanThanh', NULL),
(18, 10,3, 4,    '55 Hoàng Quốc Việt, Cầu Giấy',   '2026-12-12 18:45:00', 15000, 144000, 'HoanThanh', NULL),
(19, 1, 5, NULL, '39 Lê Văn Lương, Thanh Xuân',    '2026-12-13 09:00:00', 15000, 125000, 'HoanThanh', NULL),
(20, 3, 7, 1,    '72 Linh Đàm, Hoàng Mai',         '2026-12-13 12:25:00', 15000, 100000, 'HoanThanh', NULL),
(1,  10,1, NULL, '12 Nghiêm Xuân Yêm, Hoàng Mai', '2026-12-14 19:15:00', 15000, 119000, 'HoanThanh', NULL),
(3,  4, 3, 5,    '88 Giải Phóng, Hai Bà Trưng',    '2026-12-15 16:00:00', 15000, 96000,  'HoanThanh', NULL),
-- Các đơn đang xử lý và đã hủy
(4,  2, 2, NULL, '102 Kim Mã, Ba Đình',            '2026-12-16 11:55:00', 15000, 105000, 'DangGiao',    NULL),
(5,  5, 4, 1,    '19 Cầu Giấy, Cầu Giấy',          '2026-12-16 12:02:00', 15000, 125000, 'DangGiao',    NULL),
(6,  1, 1, NULL, '77 Chùa Bộc, Đống Đa',           '2026-12-16 12:10:00', 15000, 125000, 'DangChuanBi', NULL),
(7,  3, NULL,NULL,'210 Lạc Long Quân, Tây Hồ',     '2026-12-16 12:12:00', 15000, 120000, 'ChoXacNhan',  NULL),
(8,  6, NULL,NULL,'33 Phố Huế, Hoàn Kiếm',         '2026-12-16 12:15:00', 12000, 72000,  'ChoXacNhan',  NULL),
(9,  7, NULL,NULL,'15 Xuân Thủy, Cầu Giấy',        '2026-12-14 10:00:00', 15000, 120000, 'DaHuy', 'Khách đặt nhầm địa chỉ giao hàng'),
(10, 4, NULL,NULL,'64 Tôn Đức Thắng, Đống Đa',     '2026-12-15 14:30:00', 15000, 91000,  'DaHuy', 'Nhà hàng quá tải tạm ngưng nhận đơn');

-- 9. CHI_TIET_DON_HANG (64 dòng >= 30, khớp đúng nhà hàng của mỗi đơn)
INSERT INTO chi_tiet_don_hang (ma_don_hang, ma_mon, so_luong, don_gia_dat, ghi_chu_mon) VALUES
(1,  1, 2, 50000, 'Không hành (giá cũ trước tăng)'), (1,  4, 1, 10000, NULL),
(2,  5, 2, 40000, 'Thêm nước chấm (giá cũ)'),         (2,  7, 1, 25000, NULL),
(3,  8, 2, 55000, NULL),
(4,  12,1, 38000, 'Ít đường 50%'),  (4,  13,1, 42000, 'Ít đá'),
(5,  16,1, 89000, 'Tương ớt nhiều'),(5,  17,1, 55000, NULL),
(6,  20,1, 32000, 'Không rau mùi'), (6,  21,1, 28000, NULL),
(7,  24,1, 55000, NULL),            (7,  25,1, 50000, 'Ít sa tế'),
(8,  27,1, 165000,NULL),            (8,  29,1, 145000,NULL),
(9,  34,2, 59000, 'Cấp độ 2'),      (9,  36,1, 45000, NULL),
(10, 1, 2, 55000, NULL),
(11, 8, 1, 55000, NULL),            (11, 9, 1, 48000, NULL),
(12, 12,1, 38000, NULL),            (12, 13,1, 42000, NULL),
(13, 16,1, 89000, NULL),            (13, 18,1, 75000, NULL),
(14, 24,1, 55000, NULL),            (14, 25,1, 50000, NULL),
(15, 28,1, 185000,NULL),            (15, 29,1, 145000,NULL),
(16, 13,2, 42000, '50% đá'),
(17, 16,1, 89000, NULL),            (17, 17,1, 55000, NULL),
(18, 27,2, 165000,'Cắt 8 miếng'),
(19, 5, 2, 45000, NULL),
(20, 20,1, 32000, NULL),            (20, 21,1, 28000, NULL),
(21, 34,2, 59000, NULL),            (21, 36,1, 45000, NULL),
(22, 2, 2, 50000, NULL),            (22, 4, 1, 10000, NULL),
(23, 8, 1, 55000, NULL),            (23, 10,1, 50000, NULL),
(24, 34,1, 59000, NULL),            (24, 36,1, 45000, NULL),
(25, 14,2, 45000, 'Ít đường'),
(26, 5, 2, 45000, NULL),
(27, 16,1, 89000, NULL),            (27, 19,2, 18000, NULL),
(28, 1, 2, 55000, NULL),
(29, 8, 1, 55000, NULL),            (29, 9, 1, 48000, NULL),
(30, 20,1, 32000, NULL),            (30, 21,1, 28000, NULL),
(31, 24,1, 55000, NULL),            (31, 25,1, 50000, NULL),
(32, 12,2, 38000, NULL);

-- 10. THANH_TOAN (32 dòng >= 30)
INSERT INTO thanh_toan (ma_don_hang, phuong_thuc, so_tien, trang_thai_tt, ma_giao_dich_tham_chieu, thoi_gian_tt) VALUES
(1,  'ViDienTu',    115000, 'DaThanhToan', 'MOMO_20261201_0001', '2026-12-01 08:16:00'),
(2,  'TienMat',     120000, 'DaThanhToan', NULL,                 '2026-12-01 12:05:00'),
(3,  'ChuyenKhoan', 110000, 'DaThanhToan', 'VCB_20261202_0003',  '2026-12-02 12:06:00'),
(4,  'ViDienTu',    86400,  'DaThanhToan', 'ZLP_20261202_0004',  '2026-12-02 15:21:00'),
(5,  'ViDienTu',    138700, 'DaThanhToan', 'MOMO_20261203_0005', '2026-12-03 18:46:00'),
(6,  'TienMat',     72000,  'DaThanhToan', NULL,                 '2026-12-03 08:00:00'),
(7,  'ChuyenKhoan', 105000, 'DaThanhToan', 'TCB_20261204_0007',  '2026-12-04 12:16:00'),
(8,  'ViDienTu',    320000, 'DaThanhToan', 'MOMO_20261204_0008', '2026-12-04 19:01:00'),
(9,  'ChuyenKhoan', 144000, 'DaThanhToan', 'BIDV_20261205_0009', '2026-12-05 18:31:00'),
(10, 'TienMat',     125000, 'DaThanhToan', NULL,                 '2026-12-05 09:20:00'),
(11, 'ViDienTu',    105000, 'DaThanhToan', 'ZLP_20261206_0011',  '2026-12-06 11:41:00'),
(12, 'TienMat',     95000,  'DaThanhToan', NULL,                 '2026-12-06 14:40:00'),
(13, 'ViDienTu',    157400, 'DaThanhToan', 'MOMO_20261207_0013', '2026-12-07 19:21:00'),
(14, 'ChuyenKhoan', 120000, 'DaThanhToan', 'VCB_20261207_0014',  '2026-12-07 12:01:00'),
(15, 'ViDienTu',    300000, 'DaThanhToan', 'MOMO_20261208_0015', '2026-12-08 20:01:00'),
(16, 'ViDienTu',    90600,  'DaThanhToan', 'ZLP_20261209_0016',  '2026-12-09 15:01:00'),
(17, 'TienMat',     139000, 'DaThanhToan', NULL,                 '2026-12-09 18:40:00'),
(18, 'ChuyenKhoan', 320000, 'DaThanhToan', 'TCB_20261210_0018',  '2026-12-10 19:31:00'),
(19, 'TienMat',     105000, 'DaThanhToan', NULL,                 '2026-12-11 12:20:00'),
(20, 'ViDienTu',    60000,  'DaThanhToan', 'MOMO_20261211_0020', '2026-12-11 08:06:00'),
(21, 'ChuyenKhoan', 144000, 'DaThanhToan', 'VCB_20261212_0021',  '2026-12-12 18:46:00'),
(22, 'TienMat',     125000, 'DaThanhToan', NULL,                 '2026-12-13 09:30:00'),
(23, 'ViDienTu',    100000, 'DaThanhToan', 'ZLP_20261213_0023',  '2026-12-13 12:26:00'),
(24, 'ViDienTu',    119000, 'DaThanhToan', 'MOMO_20261214_0024', '2026-12-14 19:16:00'),
(25, 'ChuyenKhoan', 96000,  'DaThanhToan', 'BIDV_20261215_0025', '2026-12-15 16:01:00'),
(26, 'TienMat',     105000, 'ChoThanhToan',NULL,                 '2026-12-16 11:55:00'),
(27, 'ViDienTu',    125000, 'DaThanhToan', 'MOMO_20261216_0027', '2026-12-16 12:03:00'),
(28, 'ChuyenKhoan', 125000, 'DaThanhToan', 'VCB_20261216_0028',  '2026-12-16 12:11:00'),
(29, 'TienMat',     120000, 'ChoThanhToan',NULL,                 '2026-12-16 12:12:00'),
(30, 'ViDienTu',    72000,  'ChoThanhToan',NULL,                 '2026-12-16 12:15:00'),
(31, 'ViDienTu',    120000, 'HoanTien',    'MOMO_20261214_0031', '2026-12-14 10:15:00'),
(32, 'TienMat',     91000,  'ChoThanhToan',NULL,                 '2026-12-15 14:30:00');

-- 11. DANH_GIA (15 dòng - tất cả đều là đơn HoanThanh và đúng khách hàng sở hữu)
INSERT INTO danh_gia (ma_don_hang, ma_khach_hang, so_sao, nhan_xet, thoi_gian_dg) VALUES
(1,  1,  5, 'Phở nóng hổi, giao rất nhanh!',               '2026-12-01 09:00:00'),
(2,  2,  4, 'Bún chả ngon, nước chấm hơi ngọt nhẹ.',       '2026-12-01 12:45:00'),
(3,  3,  5, 'Sườn nướng mềm, đóng gói cẩn thận.',          '2026-12-02 13:00:00'),
(4,  4,  5, 'Trà sữa đúng yêu cầu ít đường.',              '2026-12-02 16:10:00'),
(5,  5,  4, 'Gà giòn, tài xế lịch sự.',                    '2026-12-03 19:30:00'),
(7,  7,  5, 'Bún bò Huế chuẩn vị.',                        '2026-12-04 13:00:00'),
(8,  8,  5, 'Pizza ngon xuất sắc.',                        '2026-12-04 20:15:00'),
(9,  9,  4, 'Mì cay vừa miệng.',                           '2026-12-05 19:30:00'),
(13, 13, 5, 'Giao nhanh đúng giờ tối.',                    '2026-12-07 20:10:00'),
(15, 15, 5, 'Mì Ý cua rất béo ngậy.',                      '2026-12-08 21:00:00'),
(16, 1,  4, 'Đóng gói chắc chắn, không đổ.',               '2026-12-09 16:00:00'),
(18, 3,  5, 'Rất hài lòng với chất lượng.',                '2026-12-10 20:30:00'),
(21, 18, 5, 'Tokbokki ngon, còn nóng.',                    '2026-12-12 19:45:00'),
(24, 1,  3, 'Chờ món hơi lâu một chút vào giờ cao điểm.',  '2026-12-14 20:30:00'),
(25, 3,  5, 'Kem phô mai rất thơm.',                       '2026-12-15 17:00:00');

COMMIT;
