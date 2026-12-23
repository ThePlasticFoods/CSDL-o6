-- ============================================================================
-- TỆP 03: KIỂM THỬ VI PHẠM 6 LOẠI RÀNG BUỘC & QUY TẮC NGHIỆP VỤ (M2)
-- Mọi phép thử dưới đây đều PHẢI bị PostgreSQL chặn lại và in ra đúng mã lỗi SQLSTATE.
-- ============================================================================

-- 1. Vi phạm PRIMARY KEY (SQLSTATE 23505)
DO $$
BEGIN
    INSERT INTO chi_tiet_don_hang(ma_don_hang, ma_mon, so_luong, don_gia_dat)
    VALUES (1, 1, 1, 55000);
    RAISE EXCEPTION 'LỖI TEST 1: Đáng lẽ phải chặn trùng PK!';
EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'TEST 1 PASS [PK - 23505]: %', SQLERRM;
END $$;

-- 2. Vi phạm FOREIGN KEY (SQLSTATE 23503)
DO $$
BEGIN
    INSERT INTO mon_an(ma_nha_hang, ma_danh_muc, ten_mon, don_gia)
    VALUES (99999, 1, 'Món ảo', 30000);
    RAISE EXCEPTION 'LỖI TEST 2: Đáng lẽ phải chặn FK không tồn tại!';
EXCEPTION WHEN foreign_key_violation THEN
    RAISE NOTICE 'TEST 2 PASS [FK - 23503]: %', SQLERRM;
END $$;

-- 3. Vi phạm UNIQUE (SQLSTATE 23505) - Trùng email hoặc biển số xe hoặc 1 đánh giá/đơn
DO $$
BEGIN
    INSERT INTO tai_xe(ma_nguoi_dung, bien_so_xe, loai_xe)
    VALUES (1, '29B1-11111', 'Xe máy');
    RAISE EXCEPTION 'LỖI TEST 3: Đáng lẽ phải chặn trùng UNIQUE bien_so_xe!';
EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'TEST 3 PASS [UQ - 23505]: %', SQLERRM;
END $$;

-- 4. Vi phạm NOT NULL (SQLSTATE 23502)
DO $$
BEGIN
    INSERT INTO nguoi_dung(ho_ten, email, so_dien_thoai, mat_khau_hash, vai_tro)
    VALUES (NULL, 'test_null@gmail.com', '0999888777', 'hash', 'KhachHang');
    RAISE EXCEPTION 'LỖI TEST 4: Đáng lẽ phải chặn NOT NULL ho_ten!';
EXCEPTION WHEN not_null_violation THEN
    RAISE NOTICE 'TEST 4 PASS [NN - 23502]: %', SQLERRM;
END $$;

-- 5. Vi phạm CHECK (SQLSTATE 23514) - Đơn giá âm / số sao ngoài 1..5 / hủy thiếu lý do
DO $$
BEGIN
    INSERT INTO mon_an(ma_nha_hang, ma_danh_muc, ten_mon, don_gia)
    VALUES (1, 1, 'Phở giá âm', -10000);
    RAISE EXCEPTION 'LỖI TEST 5: Đáng lẽ phải chặn CHECK don_gia > 0!';
EXCEPTION WHEN check_violation THEN
    RAISE NOTICE 'TEST 5 PASS [CK - 23514]: %', SQLERRM;
END $$;

-- 6. Kiểm tra DEFAULT hoạt động đúng khi bỏ qua cột có giá trị mặc định
-- (Dùng ngoại lệ subtransaction nội bộ để tự hoàn tác an toàn cả trong pgAdmin lẫn khi bọc transaction)
DO $$
DECLARE
    v_tt VARCHAR(20);
BEGIN
    BEGIN
        INSERT INTO mon_an(ma_nha_hang, ma_danh_muc, ten_mon, don_gia)
        VALUES (1, 11, 'Phở kiểm thử DEFAULT', 50000)
        RETURNING trang_thai_phuc_vu INTO v_tt;
        ASSERT v_tt = 'ConMon', 'DEFAULT trang_thai_phuc_vu không khớp!';
        RAISE NOTICE 'TEST 6 PASS [DF]: Giá trị mặc định trang_thai_phuc_vu = %', v_tt;
        RAISE EXCEPTION 'ROLLBACK_TEST_6' USING ERRCODE = 'P9999';
    EXCEPTION WHEN SQLSTATE 'P9999' THEN
        NULL; -- Tự động rollback dòng kiểm thử vừa chèn
    END;
END $$;

-- 7. Vi phạm QT-09 (Chọn món thuộc nhà hàng khác với nhà hàng của đơn) -> P0001
DO $$
BEGIN
    -- Đơn 1 thuộc nhà hàng 1 (Phở Thìn), món 12 thuộc nhà hàng 4 (Tocotoco)
    INSERT INTO chi_tiet_don_hang(ma_don_hang, ma_mon, so_luong, don_gia_dat)
    VALUES (1, 12, 1, 38000);
    RAISE EXCEPTION 'LỖI TEST 7: Đáng lẽ phải chặn QT-09!';
EXCEPTION WHEN raise_exception THEN
    RAISE NOTICE 'TEST 7 PASS [QT-09 - P0001]: %', SQLERRM;
END $$;

-- 8. Vi phạm QT-15 (Tài xế đang DangGiao đơn 26 không thể nhận thêm đơn 28 sang DangGiao) -> 23505
DO $$
BEGIN
    UPDATE don_hang SET ma_tai_xe = 2, trang_thai_don = 'DangGiao' WHERE ma_don_hang = 28;
    RAISE EXCEPTION 'LỖI TEST 8: Đáng lẽ phải chặn QT-15 (1 tài xế 2 đơn DangGiao)!';
EXCEPTION WHEN unique_violation THEN
    RAISE NOTICE 'TEST 8 PASS [QT-15 - 23505]: %', SQLERRM;
END $$;

-- 9. Vi phạm QT-19 (Đánh giá đơn chưa HoanThanh hoặc sai khách hàng) -> 23503 / P0001
DO $$
BEGIN
    -- Đơn 26 đang DangGiao
    INSERT INTO danh_gia(ma_don_hang, ma_khach_hang, so_sao, nhan_xet)
    VALUES (26, 4, 5, 'Test đánh giá sớm');
    RAISE EXCEPTION 'LỖI TEST 9: Đáng lẽ phải chặn QT-19!';
EXCEPTION WHEN raise_exception THEN
    RAISE NOTICE 'TEST 9 PASS [QT-19 - P0001]: %', SQLERRM;
END $$;

-- 10. Vi phạm QT-14 (Gán tài xế đang NgoaiTuyen cho đơn DangChuanBi) -> P0001
DO $$
BEGIN
    -- Đơn 29 đang ChoXacNhan, tài xế 6 đang NgoaiTuyen
    UPDATE don_hang SET ma_tai_xe = 6, trang_thai_don = 'DangChuanBi' WHERE ma_don_hang = 29;
    RAISE EXCEPTION 'LỖI TEST 10: Đáng lẽ phải chặn QT-14!';
EXCEPTION WHEN raise_exception THEN
    RAISE NOTICE 'TEST 10 PASS [QT-14 - P0001]: %', SQLERRM;
END $$;
