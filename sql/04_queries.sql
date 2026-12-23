-- ============================================================================
-- TỆP 04: 19 TRUY VẤN NGHIỆP VỤ (CHƯƠNG 5 - MỤC TIÊU M3)
-- Phân bổ đủ các loại theo hướng dẫn:
--   + Lọc và sắp xếp: Q1, Q2
--   + Gộp nhóm có HAVING: Q4, Q15, Q16
--   + Nối từ hai bảng trở lên: Q6, Q9, Q10, Q13, Q14
--   + "Chưa có": Q8, Q12
--   + Truy vấn con: Q5, Q17
--   + Duyệt liên kết đệ quy: Q3
--   + "Tất cả" (phép chia quan hệ): Q18
--   + Giao dịch (Transaction): Q19
--   + Mở rộng Window/CTE: Q7, Q11
-- ============================================================================

-- Q1 (Lọc và sắp xếp): Danh sách các đơn hàng của khách hàng mã 1 sắp xếp mới nhất (QT-02, QT-13)
SELECT ma_don_hang, ma_nha_hang, thoi_gian_dat, tong_tien, trang_thai_don
FROM don_hang
WHERE ma_khach_hang = 1
ORDER BY thoi_gian_dat DESC;

-- Q2 (Lọc và sắp xếp): Danh sách các món ăn đang phục vụ có đơn giá từ 50.000đ trở lên, sắp xếp theo giá giảm dần (QT-07)
SELECT ma_mon, ten_mon, don_gia, trang_thai_phuc_vu
FROM mon_an
WHERE trang_thai_phuc_vu = 'ConMon' AND don_gia >= 50000
ORDER BY don_gia DESC, ten_mon ASC;

-- Q3 (Duyệt liên kết đệ quy - WITH RECURSIVE): Cây phân cấp danh mục món ăn kèm đường dẫn cha -> con (QT-05)
WITH RECURSIVE cay_danh_muc AS (
    SELECT ma_danh_muc, ma_danh_muc_cha, ten_danh_muc,
           1 AS cap_do,
           ten_danh_muc::TEXT AS duong_dan
    FROM danh_muc_mon
    WHERE ma_danh_muc_cha IS NULL
    UNION ALL
    SELECT c.ma_danh_muc, c.ma_danh_muc_cha, c.ten_danh_muc,
           p.cap_do + 1,
           p.duong_dan || ' -> ' || c.ten_danh_muc
    FROM danh_muc_mon c
    JOIN cay_danh_muc p ON c.ma_danh_muc_cha = p.ma_danh_muc
)
SELECT ma_danh_muc, cap_do, duong_dan
FROM cay_danh_muc
ORDER BY duong_dan;

-- Q4 (Gộp nhóm có HAVING): Thống kê doanh thu và số đơn hoàn thành của các nhà hàng đạt từ 200.000đ (QT-09, QT-13)
SELECT nh.ma_nha_hang, nh.ten_nha_hang,
       COUNT(dh.ma_don_hang) AS so_don_hoan_thanh,
       SUM(dh.tong_tien)     AS tong_doanh_thu
FROM nha_hang nh
JOIN don_hang dh ON nh.ma_nha_hang = dh.ma_nha_hang
WHERE dh.trang_thai_don = 'HoanThanh'
GROUP BY nh.ma_nha_hang, nh.ten_nha_hang
HAVING SUM(dh.tong_tien) >= 200000
ORDER BY tong_doanh_thu DESC;

-- Q5 (Truy vấn con + Window Function): Xếp hạng top 5 món ăn bán chạy nhất theo tổng số lượng đặt (QT-10)
SELECT ma_mon, ten_mon, ten_nha_hang, tong_so_luong,
       DENSE_RANK() OVER (ORDER BY tong_so_luong DESC) AS thu_hang
