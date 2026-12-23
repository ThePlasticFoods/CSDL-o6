-- ============================================================================
-- TỆP 06: KHO DỮ LIỆU LƯỢC ĐỒ SAO (STAR SCHEMA) & TRUY VẤN PHÂN TÍCH (CHƯƠNG 7)
-- ============================================================================

CREATE SCHEMA IF NOT EXISTS dw;

DROP TABLE IF EXISTS dw.fact_chi_tiet_dat_mon CASCADE;
DROP TABLE IF EXISTS dw.dim_thoi_gian CASCADE;
DROP TABLE IF EXISTS dw.dim_khach_hang CASCADE;
DROP TABLE IF EXISTS dw.dim_nha_hang CASCADE;
DROP TABLE IF EXISTS dw.dim_mon_an CASCADE;
DROP TABLE IF EXISTS dw.dim_tai_xe CASCADE;
DROP TABLE IF EXISTS dw.dim_khuyen_mai CASCADE;

CREATE TABLE dw.dim_thoi_gian (
    sk_thoi_gian   SERIAL PRIMARY KEY,
    ngay_day_du    DATE NOT NULL UNIQUE,
    ngay           SMALLINT NOT NULL,
    thang          SMALLINT NOT NULL,
    quy            SMALLINT NOT NULL,
    nam            SMALLINT NOT NULL,
    thu_trong_tuan SMALLINT NOT NULL,
    la_cuoi_tuan   BOOLEAN  NOT NULL
);

CREATE TABLE dw.dim_khach_hang (
    sk_khach_hang   SERIAL PRIMARY KEY,
    ma_khach_hang   INT NOT NULL UNIQUE,
    ho_ten          VARCHAR(100) NOT NULL,
    hang_thanh_vien VARCHAR(20)  NOT NULL,
    khu_vuc_dia_chi VARCHAR(100)
);

CREATE TABLE dw.dim_nha_hang (
    sk_nha_hang  SERIAL PRIMARY KEY,
    ma_nha_hang  INT NOT NULL UNIQUE,
    ten_nha_hang VARCHAR(150) NOT NULL,
    khu_vuc_quan VARCHAR(100),
    trang_thai   VARCHAR(20)  NOT NULL
);

CREATE TABLE dw.dim_mon_an (
    sk_mon_an         SERIAL PRIMARY KEY,
    ma_mon            INT NOT NULL UNIQUE,
    ten_mon           VARCHAR(150) NOT NULL,
    don_gia_niem_yet  NUMERIC(12,2) NOT NULL,
    ten_danh_muc_con  VARCHAR(100) NOT NULL,
    ten_danh_muc_cha  VARCHAR(100)
);

CREATE TABLE dw.dim_tai_xe (
    sk_tai_xe  SERIAL PRIMARY KEY,
    ma_tai_xe  INT NOT NULL UNIQUE,
    ho_ten     VARCHAR(100) NOT NULL,
    loai_xe    VARCHAR(50)  NOT NULL,
    bien_so_xe VARCHAR(20)  NOT NULL
);

CREATE TABLE dw.dim_khuyen_mai (
    sk_khuyen_mai SERIAL PRIMARY KEY,
    ma_khuyen_mai INT NOT NULL UNIQUE,
    ma_code       VARCHAR(30) NOT NULL,
    loai_giam     VARCHAR(20) NOT NULL,
    gia_tri_giam  NUMERIC(12,2) NOT NULL
);

CREATE TABLE dw.fact_chi_tiet_dat_mon (
    sk_fact           BIGSERIAL PRIMARY KEY,
    sk_thoi_gian      INT NOT NULL REFERENCES dw.dim_thoi_gian(sk_thoi_gian),
    sk_khach_hang     INT NOT NULL REFERENCES dw.dim_khach_hang(sk_khach_hang),
    sk_nha_hang       INT NOT NULL REFERENCES dw.dim_nha_hang(sk_nha_hang),
    sk_mon_an         INT NOT NULL REFERENCES dw.dim_mon_an(sk_mon_an),
    sk_tai_xe         INT REFERENCES dw.dim_tai_xe(sk_tai_xe),
    sk_khuyen_mai     INT REFERENCES dw.dim_khuyen_mai(sk_khuyen_mai),
    ma_don_hang       INT NOT NULL,
    trang_thai_don    VARCHAR(20) NOT NULL,
    so_luong          INT NOT NULL,
    don_gia_dat       NUMERIC(12,2) NOT NULL,
    doanh_thu_mon      NUMERIC(12,2) NOT NULL,
    phi_giao_phan_bo   NUMERIC(12,2) NOT NULL DEFAULT 0,
    tien_giam_phan_bo  NUMERIC(12,2) NOT NULL DEFAULT 0,
    doanh_thu_thuan    NUMERIC(12,2) NOT NULL
);

