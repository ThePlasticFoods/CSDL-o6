-- ============================================================================
-- TỆP 01: ĐỊNH NGHĨA DỮ LIỆU (DDL) - NỀN TẢNG ĐẶT ĐỒ ĂN
-- Hệ quản trị: PostgreSQL 16+ (chạy tốt trên PostgreSQL 16 và 18)
-- Mô tả: Tạo mới toàn bộ 11 bảng, đủ 6 loại ràng buộc (PK, FK, UQ, NN, CK, DF)
--        cùng các chỉ mục duy nhất bộ phận và trigger thực thi quy tắc nghiệp vụ.
-- ============================================================================

DROP TABLE IF EXISTS danh_gia CASCADE;
DROP TABLE IF EXISTS thanh_toan CASCADE;
DROP TABLE IF EXISTS chi_tiet_don_hang CASCADE;
DROP TABLE IF EXISTS don_hang CASCADE;
DROP TABLE IF EXISTS khuyen_mai CASCADE;
DROP TABLE IF EXISTS mon_an CASCADE;
DROP TABLE IF EXISTS danh_muc_mon CASCADE;
DROP TABLE IF EXISTS tai_xe CASCADE;
DROP TABLE IF EXISTS nha_hang CASCADE;
DROP TABLE IF EXISTS khach_hang CASCADE;
DROP TABLE IF EXISTS nguoi_dung CASCADE;

-- 1. NGUOI_DUNG
CREATE TABLE nguoi_dung (
    ma_nguoi_dung   SERIAL PRIMARY KEY,
    ho_ten          VARCHAR(100) NOT NULL,
    email           VARCHAR(120) NOT NULL UNIQUE,
    so_dien_thoai   VARCHAR(15)  NOT NULL UNIQUE,
    mat_khau_hash   VARCHAR(255) NOT NULL,
    vai_tro         VARCHAR(20)  NOT NULL
        CHECK (vai_tro IN ('KhachHang', 'ChuNhaHang', 'TaiXe')),
    ngay_tao        TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_nd_sdt CHECK (so_dien_thoai ~ '^0[0-9]{9,10}$')
);

-- 2. KHACH_HANG (1:0..1 với NGUOI_DUNG)
CREATE TABLE khach_hang (
    ma_khach_hang    SERIAL PRIMARY KEY,
    ma_nguoi_dung    INT          NOT NULL UNIQUE
        REFERENCES nguoi_dung(ma_nguoi_dung) ON DELETE CASCADE,
    dia_chi_mac_dinh VARCHAR(255) NOT NULL,
    hang_thanh_vien  VARCHAR(20)  NOT NULL DEFAULT 'Dong'
        CHECK (hang_thanh_vien IN ('Dong', 'Bac', 'Vang', 'KimCuong'))
);

-- 3. NHA_HANG (1:0..N với NGUOI_DUNG)
CREATE TABLE nha_hang (
    ma_nha_hang     SERIAL PRIMARY KEY,
    ma_nguoi_dung   INT          NOT NULL
        REFERENCES nguoi_dung(ma_nguoi_dung) ON DELETE RESTRICT,
    ten_nha_hang    VARCHAR(150) NOT NULL,
    dia_chi         VARCHAR(255) NOT NULL,
    so_dien_thoai   VARCHAR(15)  NOT NULL,
    gio_mo_cua      TIME,
    gio_dong_cua    TIME,
    trang_thai      VARCHAR(20)  NOT NULL DEFAULT 'DangMoCua'
        CHECK (trang_thai IN ('DangMoCua', 'TamNghi', 'NgungHopTac'))
);

-- 4. TAI_XE (1:0..1 với NGUOI_DUNG)
CREATE TABLE tai_xe (
    ma_tai_xe            SERIAL PRIMARY KEY,
    ma_nguoi_dung        INT         NOT NULL UNIQUE
        REFERENCES nguoi_dung(ma_nguoi_dung) ON DELETE CASCADE,
    bien_so_xe           VARCHAR(20) NOT NULL UNIQUE,
    loai_xe              VARCHAR(50) NOT NULL,
    trang_thai_san_sang  VARCHAR(20) NOT NULL DEFAULT 'NgoaiTuyen'
        CHECK (trang_thai_san_sang IN ('SanSang', 'DangGiao', 'NgoaiTuyen'))
);

