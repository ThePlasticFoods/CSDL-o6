-- ============================================================================
-- TỆP 05: SINH DỮ LIỆU THỬ TẢI (MỤC 1.3.4) & ĐO CHỈ MỤC (CHƯƠNG 6)
-- Quy mô: 10.000 KH, 500 NH, 15.000 Món ăn, 2.000 Tài xế, 100.000 Đơn hàng, 300.000 Chi tiết đơn.
-- Chú ý: Chạy trên CSDL test riêng hoặc sau khi đã sao lưu dữ liệu mẫu.
-- ============================================================================

-- PHẦN A: SINH DỮ LIỆU THỬ TẢI
TRUNCATE danh_gia, thanh_toan, chi_tiet_don_hang, don_hang,
         khuyen_mai, mon_an, danh_muc_mon, tai_xe, nha_hang, khach_hang, nguoi_dung
RESTART IDENTITY CASCADE;

-- 12.500 người dùng (10.000 KH + 500 Chủ NH + 2.000 Tài xế)
INSERT INTO nguoi_dung (ho_ten, email, so_dien_thoai, mat_khau_hash, vai_tro)
SELECT
    'Người dùng ' || g,
    'user_' || g || '@loadtest.vn',
    '09' || LPAD(g::TEXT, 8, '0'),
    'hash_' || g,
    CASE WHEN g <= 10000 THEN 'KhachHang'
         WHEN g <= 10500 THEN 'ChuNhaHang'
         ELSE 'TaiXe' END
FROM generate_series(1, 12500) AS g;

INSERT INTO khach_hang (ma_nguoi_dung, dia_chi_mac_dinh, hang_thanh_vien)
SELECT g, 'Địa chỉ số ' || g || ', Hà Nội',
       (ARRAY['Dong','Bac','Vang','KimCuong'])[1 + (g % 4)]
FROM generate_series(1, 10000) AS g;

INSERT INTO nha_hang (ma_nguoi_dung, ten_nha_hang, dia_chi, so_dien_thoai, trang_thai)
SELECT 10000 + g, 'Nhà hàng #' || g, 'Phố #' || g || ', Hà Nội',
       '024' || LPAD(g::TEXT, 7, '0'), 'DangMoCua'
FROM generate_series(1, 500) AS g;

INSERT INTO tai_xe (ma_nguoi_dung, bien_so_xe, loai_xe, trang_thai_san_sang)
SELECT 10500 + g, '29X-' || LPAD(g::TEXT, 5, '0'), 'Xe máy', 'SanSang'
FROM generate_series(1, 2000) AS g;

INSERT INTO danh_muc_mon (ma_danh_muc_cha, ten_danh_muc)
SELECT CASE WHEN g > 5 THEN 1 + (g % 5) ELSE NULL END, 'Danh mục ' || g
FROM generate_series(1, 20) AS g;

-- 15.000 món ăn (30 món/nhà hàng)
INSERT INTO mon_an (ma_nha_hang, ma_danh_muc, ten_mon, don_gia, trang_thai_phuc_vu)
SELECT 1 + ((g - 1) / 30),
       1 + (g % 20),
       'Món ăn #' || g,
       (20000 + (g % 15) * 5000)::NUMERIC(12,2),
       'ConMon'
FROM generate_series(1, 15000) AS g;

-- Tắt tạm trigger kiểm tra chéo khi nạp 100.000 đơn + 300.000 chi tiết để nạp nhanh
ALTER TABLE don_hang DISABLE TRIGGER trg_dh_kiem_tra_trang_thai;
ALTER TABLE chi_tiet_don_hang DISABLE TRIGGER trg_ctdh_kiem_tra_nha_hang;

-- 100.000 đơn hàng
INSERT INTO don_hang (ma_khach_hang, ma_nha_hang, ma_tai_xe, dia_chi_giao, thoi_gian_dat, phi_giao_hang, tong_tien, trang_thai_don)
SELECT
    1 + (g % 10000),
    1 + (g % 500),
    1 + (g % 2000),
    'Địa chỉ giao #' || g,
    TIMESTAMP '2026-01-01 08:00:00' + (g * INTERVAL '5 minutes'),
    15000,
    150000,
    'HoanThanh'
FROM generate_series(1, 100000) AS g;