-- Nạp dữ liệu ETL từ lược đồ OLTP (public -> dw)
INSERT INTO dw.dim_thoi_gian (ngay_day_du, ngay, thang, quy, nam, thu_trong_tuan, la_cuoi_tuan)
SELECT DISTINCT
    dh.thoi_gian_dat::DATE,
    EXTRACT(DAY FROM dh.thoi_gian_dat)::SMALLINT,
    EXTRACT(MONTH FROM dh.thoi_gian_dat)::SMALLINT,
    EXTRACT(QUARTER FROM dh.thoi_gian_dat)::SMALLINT,
    EXTRACT(YEAR FROM dh.thoi_gian_dat)::SMALLINT,
    EXTRACT(ISODOW FROM dh.thoi_gian_dat)::SMALLINT,
    EXTRACT(ISODOW FROM dh.thoi_gian_dat) IN (6, 7)
FROM public.don_hang dh
ON CONFLICT (ngay_day_du) DO NOTHING;

INSERT INTO dw.dim_khach_hang (ma_khach_hang, ho_ten, hang_thanh_vien, khu_vuc_dia_chi)
SELECT kh.ma_khach_hang, nd.ho_ten, kh.hang_thanh_vien,
       CASE
           WHEN array_length(string_to_array(kh.dia_chi_mac_dinh, ','), 1) >= 2
           THEN trim(split_part(kh.dia_chi_mac_dinh, ',', array_length(string_to_array(kh.dia_chi_mac_dinh, ','), 1) - 1))
           ELSE trim(kh.dia_chi_mac_dinh)
       END
FROM public.khach_hang kh
JOIN public.nguoi_dung nd ON kh.ma_nguoi_dung = nd.ma_nguoi_dung
ON CONFLICT (ma_khach_hang) DO NOTHING;

INSERT INTO dw.dim_nha_hang (ma_nha_hang, ten_nha_hang, khu_vuc_quan, trang_thai)
SELECT nh.ma_nha_hang, nh.ten_nha_hang,
       CASE
           WHEN array_length(string_to_array(nh.dia_chi, ','), 1) >= 2
           THEN trim(split_part(nh.dia_chi, ',', array_length(string_to_array(nh.dia_chi, ','), 1) - 1))
           ELSE trim(nh.dia_chi)
       END,
       nh.trang_thai
FROM public.nha_hang nh
ON CONFLICT (ma_nha_hang) DO NOTHING;

INSERT INTO dw.dim_mon_an (ma_mon, ten_mon, don_gia_niem_yet, ten_danh_muc_con, ten_danh_muc_cha)
SELECT ma.ma_mon, ma.ten_mon, ma.don_gia, dm.ten_danh_muc, COALESCE(dm_cha.ten_danh_muc, dm.ten_danh_muc)
FROM public.mon_an ma
JOIN public.danh_muc_mon dm ON ma.ma_danh_muc = dm.ma_danh_muc
LEFT JOIN public.danh_muc_mon dm_cha ON dm.ma_danh_muc_cha = dm_cha.ma_danh_muc
ON CONFLICT (ma_mon) DO NOTHING;

INSERT INTO dw.dim_tai_xe (ma_tai_xe, ho_ten, loai_xe, bien_so_xe)
SELECT tx.ma_tai_xe, nd.ho_ten, tx.loai_xe, tx.bien_so_xe
FROM public.tai_xe tx
JOIN public.nguoi_dung nd ON tx.ma_nguoi_dung = nd.ma_nguoi_dung
ON CONFLICT (ma_tai_xe) DO NOTHING;

INSERT INTO dw.dim_khuyen_mai (ma_khuyen_mai, ma_code, loai_giam, gia_tri_giam)
SELECT ma_khuyen_mai, ma_code, loai_giam, gia_tri_giam
FROM public.khuyen_mai
ON CONFLICT (ma_khuyen_mai) DO NOTHING;