-- 5. DANH_MUC_MON (Liên kết đệ quy cha - con)
CREATE TABLE danh_muc_mon (
    ma_danh_muc      SERIAL PRIMARY KEY,
    ma_danh_muc_cha  INT
        REFERENCES danh_muc_mon(ma_danh_muc) ON DELETE SET NULL,
    ten_danh_muc     VARCHAR(100) NOT NULL,
    mo_ta            TEXT,
    CONSTRAINT chk_dm_khong_tu_cha CHECK (ma_danh_muc_cha IS NULL OR ma_danh_muc_cha <> ma_danh_muc)
);

-- 6. MON_AN
CREATE TABLE mon_an (
    ma_mon              SERIAL PRIMARY KEY,
    ma_nha_hang         INT            NOT NULL
        REFERENCES nha_hang(ma_nha_hang) ON DELETE CASCADE,
    ma_danh_muc         INT            NOT NULL
        REFERENCES danh_muc_mon(ma_danh_muc) ON DELETE RESTRICT,
    ten_mon             VARCHAR(150)   NOT NULL,
    don_gia             NUMERIC(12, 2) NOT NULL CHECK (don_gia > 0),
    mo_ta               TEXT,
    hinh_anh_url        VARCHAR(255),
    trang_thai_phuc_vu  VARCHAR(20)    NOT NULL DEFAULT 'ConMon'
        CHECK (trang_thai_phuc_vu IN ('ConMon', 'HetMon'))
);

-- 7. KHUYEN_MAI
CREATE TABLE khuyen_mai (
    ma_khuyen_mai    SERIAL PRIMARY KEY,
    ma_code          VARCHAR(30)    NOT NULL UNIQUE,
    loai_giam        VARCHAR(20)    NOT NULL
        CHECK (loai_giam IN ('PhanTram', 'SoTienCoDinh')),
    gia_tri_giam     NUMERIC(12, 2) NOT NULL CHECK (gia_tri_giam > 0),
    don_toi_thieu    NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (don_toi_thieu >= 0),
    ngay_bat_dau     TIMESTAMP      NOT NULL,
    ngay_ket_thuc    TIMESTAMP      NOT NULL,
    so_luot_toi_da   INT            NOT NULL CHECK (so_luot_toi_da > 0),
    so_luot_da_dung  INT            NOT NULL DEFAULT 0 CHECK (so_luot_da_dung >= 0),
    CONSTRAINT chk_km_ngay CHECK (ngay_ket_thuc >= ngay_bat_dau),
    CONSTRAINT chk_km_luot CHECK (so_luot_da_dung <= so_luot_toi_da),
    CONSTRAINT chk_km_phan_tram CHECK (
        loai_giam <> 'PhanTram' OR (gia_tri_giam > 0 AND gia_tri_giam <= 100)
    )
);

-- 8. DON_HANG
CREATE TABLE don_hang (
    ma_don_hang     SERIAL PRIMARY KEY,
    ma_khach_hang   INT            NOT NULL
        REFERENCES khach_hang(ma_khach_hang) ON DELETE RESTRICT,
    ma_nha_hang     INT            NOT NULL
        REFERENCES nha_hang(ma_nha_hang) ON DELETE RESTRICT,
    ma_tai_xe       INT
        REFERENCES tai_xe(ma_tai_xe) ON DELETE SET NULL,
    ma_khuyen_mai   INT
        REFERENCES khuyen_mai(ma_khuyen_mai) ON DELETE SET NULL,
    dia_chi_giao    VARCHAR(255)   NOT NULL,
    thoi_gian_dat   TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    phi_giao_hang   NUMERIC(12, 2) NOT NULL DEFAULT 15000 CHECK (phi_giao_hang >= 0),
    tong_tien       NUMERIC(12, 2) NOT NULL DEFAULT 0 CHECK (tong_tien >= 0),
    trang_thai_don  VARCHAR(20)    NOT NULL DEFAULT 'ChoXacNhan'
        CHECK (trang_thai_don IN ('ChoXacNhan', 'DangChuanBi', 'DangGiao', 'HoanThanh', 'DaHuy')),
    ly_do_huy       TEXT,
    CONSTRAINT uq_don_hang_khach UNIQUE (ma_don_hang, ma_khach_hang),
    CONSTRAINT chk_dh_ly_do_huy CHECK (
        trang_thai_don <> 'DaHuy' OR (ly_do_huy IS NOT NULL AND length(trim(ly_do_huy)) > 0)
    )
);

