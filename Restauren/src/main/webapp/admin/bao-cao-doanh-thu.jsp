<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="cp" value="${pageContext.request.contextPath}"/>
<c:set var="me" value="${not empty sessionScope.currentUser ? sessionScope.currentUser : sessionScope.user}"/>
<c:if test="${empty me}"><c:redirect url="/login"/></c:if>
<c:if test="${fn:toUpperCase(empty me.role ? 'CUSTOMER' : me.role) ne 'ADMIN'}"><c:redirect url="/"/></c:if>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Báo cáo doanh thu - Green Mart</title>
<link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.3/dist/chart.umd.min.js"></script>
<style>
:root{
  --bg:#f2f6f0; --card:#ffffff; --ink:#163b2b; --mute:#687d70; --line:#dce8dd;
  --green:#238455; --carrot:#f2b878; --side:260px;
}
*{margin:0;padding:0;box-sizing:border-box}
body{font-family:'Be Vietnam Pro',Arial,sans-serif;background:var(--bg);color:var(--ink);font-size:14px;min-height:100vh}
a{color:inherit;text-decoration:none}
.side{position:fixed;left:0;top:0;bottom:0;width:var(--side);background:#fff;padding:24px 16px;display:flex;flex-direction:column;border-right:1px solid var(--line);z-index:20}
.brand{display:flex;align-items:center;gap:10px;font-weight:800;font-size:20px;padding:0 8px 22px}
.brand .lg{width:40px;height:40px;border-radius:12px;background:linear-gradient(145deg,#287c50,#123c29);color:#fff;display:grid;place-items:center}
.brand b{color:var(--green)}
.nav-t{font-size:11px;color:var(--mute);padding:10px 12px 6px;font-weight:700;text-transform:uppercase}
.nav a{display:flex;align-items:center;gap:12px;padding:11px 14px;border-radius:14px;font-weight:600;color:#4a554b;margin-bottom:4px}
.nav a:hover{background:#edf6ed;color:var(--ink)}
.nav a.on{background:linear-gradient(120deg,#174931,#2a7850);color:#fff}
.main{margin-left:var(--side);padding:26px 30px 44px}
.top{display:flex;justify-content:space-between;align-items:center;margin-bottom:22px;gap:12px;flex-wrap:wrap}
.top h1{font-size:24px;font-weight:800}
.top p{color:var(--mute);font-size:13px}
.kpis{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:20px}
.kpi{background:var(--card);border-radius:20px;padding:18px 20px;border:1px solid #fff;box-shadow:0 8px 24px #1e48220a}
.kpi small{color:var(--mute);font-size:12px;display:block}
.kpi .val{font-size:22px;font-weight:800;margin-top:6px}
.grid-2{display:grid;grid-template-columns:repeat(2,1fr);gap:18px;margin-bottom:18px}
.chart-card{background:var(--card);border-radius:22px;padding:20px 22px;border:1px solid #fff;box-shadow:0 8px 24px #1e48220a}
.chart-card h3{font-size:15px;font-weight:700;margin-bottom:4px}
.chart-card .sub{font-size:12px;color:var(--mute);margin-bottom:14px}
.chart-box{position:relative;height:280px}
@media(max-width:1100px){.kpis{grid-template-columns:repeat(2,1fr)}.grid-2{grid-template-columns:1fr}}
@media(max-width:860px){.side{display:none}.main{margin-left:0;padding:18px}}
</style>
</head>
<body>

<aside class="side">
  <div class="brand"><span class="lg">🥬</span><span>Green <b>Mart</b></span></div>
  <div class="nav-t">Quản lý</div>
  <nav class="nav">
    <a href="${cp}/admin"><i class="bi bi-speedometer2"></i>Bảng điều khiển</a>
    <a href="${cp}/admin/san-pham"><i class="bi bi-basket3"></i>Sản phẩm</a>
    <a href="${cp}/admin/xuat-nhap-kho"><i class="bi bi-box-arrow-in-down"></i>Xuất nhập kho</a>
    <a href="${cp}/admin/don-hang"><i class="bi bi-receipt"></i>Đơn hàng</a>
    <a class="on" href="${cp}/admin/bao-cao"><i class="bi bi-graph-up-arrow"></i>Báo cáo doanh thu</a>
  </nav>
  <div class="nav-t" style="margin-top:12px">Khác</div>
  <nav class="nav">
    <a href="${cp}/"><i class="bi bi-shop"></i>Xem cửa hàng</a>
  </nav>
</aside>

<main class="main">
  <div class="top">
    <div>
      <h1>Báo cáo doanh thu</h1>
      <p>Tổng hợp số liệu bán hàng từ đơn đặt của khách hàng</p>
    </div>
    <a href="${cp}/admin" style="background:#fff;padding:9px 16px;border-radius:50px;font-weight:600;border:1px solid var(--line)">
      <i class="bi bi-arrow-left"></i> Về bảng điều khiển
    </a>
  </div>

  <section class="kpis">
    <div class="kpi">
      <small>Tổng doanh thu hợp lệ</small>
      <div class="val">₫<fmt:formatNumber value="${report.tongDoanhThu}" pattern="#,##0"/></div>
    </div>
    <div class="kpi">
      <small>Tổng đơn hợp lệ</small>
      <div class="val"><fmt:formatNumber value="${report.tongDonHopLe}" pattern="#,##0"/></div>
    </div>
    <div class="kpi">
      <small>Giá trị đơn trung bình</small>
      <div class="val">₫<fmt:formatNumber value="${report.giaTriDonTrungBinh}" pattern="#,##0"/></div>
    </div>
    <div class="kpi">
      <small>Đơn đã hủy</small>
      <div class="val" style="color:#c62828"><fmt:formatNumber value="${report.tongDonHuy}" pattern="#,##0"/></div>
    </div>
  </section>

  <!-- Hàng 1: Biểu đồ Cột (Theo tháng) + Biểu đồ Đường (7 ngày gần nhất) -->
  <section class="grid-2">
    <div class="chart-card">
      <h3>Doanh thu theo tháng (Biểu đồ cột)</h3>
      <p class="sub">Đơn vị: VNĐ · Năm hiện tại</p>
      <div class="chart-box"><canvas id="barThangChart"></canvas></div>
    </div>
    <div class="chart-card">
      <h3>Xu hướng doanh thu 7 ngày (Biểu đồ đường)</h3>
      <p class="sub">Đơn vị: VNĐ · Theo ngày đặt hàng</p>
      <div class="chart-box"><canvas id="lineNgayChart"></canvas></div>
    </div>
  </section>

  <!-- Hàng 2: Biểu đồ Tròn Doughnut (Trạng thái đơn) + Biểu đồ Ngang (Top sản phẩm) -->
  <section class="grid-2">
    <div class="chart-card">
      <h3>Tỷ lệ trạng thái đơn hàng (Biểu đồ tròn)</h3>
      <p class="sub">Số lượng đơn theo từng trạng thái</p>
      <div class="chart-box"><canvas id="doughnutTrangThaiChart"></canvas></div>
    </div>
    <div class="chart-card">
      <h3>Top 5 sản phẩm doanh thu cao (Biểu đồ ngang)</h3>
      <p class="sub">Tính theo tổng tiền chi tiết đơn hàng</p>
      <div class="chart-box"><canvas id="barTopSpChart"></canvas></div>
    </div>
  </section>
</main>

<script>
(function() {
  const thangLabels = [
    <c:forEach var="lbl" items="${report.thangLabels}" varStatus="st">"${fn:escapeXml(lbl)}"<c:if test="${!st.last}">,</c:if></c:forEach>
  ];
  const doanhThuThang = [
    <c:forEach var="val" items="${report.doanhThuThang}" varStatus="st">${val}<c:if test="${!st.last}">,</c:if></c:forEach>
  ];

  const ngayLabels = [
    <c:forEach var="lbl" items="${report.ngayLabels}" varStatus="st">"${fn:escapeXml(lbl)}"<c:if test="${!st.last}">,</c:if></c:forEach>
  ];
  const doanhThuNgay = [
    <c:forEach var="val" items="${report.doanhThuNgay}" varStatus="st">${val}<c:if test="${!st.last}">,</c:if></c:forEach>
  ];

  const ttLabels = [
    <c:forEach var="entry" items="${report.trangThaiMap}" varStatus="st">"${fn:escapeXml(entry.key)}"<c:if test="${!st.last}">,</c:if></c:forEach>
  ];
  const ttValues = [
    <c:forEach var="entry" items="${report.trangThaiMap}" varStatus="st">${entry.value}<c:if test="${!st.last}">,</c:if></c:forEach>
  ];

  const topSpLabels = [
    <c:forEach var="lbl" items="${report.topSpLabels}" varStatus="st">"${fn:escapeXml(lbl)}"<c:if test="${!st.last}">,</c:if></c:forEach>
  ];
  const topSpDoanhThu = [
    <c:forEach var="val" items="${report.topSpDoanhThu}" varStatus="st">${val}<c:if test="${!st.last}">,</c:if></c:forEach>
  ];

  // 1. Bar Chart - Doanh thu theo tháng
  new Chart(document.getElementById('barThangChart'), {
    type: 'bar',
    data: {
      labels: thangLabels,
      datasets: [{
        label: 'Doanh thu (₫)',
        data: doanhThuThang,
        backgroundColor: '#238455',
        borderRadius: 8
      }]
    },
    options: { responsive: true, maintainAspectRatio: false }
  });

  // 2. Line Chart - 7 ngày gần nhất
  new Chart(document.getElementById('lineNgayChart'), {
    type: 'line',
    data: {
      labels: ngayLabels,
      datasets: [{
        label: 'Doanh thu ngày (₫)',
        data: doanhThuNgay,
        borderColor: '#163b2b',
        backgroundColor: 'rgba(35, 132, 85, 0.16)',
        fill: true,
        tension: 0.35,
        pointRadius: 4
      }]
    },
    options: { responsive: true, maintainAspectRatio: false }
  });

  // 3. Doughnut Chart - Trạng thái đơn hàng
  new Chart(document.getElementById('doughnutTrangThaiChart'), {
    type: 'doughnut',
    data: {
      labels: ttLabels,
      datasets: [{
        data: ttValues,
        backgroundColor: ['#238455', '#f2b878', '#e53935', '#7cb342', '#546e7a']
      }]
    },
    options: { responsive: true, maintainAspectRatio: false }
  });

  // 4. Horizontal Bar Chart - Top 5 sản phẩm
  new Chart(document.getElementById('barTopSpChart'), {
    type: 'bar',
    data: {
      labels: topSpLabels,
      datasets: [{
        label: 'Doanh thu SP (₫)',
        data: topSpDoanhThu,
        backgroundColor: '#f2b878',
        borderRadius: 8
      }]
    },
    options: {
      indexAxis: 'y',
      responsive: true,
      maintainAspectRatio: false
    }
  });
})();
</script>
</body>
</html>