INSERT INTO dw.fact_chi_tiet_dat_mon (
    sk_thoi_gian, sk_khach_hang, sk_nha_hang, sk_mon_an, sk_tai_xe, sk_khuyen_mai,
    ma_don_hang, trang_thai_don, so_luong, don_gia_dat,
    doanh_thu_mon, phi_giao_phan_bo, tien_giam_phan_bo, doanh_thu_thuan
)
WITH ct_tinh_toan AS (
    SELECT
        ct.ma_don_hang,
        ct.ma_mon,
        ct.so_luong,
        ct.don_gia_dat,
        ct.thanh_tien,
        COUNT(*) OVER (PARTITION BY ct.ma_don_hang) AS so_dong_trong_don,
        SUM(ct.thanh_tien) OVER (PARTITION BY ct.ma_don_hang) AS tong_mon_trong_don,
        dh.phi_giao_hang,
        km.loai_giam,
        km.gia_tri_giam
    FROM public.chi_tiet_don_hang ct
    JOIN public.don_hang dh ON ct.ma_don_hang = dh.ma_don_hang
    LEFT JOIN public.khuyen_mai km ON dh.ma_khuyen_mai = km.ma_khuyen_mai
),
ct_phan_bo AS (
    SELECT
        *,
        ROUND(phi_giao_hang / so_dong_trong_don, 2) AS phi_giao_phan_bo,
        CASE
            WHEN loai_giam = 'PhanTram'
                THEN ROUND((tong_mon_trong_don * gia_tri_giam / 100.0) * (thanh_tien / NULLIF(tong_mon_trong_don, 0)), 2)
            WHEN loai_giam = 'SoTienCoDinh'
                THEN ROUND(gia_tri_giam * (thanh_tien / NULLIF(tong_mon_trong_don, 0)), 2)
            ELSE 0
        END AS tien_giam_phan_bo
    FROM ct_tinh_toan
)
SELECT
    dtg.sk_thoi_gian, dkh.sk_khach_hang, dnh.sk_nha_hang, dma.sk_mon_an, dtx.sk_tai_xe, dkm.sk_khuyen_mai,
    dh.ma_don_hang, dh.trang_thai_don, pb.so_luong, pb.don_gia_dat,
    pb.thanh_tien,
    pb.phi_giao_phan_bo,
    pb.tien_giam_phan_bo,
    GREATEST(pb.thanh_tien - pb.tien_giam_phan_bo, 0) AS doanh_thu_thuan
FROM ct_phan_bo pb
JOIN public.don_hang dh          ON pb.ma_don_hang = dh.ma_don_hang
JOIN dw.dim_thoi_gian dtg        ON dh.thoi_gian_dat::DATE = dtg.ngay_day_du
JOIN dw.dim_khach_hang dkh       ON dh.ma_khach_hang = dkh.ma_khach_hang
JOIN dw.dim_nha_hang dnh         ON dh.ma_nha_hang = dnh.ma_nha_hang
JOIN dw.dim_mon_an dma           ON pb.ma_mon = dma.ma_mon
LEFT JOIN dw.dim_tai_xe dtx      ON dh.ma_tai_xe = dtx.ma_tai_xe
LEFT JOIN dw.dim_khuyen_mai dkm  ON dh.ma_khuyen_mai = dkm.ma_khuyen_mai;

-- ============================================================================
-- TRUY VẤN PHÂN TÍCH OLAP (MỤC 7.2)
-- ============================================================================

-- OLAP 1 (ROLLUP): Doanh thu theo năm, quý, tháng và tổng hợp toàn kỳ
SELECT dtg.nam, dtg.quy, dtg.thang,
       COUNT(DISTINCT f.ma_don_hang) AS so_don,
       SUM(f.so_luong)               AS tong_mon_ban,
       SUM(f.doanh_thu_mon)          AS tong_doanh_thu_mon,
       SUM(f.tien_giam_phan_bo)      AS tong_giam_gia,
       SUM(f.doanh_thu_thuan)        AS tong_doanh_thu_thuan
FROM dw.fact_chi_tiet_dat_mon f
JOIN dw.dim_thoi_gian dtg ON f.sk_thoi_gian = dtg.sk_thoi_gian
WHERE f.trang_thai_don = 'HoanThanh'
GROUP BY ROLLUP (dtg.nam, dtg.quy, dtg.thang)
ORDER BY dtg.nam, dtg.quy, dtg.thang;

-- OLAP 2 (CUBE): Phân tích doanh thu theo khu vực quận nhà hàng và danh mục món cha
SELECT COALESCE(dnh.khu_vuc_quan, 'TẤT CẢ KHU VỰC') AS khu_vuc,
       COALESCE(dma.ten_danh_muc_cha, 'TẤT CẢ DANH MỤC') AS danh_muc_cha,
       SUM(f.so_luong)        AS tong_so_luong,
       SUM(f.doanh_thu_mon)   AS doanh_thu,
       SUM(f.doanh_thu_thuan) AS doanh_thu_thuan
FROM dw.fact_chi_tiet_dat_mon f
JOIN dw.dim_nha_hang dnh ON f.sk_nha_hang = dnh.sk_nha_hang
JOIN dw.dim_mon_an dma   ON f.sk_mon_an = dma.sk_mon_an
WHERE f.trang_thai_don = 'HoanThanh'
GROUP BY CUBE (dnh.khu_vuc_quan, dma.ten_danh_muc_cha)
ORDER BY dnh.khu_vuc_quan NULLS LAST, doanh_thu DESC;