-- QT-15: Tại một thời điểm, 1 tài xế chỉ đảm nhận tối đa 1 đơn ở trạng thái DangGiao
CREATE UNIQUE INDEX uq_tai_xe_dang_giao
    ON don_hang(ma_tai_xe)
    WHERE trang_thai_don = 'DangGiao' AND ma_tai_xe IS NOT NULL;

-- 9. CHI_TIET_DON_HANG (Tách liên kết M:N giữa DON_HANG và MON_AN)
CREATE TABLE chi_tiet_don_hang (
    ma_don_hang  INT            NOT NULL
        REFERENCES don_hang(ma_don_hang) ON DELETE CASCADE,
    ma_mon       INT            NOT NULL
        REFERENCES mon_an(ma_mon) ON DELETE RESTRICT,
    so_luong     INT            NOT NULL CHECK (so_luong > 0),
    don_gia_dat  NUMERIC(12, 2) NOT NULL CHECK (don_gia_dat > 0),
    ghi_chu_mon  VARCHAR(255),
    thanh_tien   NUMERIC(12, 2) GENERATED ALWAYS AS (so_luong * don_gia_dat) STORED,
    PRIMARY KEY (ma_don_hang, ma_mon)
);

-- 10. THANH_TOAN (1:1 với DON_HANG)
CREATE TABLE thanh_toan (
    ma_thanh_toan           SERIAL PRIMARY KEY,
    ma_don_hang             INT            NOT NULL UNIQUE
        REFERENCES don_hang(ma_don_hang) ON DELETE CASCADE,
    phuong_thuc             VARCHAR(20)    NOT NULL
        CHECK (phuong_thuc IN ('TienMat', 'ChuyenKhoan', 'ViDienTu')),
    so_tien                 NUMERIC(12, 2) NOT NULL CHECK (so_tien >= 0),
    trang_thai_tt           VARCHAR(20)    NOT NULL DEFAULT 'ChoThanhToan'
        CHECK (trang_thai_tt IN ('ChoThanhToan', 'DaThanhToan', 'HoanTien')),
    ma_giao_dich_tham_chieu VARCHAR(100) UNIQUE,
    thoi_gian_tt            TIMESTAMP      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_tt_online_ref CHECK (
        phuong_thuc = 'TienMat'
        OR trang_thai_tt = 'ChoThanhToan'
        OR (ma_giao_dich_tham_chieu IS NOT NULL AND length(trim(ma_giao_dich_tham_chieu)) > 0)
    )
);

-- 11. DANH_GIA (1:0..1 với DON_HANG; dùng FK phức hợp để ép đúng khách hàng sở hữu đơn - QT-19)
CREATE TABLE danh_gia (
    ma_danh_gia    SERIAL PRIMARY KEY,
    ma_don_hang    INT       NOT NULL UNIQUE,
    ma_khach_hang  INT       NOT NULL,
    so_sao         SMALLINT  NOT NULL CHECK (so_sao BETWEEN 1 AND 5),
    nhan_xet       TEXT,
    thoi_gian_dg   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_dg_don_khach FOREIGN KEY (ma_don_hang, ma_khach_hang)
        REFERENCES don_hang(ma_don_hang, ma_khach_hang) ON DELETE CASCADE
);

-- ============================================================================
-- TRIGGER BỔ TRỢ CHO CÁC QUY TẮC NGHIỆP VỤ LIÊN BẢNG
-- ============================================================================

-- QT-09: Món ăn trong CHI_TIET_DON_HANG phải thuộc đúng nhà hàng của DON_HANG
CREATE OR REPLACE FUNCTION fn_kiem_tra_mon_cung_nha_hang()
RETURNS TRIGGER AS $$
DECLARE
    v_nh_don INT;
    v_nh_mon INT;
BEGIN
    SELECT ma_nha_hang INTO v_nh_don FROM don_hang WHERE ma_don_hang = NEW.ma_don_hang;
    SELECT ma_nha_hang INTO v_nh_mon FROM mon_an WHERE ma_mon = NEW.ma_mon;
    IF v_nh_don IS DISTINCT FROM v_nh_mon THEN
        RAISE EXCEPTION 'Vi phạm QT-09: Món ăn (%) không thuộc nhà hàng (%) của đơn hàng (%)',
            NEW.ma_mon, v_nh_don, NEW.ma_don_hang
            USING ERRCODE = 'P0001';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_ctdh_kiem_tra_nha_hang