FROM (
    SELECT ma.ma_mon, ma.ten_mon, nh.ten_nha_hang,
           SUM(ct.so_luong) AS tong_so_luong
    FROM chi_tiet_don_hang ct
    JOIN mon_an ma   ON ct.ma_mon = ma.ma_mon
    JOIN nha_hang nh ON ma.ma_nha_hang = nh.ma_nha_hang
    JOIN don_hang dh ON ct.ma_don_hang = dh.ma_don_hang
    WHERE dh.trang_thai_don = 'HoanThanh'
    GROUP BY ma.ma_mon, ma.ten_mon, nh.ten_nha_hang
) t
ORDER BY thu_hang, ten_mon
LIMIT 5;

-- Q6 (Nối nhiều bảng): Tính điểm đánh giá trung bình và số lượt đánh giá của từng nhà hàng (QT-19, QT-20)
SELECT nh.ten_nha_hang,
       COUNT(DISTINCT dh.ma_don_hang) AS so_don_hoan_thanh,
       COUNT(dg.ma_danh_gia)          AS so_luot_danh_gia,
       ROUND(AVG(dg.so_sao), 2)       AS diem_trung_binh
FROM nha_hang nh
JOIN don_hang dh      ON nh.ma_nha_hang = dh.ma_nha_hang AND dh.trang_thai_don = 'HoanThanh'
LEFT JOIN danh_gia dg ON dh.ma_don_hang = dg.ma_don_hang
GROUP BY nh.ma_nha_hang, nh.ten_nha_hang
ORDER BY diem_trung_binh DESC NULLS LAST;

-- Q7 (Lọc điều kiện khuyến mãi): Tìm các mã khuyến mãi còn hiệu lực và còn lượt dùng cho đơn giá trị 120.000đ (QT-11, QT-12)
SELECT ma_code, loai_giam, gia_tri_giam, don_toi_thieu,
       (so_luot_toi_da - so_luot_da_dung) AS luot_con_lai
FROM khuyen_mai
WHERE CURRENT_TIMESTAMP BETWEEN ngay_bat_dau AND ngay_ket_thuc
  AND so_luot_da_dung < so_luot_toi_da
  AND don_toi_thieu <= 120000
ORDER BY gia_tri_giam DESC;

-- Q8 ("Chưa có" - NOT EXISTS): Tìm tài xế đang Sẵn sàng nhưng hiện chưa có đơn nào đang giao (QT-04, QT-14, QT-15)
SELECT tx.ma_tai_xe, nd.ho_ten, tx.bien_so_xe, tx.loai_xe
FROM tai_xe tx
JOIN nguoi_dung nd ON tx.ma_nguoi_dung = nd.ma_nguoi_dung
WHERE tx.trang_thai_san_sang = 'SanSang'
  AND NOT EXISTS (
      SELECT 1 FROM don_hang dh
      WHERE dh.ma_tai_xe = tx.ma_tai_xe
        AND dh.trang_thai_don = 'DangGiao'
  );

-- Q9 (Nối nhiều bảng + CASE): Thống kê phương thức thanh toán và tổng tiền giao dịch theo trạng thái đơn (QT-17, QT-18)
SELECT tt.phuong_thuc,
       COUNT(*) AS so_giao_dich,
       SUM(CASE WHEN tt.trang_thai_tt = 'DaThanhToan' THEN tt.so_tien ELSE 0 END) AS tong_tien_thanh_cong,
       SUM(CASE WHEN tt.trang_thai_tt = 'HoanTien'    THEN tt.so_tien ELSE 0 END) AS tong_tien_hoan
FROM thanh_toan tt
JOIN don_hang dh ON tt.ma_don_hang = dh.ma_don_hang
GROUP BY tt.phuong_thuc
ORDER BY tong_tien_thanh_cong DESC;

-- Q10 (Nối nhiều bảng - đối chiếu QT-08): Các đơn hàng có đơn giá đặt lịch sử khác với giá bán hiện tại của món ăn
SELECT dh.ma_don_hang, ma.ten_mon, ct.don_gia_dat, ma.don_gia AS don_gia_hien_tai,
       (ma.don_gia - ct.don_gia_dat) AS chenh_lech
FROM chi_tiet_don_hang ct
JOIN don_hang dh ON ct.ma_don_hang = dh.ma_don_hang
JOIN mon_an ma   ON ct.ma_mon = ma.ma_mon
WHERE ct.don_gia_dat <> ma.don_gia;