-- OLAP 3 (GROUPING SETS + Window Function RANK): Xếp hạng nhà hàng theo doanh thu trong từng hạng thành viên khách hàng
SELECT dkh.hang_thanh_vien, dnh.ten_nha_hang,
       SUM(f.doanh_thu_mon) AS doanh_thu,
       RANK() OVER (PARTITION BY dkh.hang_thanh_vien ORDER BY SUM(f.doanh_thu_mon) DESC) AS thu_hang_trong_hang
FROM dw.fact_chi_tiet_dat_mon f
JOIN dw.dim_khach_hang dkh ON f.sk_khach_hang = dkh.sk_khach_hang
JOIN dw.dim_nha_hang dnh   ON f.sk_nha_hang = dnh.sk_nha_hang
WHERE f.trang_thai_don = 'HoanThanh'
GROUP BY GROUPING SETS ((dkh.hang_thanh_vien, dnh.ten_nha_hang))
ORDER BY dkh.hang_thanh_vien, thu_hang_trong_hang;

-- OLAP 4: Đo lường hiệu quả doanh số giữa đơn có mã khuyến mãi và không dùng mã (dùng dim_khuyen_mai)
WITH phan_nhom_km AS (
    SELECT
        CASE WHEN dkm.sk_khuyen_mai IS NOT NULL THEN 'Có dùng khuyến mãi' ELSE 'Không dùng khuyến mãi' END AS nhom_don,
        COALESCE(dkm.ma_code, 'KHONG_MA') AS ma_code,
        f.ma_don_hang,
        f.doanh_thu_mon,
        f.tien_giam_phan_bo,
        f.doanh_thu_thuan
    FROM dw.fact_chi_tiet_dat_mon f
    LEFT JOIN dw.dim_khuyen_mai dkm ON f.sk_khuyen_mai = dkm.sk_khuyen_mai
    WHERE f.trang_thai_don = 'HoanThanh'
)
SELECT
    COALESCE(nhom_don, 'TỔNG CỘNG') AS nhom_don,
    COALESCE(ma_code, 'TẤT CẢ MÃ')  AS ma_code,
    COUNT(DISTINCT ma_don_hang)     AS so_don,
    SUM(doanh_thu_mon)              AS doanh_thu_truoc_giam,
    SUM(tien_giam_phan_bo)          AS tong_tien_giam,
    SUM(doanh_thu_thuan)            AS doanh_thu_thuan
FROM phan_nhom_km
GROUP BY ROLLUP (nhom_don, ma_code)
ORDER BY (nhom_don IS NULL), nhom_don, (ma_code IS NULL), doanh_thu_thuan DESC;

-- OLAP 5: So sánh hành vi đặt món giữa ngày thường và cuối tuần theo hạng thành viên
SELECT dkh.hang_thanh_vien,
       CASE WHEN dtg.la_cuoi_tuan THEN 'Cuối tuần' ELSE 'Ngày thường' END AS loai_ngay,
       COUNT(DISTINCT f.ma_don_hang) AS so_don,
       SUM(f.doanh_thu_mon)          AS doanh_thu
FROM dw.fact_chi_tiet_dat_mon f
JOIN dw.dim_khach_hang dkh ON f.sk_khach_hang = dkh.sk_khach_hang
JOIN dw.dim_thoi_gian dtg  ON f.sk_thoi_gian = dtg.sk_thoi_gian
WHERE f.trang_thai_don = 'HoanThanh'
GROUP BY dkh.hang_thanh_vien, dtg.la_cuoi_tuan
ORDER BY dkh.hang_thanh_vien, loai_ngay;

-- OLAP 6: Hiệu suất giao hàng theo tài xế và loại xe (dùng dim_tai_xe)
SELECT dtx.loai_xe, dtx.ho_ten,
       COUNT(DISTINCT f.ma_don_hang) AS so_don_hoan_thanh,
       SUM(f.phi_giao_phan_bo)       AS tong_phi_ship,
       SUM(f.doanh_thu_thuan)        AS doanh_thu_thuan_giao
FROM dw.fact_chi_tiet_dat_mon f
JOIN dw.dim_tai_xe dtx ON f.sk_tai_xe = dtx.sk_tai_xe
WHERE f.trang_thai_don = 'HoanThanh'
GROUP BY dtx.loai_xe, dtx.ho_ten
ORDER BY so_don_hoan_thanh DESC, tong_phi_ship DESC;