BEFORE INSERT OR UPDATE OF ma_don_hang, ma_mon ON chi_tiet_don_hang
FOR EACH ROW EXECUTE FUNCTION fn_kiem_tra_mon_cung_nha_hang();

-- QT-13 & QT-14: Kiểm tra vòng đời trạng thái đơn hàng & điều phối tài xế
CREATE OR REPLACE FUNCTION fn_kiem_tra_trang_thai_don_hang()
RETURNS TRIGGER AS $$
DECLARE
    v_tt_tai_xe VARCHAR(20);
BEGIN
    IF TG_OP = 'UPDATE' AND OLD.trang_thai_don IS DISTINCT FROM NEW.trang_thai_don THEN
        IF OLD.trang_thai_don IN ('HoanThanh', 'DaHuy') THEN
            RAISE EXCEPTION 'Vi phạm QT-13/QT-16: Không thể chuyển trạng thái từ % sang %',
                OLD.trang_thai_don, NEW.trang_thai_don USING ERRCODE = 'P0001';
        END IF;
        IF NEW.trang_thai_don <> 'DaHuy' THEN
            IF NOT (
                (OLD.trang_thai_don = 'ChoXacNhan'  AND NEW.trang_thai_don = 'DangChuanBi') OR
                (OLD.trang_thai_don = 'DangChuanBi' AND NEW.trang_thai_don = 'DangGiao') OR
                (OLD.trang_thai_don = 'DangGiao'    AND NEW.trang_thai_don = 'HoanThanh')
            ) THEN
                RAISE EXCEPTION 'Vi phạm QT-13: Chuyển trạng thái không hợp lệ (% -> %)',
                    OLD.trang_thai_don, NEW.trang_thai_don USING ERRCODE = 'P0001';
            END IF;
        END IF;
    END IF;

    IF NEW.ma_tai_xe IS NOT NULL AND (TG_OP = 'INSERT' OR NEW.ma_tai_xe IS DISTINCT FROM OLD.ma_tai_xe) THEN
        IF NEW.trang_thai_don NOT IN ('DangChuanBi', 'DangGiao', 'HoanThanh') THEN
            RAISE EXCEPTION 'Vi phạm QT-14: Chỉ gán tài xế khi đơn đang ở trạng thái DangChuanBi trở đi'
                USING ERRCODE = 'P0001';
        END IF;
        IF NEW.trang_thai_don = 'DangChuanBi' THEN
            SELECT trang_thai_san_sang INTO v_tt_tai_xe
            FROM tai_xe WHERE ma_tai_xe = NEW.ma_tai_xe;
            IF v_tt_tai_xe IS DISTINCT FROM 'SanSang' THEN
                RAISE EXCEPTION 'Vi phạm QT-14: Tài xế (%) không ở trạng thái SanSang (hiện tại: %)',
                    NEW.ma_tai_xe, v_tt_tai_xe USING ERRCODE = 'P0001';
            END IF;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_dh_kiem_tra_trang_thai
BEFORE INSERT OR UPDATE ON don_hang
FOR EACH ROW EXECUTE FUNCTION fn_kiem_tra_trang_thai_don_hang();

-- QT-19: Chỉ đơn hàng ở trạng thái HoanThanh mới được phép đánh giá
CREATE OR REPLACE FUNCTION fn_kiem_tra_danh_gia_hoan_thanh()
RETURNS TRIGGER AS $$
DECLARE
    v_trang_thai VARCHAR(20);
BEGIN
    SELECT trang_thai_don INTO v_trang_thai FROM don_hang WHERE ma_don_hang = NEW.ma_don_hang;
    IF v_trang_thai <> 'HoanThanh' THEN
        RAISE EXCEPTION 'Vi phạm QT-19: Chỉ đơn hàng HoanThanh mới được đánh giá (hiện tại: %)',
            v_trang_thai USING ERRCODE = 'P0001';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_dg_kiem_tra_hoan_thanh
BEFORE INSERT ON danh_gia
FOR EACH ROW EXECUTE FUNCTION fn_kiem_tra_danh_gia_hoan_thanh();