-- 300.000 dòng chi tiết đơn hàng (mỗi đơn 3 món thuộc đúng nhà hàng của đơn)
INSERT INTO chi_tiet_don_hang (ma_don_hang, ma_mon, so_luong, don_gia_dat)
SELECT
    dh.ma_don_hang,
    ((dh.ma_nha_hang - 1) * 30) + m_offset,
    1 + (dh.ma_don_hang % 3),
    45000
FROM don_hang dh
CROSS JOIN generate_series(1, 3) AS m_offset;

ALTER TABLE don_hang ENABLE TRIGGER trg_dh_kiem_tra_trang_thai;
ALTER TABLE chi_tiet_don_hang ENABLE TRIGGER trg_ctdh_kiem_tra_nha_hang;
VACUUM ANALYZE;

-- ============================================================================
-- PHẦN B: ĐO TỐC ĐỘ TRƯỚC KHI CÓ CHỈ MỤC (CHẠY & GHI NHẬN EXECUTION TIME VÀO BẢNG 6.1)
-- ============================================================================
EXPLAIN (ANALYZE, BUFFERS)
SELECT ma_don_hang, ma_nha_hang, thoi_gian_dat, tong_tien, trang_thai_don
FROM don_hang
WHERE ma_khach_hang = 2500
ORDER BY thoi_gian_dat DESC
LIMIT 20;

EXPLAIN (ANALYZE, BUFFERS)
SELECT ma_mon, ten_mon, don_gia
FROM mon_an
WHERE ma_nha_hang = 120 AND ma_danh_muc = 5 AND trang_thai_phuc_vu = 'ConMon';

-- Đo tốc độ ghi (INSERT & UPDATE) trước chỉ mục
EXPLAIN (ANALYZE, BUFFERS)
INSERT INTO don_hang (ma_khach_hang, ma_nha_hang, dia_chi_giao, phi_giao_hang, tong_tien, trang_thai_don)
VALUES (100, 10, 'Test insert speed', 15000, 80000, 'ChoXacNhan');

EXPLAIN (ANALYZE, BUFFERS)
UPDATE don_hang
SET trang_thai_don = 'DangChuanBi'
WHERE ma_don_hang = 100001;

-- ============================================================================
-- PHẦN C: TẠO CHỈ MỤC TỐI ƯU (MỤC 6.2)
-- ============================================================================
CREATE INDEX idx_don_hang_khach_tg ON don_hang (ma_khach_hang, thoi_gian_dat DESC);
CREATE INDEX idx_don_hang_nha_hang_tt ON don_hang (ma_nha_hang, trang_thai_don);
CREATE INDEX idx_mon_an_nh_dm_tt ON mon_an (ma_nha_hang, ma_danh_muc, trang_thai_phuc_vu);
CREATE INDEX idx_ctdh_ma_mon ON chi_tiet_don_hang (ma_mon);
ANALYZE;

-- ============================================================================
-- PHẦN D: ĐO TỐC ĐỘ SAU KHI CÓ CHỈ MỤC (GHI NHẬN EXECUTION TIME VÀO BẢNG 6.1)
-- ============================================================================
EXPLAIN (ANALYZE, BUFFERS)
SELECT ma_don_hang, ma_nha_hang, thoi_gian_dat, tong_tien, trang_thai_don
FROM don_hang
WHERE ma_khach_hang = 2500
ORDER BY thoi_gian_dat DESC
LIMIT 20;

EXPLAIN (ANALYZE, BUFFERS)
SELECT ma_mon, ten_mon, don_gia
FROM mon_an
WHERE ma_nha_hang = 120 AND ma_danh_muc = 5 AND trang_thai_phuc_vu = 'ConMon';

-- Đo tốc độ ghi (INSERT & UPDATE) sau chỉ mục
EXPLAIN (ANALYZE, BUFFERS)
INSERT INTO don_hang (ma_khach_hang, ma_nha_hang, dia_chi_giao, phi_giao_hang, tong_tien, trang_thai_don)
VALUES (100, 10, 'Test insert speed with index', 15000, 80000, 'ChoXacNhan');

EXPLAIN (ANALYZE, BUFFERS)
UPDATE don_hang
SET trang_thai_don = 'DangChuanBi'
WHERE ma_don_hang = 100002;
