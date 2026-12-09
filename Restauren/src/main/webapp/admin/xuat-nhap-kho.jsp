<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.LinkedHashSet" %>
<%@ page import="java.util.Set" %>
<%@ page import="dao.PhieuKhoDAO.PhieuKhoItem" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý xuất nhập kho - Nông Sản Xanh</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 24px; background: #f5f7f5; color: #222; }
        h2 { color: #2e7d32; }
        .box { background: #fff; padding: 18px; border-radius: 8px; margin-bottom: 20px; box-shadow: 0 1px 4px rgba(0,0,0,0.08); }
        .row { display: flex; gap: 12px; flex-wrap: wrap; margin-bottom: 12px; }
        .field { display: flex; flex-direction: column; min-width: 180px; flex: 1; }
        label { font-size: 13px; font-weight: bold; margin-bottom: 4px; }
        input, select { padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background: #2e7d32; color: #fff; border: none; padding: 10px 18px; border-radius: 4px; cursor: pointer; font-weight: bold; }
        button:hover { background: #256628; }
        h3.title-nhap { margin-top: 0; color: #1b5e20; }
        h3.title-xuat { margin-top: 0; color: #b71c1c; }
        table { width: 100%; border-collapse: collapse; background: #fff; }
        th, td { border: 1px solid #e0e0e0; padding: 8px 10px; text-align: left; font-size: 14px; }
        th.th-nhap { background: #e8f5e9; }
        th.th-xuat { background: #ffebee; }
        .badge-nhap { color: #1b5e20; font-weight: bold; }
        .badge-xuat { color: #b71c1c; font-weight: bold; }
        .msg-ok { padding: 10px 14px; background: #e8f5e9; color: #1b5e20; border-radius: 4px; margin-bottom: 14px; }
        .msg-err { padding: 10px 14px; background: #ffebee; color: #b71c1c; border-radius: 4px; margin-bottom: 14px; }
    </style>
</head>
<body>

    <h2>Quản lý xuất nhập kho</h2>

    <%
        String msg = request.getParameter("msg");
        String errorMsg = (String) request.getAttribute("errorMsg");
        if ("success".equals(msg)) {
    %>
        <div class="msg-ok">Lưu phiếu kho và cập nhật tồn kho thành công.</div>
    <%
        }
        if (errorMsg != null && !errorMsg.isEmpty()) {
    %>
        <div class="msg-err"><%= errorMsg %></div>
    <%
        }

        List<PhieuKhoItem> dsNhap = new ArrayList<>();
        List<PhieuKhoItem> dsXuat = new ArrayList<>();
        Set<String> dsNhaVuon = new LinkedHashSet<>();
        List<PhieuKhoItem> dsAll = (List<PhieuKhoItem>) request.getAttribute("danhSachPhieu");
        if (dsAll != null) {
            for (PhieuKhoItem item : dsAll) {
                if ("XUAT".equals(item.getLoaiPhieu())) {
                    dsXuat.add(item);
                } else {
                    dsNhap.add(item);
                    if (item.getNhaVuon() != null && !item.getNhaVuon().trim().isEmpty()) {
                        dsNhaVuon.add(item.getNhaVuon().trim());
                    }
                }
            }
        }
    %>

    <div class="box">
        <h3>Tạo phiếu nhập / xuất kho</h3>
        <form action="<%= request.getContextPath() %>/admin/xuat-nhap-kho" method="post">
            <div class="row">
                <div class="field">
                    <label for="loaiPhieu">Loại phiếu</label>
                    <select id="loaiPhieu" name="loaiPhieu" required>
                        <option value="NHAP">Nhập kho (NHAP)</option>
                        <option value="XUAT">Xuất kho (XUAT)</option>
                    </select>
                </div>
                <div class="field">
                    <label for="maSanPham">Mã sản phẩm</label>
                    <input type="number" id="maSanPham" name="maSanPham" min="0" required placeholder="VD: 0">
                </div>
                <div class="field">
                    <label for="nhaVuon">Nhà vườn nhập (tự hiện theo mã SP)</label>
                    <input type="text" id="nhaVuon" name="nhaVuon" list="listNhaVuon" placeholder="Tự động điền khi nhập mã SP">
                    <datalist id="listNhaVuon">
                        <% for (String nv : dsNhaVuon) { %>
                            <option value="<%= nv %>">
                        <% } %>
                    </datalist>
                </div>
            </div>
            <div class="row">
                <div class="field">
                    <label for="soLuong">Số lượng</label>
                    <input type="number" id="soLuong" name="soLuong" min="1" required placeholder="VD: 10">
                </div>
                <div class="field">
                    <label for="donGia">Giá nhập / Đơn giá</label>
                    <input type="number" id="donGia" name="donGia" min="0" step="0.01" value="0" required placeholder="VD: 25000">
                </div>
                <div class="field">
                    <label for="nguoiThucHien">Người thực hiện</label>
                    <input type="text" id="nguoiThucHien" name="nguoiThucHien" placeholder="VD: Thủ kho">
                </div>
                <div class="field">
                    <label for="ghiChu">Ghi chú</label>
                    <input type="text" id="ghiChu" name="ghiChu" placeholder="VD: Nhập lô rau đầu ngày">
                </div>
            </div>
            <button type="submit">Lưu phiếu kho</button>
        </form>
    </div>

    <!-- BẢNG 1: LỊCH SỬ NHẬP KHO -->
    <div class="box">
        <h3 class="title-nhap">Lịch sử nhập kho (NHAP)</h3>
        <table>
            <thead>
                <tr>
                    <th class="th-nhap">Mã phiếu</th>
                    <th class="th-nhap">Loại</th>
                    <th class="th-nhap">Mã SP</th>
                    <th class="th-nhap">Nhà vườn nhập</th>
                    <th class="th-nhap">Số lượng</th>
                    <th class="th-nhap">Giá nhập</th>
                    <th class="th-nhap">Người thực hiện</th>
                    <th class="th-nhap">Ghi chú</th>
                    <th class="th-nhap">Ngày tạo</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (!dsNhap.isEmpty()) {
                    for (PhieuKhoItem item : dsNhap) {
            %>
                <tr>
                    <td>#<%= item.getMaPhieu() %></td>
                    <td class="badge-nhap"><%= item.getLoaiPhieu() %></td>
                    <td><%= item.getMaSanPham() %></td>
                    <td><%= item.getNhaVuon() != null ? item.getNhaVuon() : "" %></td>
                    <td><%= item.getSoLuong() %></td>
                    <td><%= item.getDonGia() %></td>
                    <td><%= item.getNguoiThucHien() != null ? item.getNguoiThucHien() : "" %></td>
                    <td><%= item.getGhiChu() != null ? item.getGhiChu() : "" %></td>
                    <td><%= item.getNgayTao() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="9">Chưa có phiếu nhập kho nào.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

    <!-- BẢNG 2: LỊCH SỬ XUẤT KHO -->
    <div class="box">
        <h3 class="title-xuat">Lịch sử xuất kho (XUAT)</h3>
        <table>
            <thead>
                <tr>
                    <th class="th-xuat">Mã phiếu</th>
                    <th class="th-xuat">Loại</th>
                    <th class="th-xuat">Mã SP</th>
                    <th class="th-xuat">Số lượng</th>
                    <th class="th-xuat">Đơn giá</th>
                    <th class="th-xuat">Người thực hiện</th>
                    <th class="th-xuat">Ghi chú</th>
                    <th class="th-xuat">Ngày tạo</th>
                </tr>
            </thead>
            <tbody>
            <%
                if (!dsXuat.isEmpty()) {
                    for (PhieuKhoItem item : dsXuat) {
            %>
                <tr>
                    <td>#<%= item.getMaPhieu() %></td>
                    <td class="badge-xuat"><%= item.getLoaiPhieu() %></td>
                    <td><%= item.getMaSanPham() %></td>
                    <td><%= item.getSoLuong() %></td>
                    <td><%= item.getDonGia() %></td>
                    <td><%= item.getNguoiThucHien() != null ? item.getNguoiThucHien() : "" %></td>
                    <td><%= item.getGhiChu() != null ? item.getGhiChu() : "" %></td>
                    <td><%= item.getNgayTao() %></td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="8">Chưa có phiếu xuất kho nào.</td>
                </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>

    <script>
        (function() {
            const spToNhaVuon = {
                <%
                    Set<Integer> daGan = new java.util.HashSet<>();
                    if (dsNhap != null) {
                        for (PhieuKhoItem item : dsNhap) {
                            if (!daGan.contains(item.getMaSanPham())
                                    && item.getNhaVuon() != null
                                    && !item.getNhaVuon().trim().isEmpty()) {
                                daGan.add(item.getMaSanPham());
                                String safeNv = item.getNhaVuon().trim().replace("\\", "\\\\").replace("\"", "\\\"");
                %>
                "<%= item.getMaSanPham() %>": "<%= safeNv %>",
                <%
                            }
                        }
                    }
                %>
            };

            const maSpInput = document.getElementById("maSanPham");
            const nhaVuonInput = document.getElementById("nhaVuon");
            const loaiPhieuSelect = document.getElementById("loaiPhieu");

            function capNhatNhaVuon() {
                if (loaiPhieuSelect.value !== "NHAP") return;
                const maSp = maSpInput.value.trim();
                if (spToNhaVuon[maSp]) {
                    nhaVuonInput.value = spToNhaVuon[maSp];
                }
            }

            maSpInput.addEventListener("input", capNhatNhaVuon);
            maSpInput.addEventListener("change", capNhatNhaVuon);
            loaiPhieuSelect.addEventListener("change", function() {
                if (loaiPhieuSelect.value === "NHAP") {
                    capNhatNhaVuon();
                } else {
                    nhaVuonInput.value = "";
                }
            });
        })();
    </script>

</body>
</html>