-- Q11 (CTE + Window SUM() OVER): Tỷ trọng đóng góp doanh thu của từng khách hàng theo hạng thành viên (QT-02)
WITH chi_tieu_kh AS (
    SELECT kh.ma_khach_hang, nd.ho_ten, kh.hang_thanh_vien,
           COALESCE(SUM(dh.tong_tien), 0) AS tong_chi_tieu
    FROM khach_hang kh
    JOIN nguoi_dung nd ON kh.ma_nguoi_dung = nd.ma_nguoi_dung
    LEFT JOIN don_hang dh ON kh.ma_khach_hang = dh.ma_khach_hang
        AND dh.trang_thai_don = 'HoanThanh'
    GROUP BY kh.ma_khach_hang, nd.ho_ten, kh.hang_thanh_vien
)
SELECT ma_khach_hang, ho_ten, hang_thanh_vien, tong_chi_tieu,
       ROUND(100.0 * tong_chi_tieu / NULLIF(SUM(tong_chi_tieu) OVER (), 0), 2) AS ty_le_phan_tram
FROM chi_tieu_kh
ORDER BY tong_chi_tieu DESC;

-- Q12 ("Chưa có" - LEFT JOIN IS NULL): Các đơn hàng đã Hoàn thành nhưng chưa có đánh giá (QT-19, QT-20)
SELECT dh.ma_don_hang, nd.ho_ten AS ten_khach_hang, nh.ten_nha_hang, dh.thoi_gian_dat
FROM don_hang dh
JOIN khach_hang kh    ON dh.ma_khach_hang = kh.ma_khach_hang
JOIN nguoi_dung nd    ON kh.ma_nguoi_dung = nd.ma_nguoi_dung
JOIN nha_hang nh      ON dh.ma_nha_hang = nh.ma_nha_hang
LEFT JOIN danh_gia dg ON dh.ma_don_hang = dg.ma_don_hang
WHERE dh.trang_thai_don = 'HoanThanh'
  AND dg.ma_danh_gia IS NULL
ORDER BY dh.thoi_gian_dat DESC;

-- Q13 (Nối nhiều bảng): Hiệu suất số đơn giao thành công và tổng phí ship của từng tài xế (QT-04, QT-14)
SELECT tx.ma_tai_xe, nd.ho_ten, tx.bien_so_xe,
       COUNT(dh.ma_don_hang) AS so_don_da_giao,
       COALESCE(SUM(dh.phi_giao_hang), 0) AS tong_phi_ship
FROM tai_xe tx
JOIN nguoi_dung nd   ON tx.ma_nguoi_dung = nd.ma_nguoi_dung
LEFT JOIN don_hang dh ON tx.ma_tai_xe = dh.ma_tai_xe
    AND dh.trang_thai_don = 'HoanThanh'
GROUP BY tx.ma_tai_xe, nd.ho_ten, tx.bien_so_xe
ORDER BY so_don_da_giao DESC;

-- Q14 (Nối nhiều bảng): Tổng hợp các đơn hàng đã hủy kèm lý do hủy và trạng thái thanh toán (QT-16, QT-17)
SELECT dh.ma_don_hang, nh.ten_nha_hang, dh.thoi_gian_dat,
       dh.ly_do_huy, tt.phuong_thuc, tt.trang_thai_tt
FROM don_hang dh
JOIN nha_hang nh   ON dh.ma_nha_hang = nh.ma_nha_hang
JOIN thanh_toan tt ON dh.ma_don_hang = tt.ma_don_hang
WHERE dh.trang_thai_don = 'DaHuy';

-- Q15 (Gộp nhóm có HAVING): Các chủ quán đang quản lý từ 2 nhà hàng trở lên (QT-01, QT-03)
SELECT nd.ma_nguoi_dung, nd.ho_ten, nd.email, COUNT(nh.ma_nha_hang) AS so_nha_hang
FROM nguoi_dung nd
JOIN nha_hang nh ON nd.ma_nguoi_dung = nh.ma_nguoi_dung
GROUP BY nd.ma_nguoi_dung, nd.ho_ten, nd.email
HAVING COUNT(nh.ma_nha_hang) >= 2;

