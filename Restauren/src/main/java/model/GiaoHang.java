package model;



/**
 * Tính giai đoạn giao hàng của một đơn dựa vào thời điểm nhân viên bấm "Xử lý đơn" (ngay_xu_ly).
 *
 *   Chờ xử lý  --nhân viên duyệt-->  CHUẨN BỊ HÀNG  --sau CHUAN_BI_GIAY-->  ĐANG GIAO  -->  ĐÃ GIAO
 *
 * Hệ thống chưa có GPS thật của shipper, nên vị trí xe được mô phỏng theo thời gian.
 * Mọi người mở đơn cùng lúc đều thấy xe ở cùng một chỗ.
 */
public final class GiaoHang {
    private GiaoHang() {}

    // ====================== CẤU HÌNH ======================
    /** Sau khi nhân viên duyệt, cửa hàng chuẩn bị hàng bao nhiêu giây thì xe mới xuất phát. */
    public static final int CHUAN_BI_GIAY = 20;

    /**
     * Chế độ DEMO: thời gian xe chạy tối đa bao nhiêu giây (để dễ xem khi bảo vệ đồ án).
     * Đặt = 0 để chạy đúng thời gian thực tế (ví dụ đường 25 phút thì xe chạy 25 phút).
     */
    public static final int DEMO_TOI_DA_GIAY = 150;

    /** Thời gian chạy tối thiểu (giây), tránh xe "bay" tới nơi quá nhanh. */
    public static final int TOI_THIEU_GIAY = 30;

    /** Tốc độ trung bình của xe máy trong nội thành (km/h), dùng khi thiếu dữ liệu từ bản đồ. */
    public static final double TOC_DO_KMH = 25;
    // ======================================================

    public static final String CHO       = "CHO";        // chờ nhân viên xác nhận
    public static final String CHUAN_BI  = "CHUAN_BI";   // đã xác nhận, đang chuẩn bị hàng
    public static final String DANG_GIAO = "DANG_GIAO";  // xe đang chạy
    public static final String DA_GIAO   = "DA_GIAO";    // đã tới nơi
    public static final String DA_XU_LY  = "DA_XU_LY";   // đã xử lý nhưng đơn cũ, không có vị trí bản đồ
    public static final String HUY       = "HUY";

    /** Khoảng cách đường chim bay (km). */
    public static double khoangCachKm(double lat1, double lng1, double lat2, double lng2) {
        double r = 6371, dLat = Math.toRadians(lat2 - lat1), dLng = Math.toRadians(lng2 - lng1);
        double a = Math.sin(dLat / 2) * Math.sin(dLat / 2)
                 + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                 * Math.sin(dLng / 2) * Math.sin(dLng / 2);
        return 2 * r * Math.asin(Math.sqrt(a));
    }

    /** Thời gian di chuyển thực tế (giây) theo dữ liệu bản đồ lúc đặt hàng. */
    public static int thoiGianThucGiay(DonHang d) {
        if (d.getThoiGianPhut() != null && d.getThoiGianPhut() > 0) return d.getThoiGianPhut() * 60;
        if (d.getViDo() == null || d.getKinhDo() == null) return 0;
        double km = d.getKhoangCachKm() != null
                ? d.getKhoangCachKm()
                : khoangCachKm(CuaHang.LAT, CuaHang.LNG, d.getViDo(), d.getKinhDo()) * 1.3;
        return (int) Math.round(km / TOC_DO_KMH * 3600);
    }

    /** Thời gian xe chạy trên màn hình (giây), đã áp dụng chế độ demo. */
    public static int thoiGianDiChuyenGiay(DonHang d) {
        int real = thoiGianThucGiay(d);
        if (DEMO_TOI_DA_GIAY > 0) real = Math.min(real, DEMO_TOI_DA_GIAY);
        return Math.max(TOI_THIEU_GIAY, real);
    }

    /** true nếu thời gian đang được rút ngắn so với thực tế. */
    public static boolean laDemo(DonHang d) {
        return DEMO_TOI_DA_GIAY > 0 && thoiGianThucGiay(d) > DEMO_TOI_DA_GIAY;
    }

    public static String giaiDoan(DonHang d, long nowMs) {
        String tt = d.getTrangThai();
        if (DonHang.DA_HUY.equals(tt)) return HUY;
        if (DonHang.CHO_XU_LY.equals(tt)) return CHO;
        if (d.getNgayXuLy() == null || d.getViDo() == null || d.getKinhDo() == null) return DA_XU_LY;

        long depart = d.getNgayXuLy().getTime() + CHUAN_BI_GIAY * 1000L;
        long arrive = depart + thoiGianDiChuyenGiay(d) * 1000L;
        if (nowMs < depart) return CHUAN_BI;
        if (nowMs < arrive) return DANG_GIAO;
        return DA_GIAO;
    }
}