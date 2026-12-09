<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.util.ArrayList, model.SanPham, dao.YeuThichDAO" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="cp" value="${pageContext.request.contextPath}"/>
<%
  YeuThichDAO ytDao = new YeuThichDAO();
  Object dbgUser = (session != null) ? session.getAttribute("currentUser") : null;
  Integer maKH = null;

  if (session != null) {
    String[] attrs = {"currentUser", "khachHang", "customer", "user", "account", "taiKhoan"};
    for (int i = 0; i < attrs.length; i++) {
      Object candidate = session.getAttribute(attrs[i]);
      if (candidate != null) {
        if (dbgUser == null) dbgUser = candidate;
        maKH = ytDao.resolveMaKhachHang(candidate);
        if (maKH != null) break;
      }
    }
  }

  boolean isLoggedIn = (maKH != null);
  List<SanPham> dsYeuThich = isLoggedIn ? ytDao.getFavoriteProducts(maKH) : new ArrayList<SanPham>();

  request.setAttribute("isLoggedIn", isLoggedIn);
  request.setAttribute("dsYeuThich", dsYeuThich);
%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sản phẩm yêu thích - Nông Sản Xanh</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<style>
  :root {
    --bg: #f3f7f4;
    --card: #ffffff;
    --ink: #163b2b;
    --mute: #687d70;
    --green: #238455;
    --green-dark: #175a3a;
    --soft: #e6f3ea;
    --line: #dce8dd;
    --danger: #c62828;
  }
  * { box-sizing: border-box; margin: 0; padding: 0; }
  body {
    font-family: 'Be Vietnam Pro', Arial, sans-serif;
    background: var(--bg);
    color: var(--ink);
    min-height: 100vh;
  }
  a { color: inherit; text-decoration: none; }
  button { font: inherit; cursor: pointer; }

  .dbg-bar {
    background: #fff3cd;
    color: #664d03;
    padding: 8px 18px;
    font-size: 12px;
    border-bottom: 1px solid #ffecb5;
    word-break: break-all;
  }

  .top-bar {
    background: #ffffff;
    border-bottom: 1px solid var(--line);
    padding: 16px 28px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 14px;
    flex-wrap: wrap;
  }
  .brand {
    font-size: 20px;
    font-weight: 800;
    color: var(--green);
    display: flex;
    align-items: center;
    gap: 8px;
  }
  .top-actions { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
  .btn-outline {
    padding: 9px 15px;
    border-radius: 50px;
    border: 1px solid var(--line);
    background: #fff;
    color: var(--ink);
    font-weight: 600;
    font-size: 13px;
    display: inline-flex;
    align-items: center;
    gap: 6px;
  }
  .btn-outline:hover { background: var(--soft); }

  .container { max-width: 1180px; margin: 28px auto 48px; padding: 0 20px; }
  .page-head {
    display: flex;
    justify-content: space-between;
    align-items: flex-end;
    margin-bottom: 22px;
    gap: 12px;
    flex-wrap: wrap;
  }
  .page-head h1 { font-size: 24px; font-weight: 800; color: var(--ink); }
  .page-head p { color: var(--mute); font-size: 13.5px; margin-top: 4px; }
  .count-badge {
    background: var(--soft);
    color: var(--green);
    padding: 7px 14px;
    border-radius: 50px;
    font-weight: 700;
    font-size: 13px;
  }

  .grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(255px, 1fr));
    gap: 18px;
  }
  .card {
    background: var(--card);
    border: 1px solid var(--line);
    border-radius: 18px;
    overflow: hidden;
    box-shadow: 0 6px 20px rgba(22, 59, 43, 0.05);
    display: flex;
    flex-direction: column;
  }
  .thumb {
    height: 170px;
    background: var(--soft);
    display: grid;
    place-items: center;
    position: relative;
    overflow: hidden;
    font-size: 48px;
  }
  .thumb img {
    position: absolute;
    inset: 0;
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
  }
  .body { padding: 14px 16px 16px; display: flex; flex-direction: column; flex: 1; }
  .title { font-size: 15px; font-weight: 700; color: var(--ink); margin-bottom: 6px; }
  .price { font-size: 16px; font-weight: 800; color: var(--green); margin-bottom: 12px; }
  .actions {
    margin-top: auto;
    display: flex;
    gap: 8px;
  }
  .btn-primary {
    flex: 1;
    background: var(--green);
    color: #fff;
    border: none;
    padding: 9px 12px;
    border-radius: 10px;
    font-weight: 700;
    font-size: 13px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 6px;
  }
  .btn-primary:hover { background: var(--green-dark); }
  .btn-remove {
    background: #fdecea;
    color: var(--danger);
    border: none;
    padding: 9px 12px;
    border-radius: 10px;
    font-weight: 700;
    font-size: 13px;
    display: inline-flex;
    align-items: center;
    justify-content: center;
  }
  .btn-remove:hover { background: #fad2cf; }

  .empty-box {
    background: var(--card);
    border: 1px dashed var(--line);
    border-radius: 20px;
    padding: 48px 24px;
    text-align: center;
  }
  .empty-box i { font-size: 42px; color: var(--danger); display: block; margin-bottom: 12px; }
  .empty-box h3 { font-size: 18px; margin-bottom: 8px; }
  .empty-box p { color: var(--mute); font-size: 13.5px; margin-bottom: 18px; }
</style>
</head>
<body>

<div class="dbg-bar">
  SessionID: <b><%= (session != null ? session.getId() : "null") %></b> |
  currentUser: <b><%= (dbgUser != null ? dbgUser.toString() : "NULL") %></b> |
  maKH: <b><%= maKH %></b> |
  count: <b><%= dsYeuThich.size() %></b>
</div>

<header class="top-bar">
  <a class="brand" href="${cp}/trang-chu">
    <i class="bi bi-flower1"></i> Nông Sản Xanh
  </a>
  <div class="top-actions">
    <a class="btn-outline" href="${cp}/trang-chu"><i class="bi bi-house"></i> Trang chủ</a>
    <a class="btn-outline" href="${cp}/danh-muc"><i class="bi bi-grid"></i> Danh mục</a>
  </div>
</header>

<main class="container">
  <div class="page-head">
    <div>
      <h1>Sản phẩm yêu thích</h1>
      <p>Danh sách nông sản bạn đã lưu trong tài khoản của bạn</p>
    </div>
    <span class="count-badge" id="favCountBadge">${dsYeuThich.size()} sản phẩm</span>
  </div>

  <c:choose>
    <c:when test="${!isLoggedIn}">
      <div class="empty-box">
        <i class="bi bi-person-lock"></i>
        <h3>Bạn chưa đăng nhập tài khoản khách hàng</h3>
        <p>Vui lòng đăng nhập để xem và lưu danh sách nông sản yêu thích của bạn.</p>
        <a class="btn-primary" style="display:inline-flex;flex:none;padding:11px 22px;" href="${cp}/dang-nhap">Đăng nhập ngay</a>
      </div>
    </c:when>

    <c:when test="${empty dsYeuThich}">
      <div class="empty-box">
        <i class="bi bi-heartbreak"></i>
        <h3>Chưa có sản phẩm yêu thích nào</h3>
        <p>Hãy bấm biểu tượng trái tim trên các nông sản bạn thích để lưu vào tài khoản.</p>
        <a class="btn-primary" style="display:inline-flex;flex:none;padding:11px 22px;" href="${cp}/trang-chu">Khám phá nông sản</a>
      </div>
    </c:when>

    <c:otherwise>
      <div class="grid" id="favGrid">
        <c:forEach var="sp" items="${dsYeuThich}">
          <article class="card" id="fav-card-${sp.id}">
            <div class="thumb">
              <span>🥬</span>
              <c:if test="${not empty sp.hinhAnh}">
                <c:choose>
                  <c:when test="${sp.hinhAnh.startsWith('http')}">
                    <img src="${sp.hinhAnh}" alt="${sp.ten}" onerror="this.style.display='none'">
                  </c:when>
                  <c:otherwise>
                    <img src="${cp}/${sp.hinhAnh}" alt="${sp.ten}" onerror="this.style.display='none'">
                  </c:otherwise>
                </c:choose>
              </c:if>
            </div>
            <div class="body">
              <div class="title">${sp.ten}</div>
              <div class="price">
                <fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫
              </div>
              <div class="actions">
                <a class="btn-primary" href="${cp}/chi-tiet?id=${sp.id}"><i class="bi bi-eye"></i> Xem chi tiết</a>
                <button type="button" class="btn-remove" onclick="xoaYeuThich(${sp.id})" title="Xóa khỏi yêu thích">
                  <i class="bi bi-trash"></i>
                </button>
              </div>
            </div>
          </article>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>
</main>

<script>
const cp = "${cp}";
function xoaYeuThich(maSP) {
  fetch(cp + "/yeu-thich", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded;charset=UTF-8" },
    body: "action=remove&maSP=" + encodeURIComponent(maSP)
  })
  .then(res => res.json())
  .then(data => {
    if (data.ok) {
      const card = document.getElementById("fav-card-" + maSP);
      if (card) card.remove();
      document.getElementById("favCountBadge").textContent = data.count + " sản phẩm";
      if (data.count === 0) location.reload();
    }
  });
}
</script>
</body>
</html>