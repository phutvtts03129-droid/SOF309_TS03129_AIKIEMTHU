package model;


/**
 * Vị trí cửa hàng: điểm xuất phát của xe giao hàng.
 * Chỉ cần sửa ở đây, trang thanh toán và trang theo dõi đơn đều dùng chung.
 * Lấy tọa độ thật: mở Google Maps, bấm chuột phải vào vị trí cửa hàng, bấm vào dòng tọa độ để sao chép.
 */
public final class CuaHang {
    private CuaHang() {}

    public static final String TEN = "Nông Sản Xanh";
    public static final double LAT = 10.7725;   // vĩ độ
    public static final double LNG = 106.6980;  // kinh độ
}