-- Q16 (Gộp nhóm có HAVING): Danh sách khách hàng thân thiết có từ 2 đơn Hoàn thành trở lên (QT-02, QT-13)
SELECT kh.ma_khach_hang, nd.ho_ten, COUNT(dh.ma_don_hang) AS so_don_hoan_thanh,
       SUM(dh.tong_tien) AS tong_chi_tieu
FROM khach_hang kh
JOIN nguoi_dung nd ON kh.ma_nguoi_dung = nd.ma_nguoi_dung
JOIN don_hang dh   ON kh.ma_khach_hang = dh.ma_khach_hang
WHERE dh.trang_thai_don = 'HoanThanh'
GROUP BY kh.ma_khach_hang, nd.ho_ten
HAVING COUNT(dh.ma_don_hang) >= 2
ORDER BY tong_chi_tieu DESC;

-- Q17 (Truy vấn con): Tìm các đơn hàng Hoàn thành có tổng tiền lớn hơn mức trung bình toàn bộ đơn Hoàn thành (QT-13)
SELECT dh.ma_don_hang, nh.ten_nha_hang, dh.tong_tien
FROM don_hang dh
JOIN nha_hang nh ON dh.ma_nha_hang = nh.ma_nha_hang
WHERE dh.trang_thai_don = 'HoanThanh'
  AND dh.tong_tien > (
      SELECT AVG(tong_tien) FROM don_hang WHERE trang_thai_don = 'HoanThanh'
  )
ORDER BY dh.tong_tien DESC;

-- Q18 ("Tất cả" - Phủ định kép NOT EXISTS): Tìm các nhà hàng đang mở cửa mà TẤT CẢ món ăn trong thực đơn đều đang Còn món (QT-03, QT-07)
SELECT nh.ma_nha_hang, nh.ten_nha_hang
FROM nha_hang nh
WHERE nh.trang_thai = 'DangMoCua'
  AND EXISTS (SELECT 1 FROM mon_an ma WHERE ma.ma_nha_hang = nh.ma_nha_hang)
  AND NOT EXISTS (
      SELECT 1 FROM mon_an ma
      WHERE ma.ma_nha_hang = nh.ma_nha_hang
        AND ma.trang_thai_phuc_vu <> 'ConMon'
  )
ORDER BY nh.ma_nha_hang;

-- Q19 (Giao dịch Transaction): Quy trình đặt một đơn hàng mới hoàn chỉnh (tạo đơn + chi tiết + trừ lượt KM có kiểm tra ROW_COUNT + tạo thanh toán)
BEGIN;
DO $$
DECLARE
    v_ma_don_hang INT;
    v_so_dong_km  INT;
BEGIN
    INSERT INTO don_hang (ma_khach_hang, ma_nha_hang, ma_khuyen_mai, dia_chi_giao, phi_giao_hang, tong_tien, trang_thai_don)
    VALUES (1, 1, 1, '12 Nghiêm Xuân Yêm, Hoàng Mai', 15000, 105000, 'ChoXacNhan')
    RETURNING ma_don_hang INTO v_ma_don_hang;

    INSERT INTO chi_tiet_don_hang (ma_don_hang, ma_mon, so_luong, don_gia_dat, ghi_chu_mon)
    VALUES (v_ma_don_hang, 1, 2, 55000, 'Thêm hành lá');

    UPDATE khuyen_mai
    SET so_luot_da_dung = so_luot_da_dung + 1
    WHERE ma_khuyen_mai = 1 AND so_luot_da_dung < so_luot_toi_da;
    GET DIAGNOSTICS v_so_dong_km = ROW_COUNT;

    IF v_so_dong_km = 0 THEN
        RAISE EXCEPTION 'Mã khuyến mãi đã hết lượt sử dụng — hủy toàn bộ giao dịch!';
    END IF;

    INSERT INTO thanh_toan (ma_don_hang, phuong_thuc, so_tien, trang_thai_tt, ma_giao_dich_tham_chieu)
    VALUES (v_ma_don_hang, 'ViDienTu', 105000, 'DaThanhToan', 'MOMO_TEST_TX999');
END $$;
ROLLBACK;
