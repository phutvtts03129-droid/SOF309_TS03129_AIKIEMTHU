<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%-- Tomcat 10.1+/JSTL 3.0: đổi uri thành jakarta.tags.core / jakarta.tags.fmt --%>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<c:set var="dm" value="${danhMucHienTai}" />
<c:set var="heroTitle" value="${empty dm ? 'Tất cả sản phẩm' : dm.tenDanhMuc}" />
<c:set var="heroIcon"  value="${empty dm ? 'fa-solid fa-basket-shopping' : (empty dm.icon ? 'fa-solid fa-leaf' : dm.icon)}" />
<c:set var="soSpConHang" value="0" />
<c:forEach var="sp" items="${danhSachSanPham}">
  <c:if test="${sp.soLuong gt 0}">
    <c:set var="soSpConHang" value="${soSpConHang + 1}" />
  </c:if>
</c:forEach>
<c:set var="heroCount" value="${soSpConHang}" />
<!DOCTYPE html>
<html lang="vi" class="scroll-smooth">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><c:out value="${heroTitle}"/> - Nông Sản Xanh</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,700;0,800;1,600&family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<script src="https://cdn.tailwindcss.com"></script>
<script>
tailwind.config = {
  theme: { extend: {
    fontFamily: { sans: ['"Plus Jakarta Sans"','sans-serif'], serif: ['"Playfair Display"','serif'] },
    colors: {
      moss: { 50:'#f3f7f4', 100:'#e1ece5', 200:'#c3d9cc', 600:'#2D6A4F', 700:'#23533E', 800:'#1A4331', 900:'#122E22' },
      cream: { 50:'#FDFCFA', 100:'#FAF8F5', 200:'#F2EDE4', 300:'#E6DEC8' },
      terracotta: { 50:'#fdf4f1', 100:'#fbe6df', 500:'#E07A5F', 600:'#C96348', 700:'#A84E36' }
    },
    boxShadow: { luxury:'0 10px 35px -5px rgba(26,67,49,.08)', 'luxury-hover':'0 20px 40px -8px rgba(26,67,49,.16)' }
  } }
}
</script>
<style>
.no-scrollbar::-webkit-scrollbar{display:none}.no-scrollbar{-ms-overflow-style:none;scrollbar-width:none}
.heart.on{background:#E07A5F;color:#fff}
#productGrid.view-list{grid-template-columns:1fr!important}
#productGrid.view-list .pcard{flex-direction:row}
#productGrid.view-list .pcard>.pimg{width:240px;aspect-ratio:auto;flex-shrink:0}
@media(max-width:639px){#productGrid.view-list .pcard{flex-direction:column}#productGrid.view-list .pcard>.pimg{width:100%;aspect-ratio:4/3}}
</style>
</head>
<body class="bg-cream-100 text-slate-800 antialiased font-sans selection:bg-moss-800 selection:text-cream-50">

<!-- ===== TOP BAR ===== -->
<div class="bg-moss-900 text-cream-100 text-xs py-2.5 px-4 border-b border-moss-800">
  <div class="max-w-7xl mx-auto flex flex-wrap items-center justify-between gap-2">
    <span><i class="fa-solid fa-truck-fast text-terracotta-500 mr-1.5"></i>Miễn phí giao hàng đơn từ <strong>199.000đ</strong></span>
    <span class="hidden sm:inline"><i class="fa-solid fa-gift text-terracotta-500 mr-1.5"></i>Mã <strong>NONGSAN10</strong> giảm 10% đơn đầu tiên</span>
    <span><i class="fa-solid fa-phone-volume text-terracotta-500 mr-1.5"></i>Hotline: <strong>0987 654 321</strong></span>
  </div>
</div>

<!-- ===== HEADER ===== -->
<header class="sticky top-0 z-40 bg-cream-50/95 backdrop-blur-md border-b border-cream-200">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex items-center justify-between gap-3 sm:gap-6 py-3">
      <a href="${ctx}/trang-chu" class="flex items-center gap-3 shrink-0 group">
        <div class="w-11 h-11 rounded-2xl bg-gradient-to-br from-moss-800 to-moss-600 flex items-center justify-center text-cream-50 shadow-md group-hover:scale-105 transition-transform">
          <i class="fa-solid fa-seedling text-xl"></i>
        </div>
        <div>
          <span class="font-serif font-extrabold text-xl sm:text-2xl tracking-tight text-moss-900 block leading-none">Nông Sản <span class="text-terracotta-500 italic">Xanh</span></span>
          <span class="hidden sm:block text-[10px] font-semibold uppercase tracking-[0.18em] text-moss-600 mt-0.5">Tươi ngon từ thiên nhiên</span>
        </div>
      </a>

      <!-- Tìm kiếm (giữ nguyên bộ lọc đang chọn) -->
      <form method="get" action="${ctx}/danh-muc" class="hidden md:block flex-1 max-w-xl">
        <input type="hidden" name="ma" value="<c:out value='${ma}'/>">
        <input type="hidden" name="sort" value="<c:out value='${sort}'/>">
        <div class="relative">
          <i class="fa-solid fa-magnifying-glass absolute left-4 top-1/2 -translate-y-1/2 text-moss-600/70 text-sm"></i>
          <input type="text" name="q" value="<c:out value='${q}'/>" placeholder="Tìm trong danh mục..."
                 class="w-full pl-11 pr-24 py-2.5 bg-cream-100 hover:bg-white focus:bg-white text-sm rounded-full border border-cream-300 focus:border-moss-600 focus:ring-4 focus:ring-moss-600/10 outline-none transition-all">
          <button type="submit" class="absolute right-1.5 top-1/2 -translate-y-1/2 px-3.5 py-1.5 rounded-full bg-moss-800 hover:bg-moss-700 text-cream-50 text-xs font-semibold transition-colors">Tìm kiếm</button>
        </div>
      </form>

      <div class="flex items-center gap-2 sm:gap-3 shrink-0">
        <a href="${ctx}/home/yeu-thich.jsp" title="Sản phẩm yêu thích"
           class="relative w-10 h-10 rounded-full bg-cream-100 hover:bg-terracotta-50 border border-cream-300 text-moss-800 hover:text-terracotta-600 flex items-center justify-center transition-colors">
          <i class="fa-regular fa-heart"></i>
          <span id="favCount" class="absolute -top-1 -right-1 min-w-[19px] h-[19px] px-1 rounded-full bg-terracotta-500 text-white text-[10px] font-bold flex items-center justify-center">0</span>
        </a>
        <a href="${ctx}/trang-chu" class="inline-flex items-center gap-2 px-4 sm:px-5 py-2.5 rounded-full bg-moss-800 hover:bg-moss-700 text-cream-50 font-semibold text-sm shadow-md transition-all">
          <i class="fa-solid fa-arrow-left text-xs text-terracotta-500"></i><span class="hidden sm:inline">Về trang chủ</span>
        </a>
      </div>
    </div>
    <!-- Tìm kiếm mobile -->
    <form method="get" action="${ctx}/danh-muc" class="pb-3 md:hidden">
      <input type="hidden" name="ma" value="<c:out value='${ma}'/>">
      <div class="relative">
        <i class="fa-solid fa-magnifying-glass absolute left-3.5 top-1/2 -translate-y-1/2 text-moss-600 text-sm"></i>
        <input type="text" name="q" value="<c:out value='${q}'/>" placeholder="Tìm rau củ quả..."
               class="w-full pl-10 pr-4 py-2 bg-cream-100 focus:bg-white text-sm rounded-xl border border-cream-300 focus:border-moss-600 outline-none">
      </div>
    </form>
  </div>
</header>

<!-- ===== HERO (có ảnh collage) ===== -->
<%-- Ảnh lấy từ 3 sản phẩm đầu của danh mục; thiếu thì dùng ảnh mặc định --%>
<c:set var="u1" value="https://images.unsplash.com/photo-1542838132-92c53300491e?auto=format&fit=crop&w=900&q=85" />
<c:set var="u2" value="https://images.unsplash.com/photo-1592924357228-91a4daadcfea?auto=format&fit=crop&w=600&q=80" />
<c:set var="u3" value="https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?auto=format&fit=crop&w=600&q=80" />
<c:set var="n2" value="Ngọt tự nhiên" />
<c:set var="n3" value="Tươi mới mỗi ngày" />
<c:if test="${not empty danhSachSanPham and danhSachSanPham.size() ge 1 and not empty danhSachSanPham[0].hinhAnh}">
  <c:set var="u1" value="${danhSachSanPham[0].hinhAnh}" />
</c:if>
<c:if test="${not empty danhSachSanPham and danhSachSanPham.size() ge 2 and not empty danhSachSanPham[1].hinhAnh}">
  <c:set var="u2" value="${danhSachSanPham[1].hinhAnh}" /><c:set var="n2" value="${danhSachSanPham[1].ten}" />
</c:if>
<c:if test="${not empty danhSachSanPham and danhSachSanPham.size() ge 3 and not empty danhSachSanPham[2].hinhAnh}">
  <c:set var="u3" value="${danhSachSanPham[2].hinhAnh}" /><c:set var="n3" value="${danhSachSanPham[2].ten}" />
</c:if>

<section class="relative overflow-hidden bg-moss-900 text-cream-50">
  <c:if test="${not empty dm and not empty dm.hinhAnh}">
    <div class="absolute inset-0 opacity-20 pointer-events-none">
      <img src="<c:out value='${dm.hinhAnh}'/>" alt="" class="w-full h-full object-cover" onerror="this.style.display='none'">
    </div>
  </c:if>
  <div class="absolute inset-0 bg-gradient-to-r from-moss-900 via-moss-900/95 to-moss-800/80 pointer-events-none"></div>

  <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-6 pb-20 sm:pb-24">
    <nav class="text-xs text-cream-200/80 mb-8" aria-label="Đường dẫn">
      <a href="${ctx}/trang-chu" class="hover:text-terracotta-500">Trang chủ</a><span class="mx-2">/</span>
      <a href="${ctx}/danh-muc" class="hover:text-terracotta-500">Danh mục</a>
      <c:if test="${not empty dm}"><span class="mx-2">/</span><span class="text-cream-50"><c:out value="${dm.tenDanhMuc}"/></span></c:if>
    </nav>

    <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 lg:gap-10 items-center">

      <!-- Nội dung bên trái -->
      <div class="lg:col-span-6 space-y-5">
        <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-moss-800/90 border border-moss-600/60 text-xs font-semibold text-cream-200">
          <span class="w-2 h-2 rounded-full bg-terracotta-500 animate-ping"></span>
          <i class="<c:out value='${heroIcon}'/>"></i><span>DANH MỤC NÔNG SẢN</span>
        </div>
        <h1 class="font-serif font-bold text-4xl sm:text-5xl lg:text-[52px] leading-[1.15] tracking-tight">
          <c:out value="${heroTitle}"/><br>
          <span class="text-terracotta-500 italic font-semibold">Tươi nguyên</span> tới bàn ăn
        </h1>
        <p class="text-cream-200/90 text-sm sm:text-base leading-relaxed max-w-xl">
          <c:choose>
            <c:when test="${not empty dm}"><c:out value="${dm.mota}"/></c:when>
            <c:otherwise>Rau củ, trái cây, nấm và nông sản chế biến từ các nhà vườn liên kết, giao tận nhà trong ngày.</c:otherwise>
          </c:choose>
        </p>
        <div class="flex flex-wrap items-center gap-3.5 pt-2">
          <a href="#san-pham" class="inline-flex items-center gap-2.5 px-6 py-3.5 rounded-full bg-terracotta-500 hover:bg-terracotta-600 text-white font-bold text-sm shadow-lg shadow-terracotta-500/30 transition-all hover:-translate-y-0.5">
            <span>Xem sản phẩm</span><i class="fa-solid fa-arrow-right"></i></a>
          <a href="${ctx}/trang-chu" class="inline-flex items-center gap-2 px-5 py-3.5 rounded-full bg-moss-800/80 hover:bg-moss-700 text-cream-100 border border-moss-600 font-semibold text-sm transition-colors">
            <i class="fa-solid fa-house text-terracotta-500"></i><span>Về trang chủ</span></a>
        </div>
        <div class="grid grid-cols-3 gap-4 pt-5 border-t border-moss-800">
          <div><p class="font-serif font-bold text-xl sm:text-2xl"><c:out value="${heroCount}"/></p><p class="text-xs text-cream-200/80 mt-0.5">Sản phẩm</p></div>
          <div><p class="font-serif font-bold text-xl sm:text-2xl text-terracotta-500">${danhSachDanhMuc.size()}</p><p class="text-xs text-cream-200/80 mt-0.5">Nhóm danh mục</p></div>
          <div><p class="font-serif font-bold text-xl sm:text-2xl">2 Giờ</p><p class="text-xs text-cream-200/80 mt-0.5">Giao lạnh hỏa tốc</p></div>
        </div>
      </div>

      <!-- Collage 3 ảnh bên phải -->
      <div class="lg:col-span-6">
        <div class="grid grid-cols-12 gap-3.5 sm:gap-4 items-center">
          <div class="col-span-7 relative rounded-3xl overflow-hidden shadow-2xl border-2 border-moss-700/70 group">
            <img src="<c:out value='${u1}'/>" alt="<c:out value='${heroTitle}'/>"
                 onerror="this.onerror=null;this.src='https://placehold.co/700x850/1A4331/FAF8F5?text=Nong+San+Xanh'"
                 class="w-full h-72 sm:h-96 object-cover group-hover:scale-105 transition-transform duration-700">
            <div class="absolute bottom-3.5 left-3.5 right-3.5 bg-cream-50/95 backdrop-blur-md text-moss-900 p-3 rounded-2xl shadow-lg flex items-center justify-between gap-2">
              <div class="min-w-0">
                <span class="text-[10px] font-bold uppercase tracking-wider text-terracotta-600">Chọn lọc hôm nay</span>
                <p class="font-serif font-bold text-sm truncate"><c:out value="${heroTitle}"/></p>
              </div>
              <span class="w-8 h-8 shrink-0 rounded-full bg-moss-800 text-cream-50 flex items-center justify-center text-xs"><i class="fa-solid fa-leaf"></i></span>
            </div>
          </div>
          <div class="col-span-5 space-y-3.5 sm:space-y-4">
            <div class="relative rounded-3xl overflow-hidden shadow-xl border-2 border-moss-700/70 group">
              <img src="<c:out value='${u2}'/>" alt="" onerror="this.onerror=null;this.src='https://placehold.co/500x400/2D6A4F/FAF8F5?text=Tuoi+Ngon'"
                   class="w-full h-[8.5rem] sm:h-[11.5rem] object-cover group-hover:scale-105 transition-transform duration-700">
              <span class="absolute top-2.5 left-2.5 max-w-[85%] truncate px-2.5 py-0.5 rounded-full bg-terracotta-500 text-white text-[10px] font-bold"><c:out value="${n2}"/></span>
            </div>
            <div class="relative rounded-3xl overflow-hidden shadow-xl border-2 border-moss-700/70 group">
              <img src="<c:out value='${u3}'/>" alt="" onerror="this.onerror=null;this.src='https://placehold.co/500x400/2D6A4F/FAF8F5?text=Huu+Co'"
                   class="w-full h-[8.5rem] sm:h-[11.5rem] object-cover group-hover:scale-105 transition-transform duration-700">
              <span class="absolute top-2.5 left-2.5 max-w-[85%] truncate px-2.5 py-0.5 rounded-full bg-moss-800/90 text-cream-50 text-[10px] font-bold"><c:out value="${n3}"/></span>
            </div>
          </div>
        </div>
      </div>

    </div>
  </div>
</section>

<!-- ===== DANH MỤC TRỰC QUAN ===== -->
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 -mt-10 relative z-10">
  <div class="bg-cream-50 rounded-3xl shadow-luxury border border-cream-200 p-4 sm:p-6">
    <div class="mb-4">
      <span class="text-xs font-bold uppercase tracking-widest text-terracotta-500">Khám phá theo nhóm</span>
      <h2 class="font-serif font-bold text-xl sm:text-2xl text-moss-900">Danh mục nông sản</h2>
    </div>
    <div class="flex gap-3.5 overflow-x-auto no-scrollbar pb-1 lg:grid lg:grid-cols-6 lg:overflow-visible">
      <a href="${ctx}/danh-muc"
         class="group shrink-0 w-36 lg:w-auto rounded-2xl overflow-hidden bg-white border transition-all hover:shadow-md ${empty ma ? 'border-moss-800 ring-2 ring-moss-800/20' : 'border-cream-200 hover:border-moss-600/50'}">
        <div class="h-24 bg-gradient-to-br from-moss-800 to-moss-600 flex items-center justify-center text-cream-50 text-3xl">
          <i class="fa-solid fa-border-all"></i>
        </div>
        <div class="px-3 py-2.5 flex items-center justify-between gap-2">
          <span class="font-serif font-bold text-sm text-moss-900 truncate">Tất cả</span>
          <span class="text-[11px] px-2 py-0.5 rounded-full bg-cream-200 text-slate-600">${tongTatCa}</span>
        </div>
      </a>
      <c:forEach var="d" items="${danhSachDanhMuc}">
        <a href="${ctx}/danh-muc?ma=<c:out value='${d.maDanhMuc}'/>"
           class="group shrink-0 w-36 lg:w-auto rounded-2xl overflow-hidden bg-white border transition-all hover:shadow-md ${ma eq d.maDanhMuc ? 'border-moss-800 ring-2 ring-moss-800/20' : 'border-cream-200 hover:border-moss-600/50'}">
          <div class="relative h-24 overflow-hidden bg-moss-100">
            <img src="<c:out value='${d.hinhAnh}'/>" alt="<c:out value='${d.tenDanhMuc}'/>" loading="lazy"
                 onerror="this.style.display='none'"
                 class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500">
            <div class="absolute inset-0 bg-gradient-to-t from-moss-900/60 to-transparent"></div>
            <i class="<c:out value='${empty d.icon ? "fa-solid fa-leaf" : d.icon}'/> absolute bottom-2 left-3 text-white"></i>
          </div>
          <div class="px-3 py-2.5 flex items-center justify-between gap-2">
            <span class="font-serif font-bold text-sm text-moss-900 truncate"><c:out value="${d.tenDanhMuc}"/></span>
            <span class="text-[11px] px-2 py-0.5 rounded-full bg-cream-200 text-slate-600"><c:out value="${empty soLuongTheoDM[d.id] ? 0 : soLuongTheoDM[d.id]}"/></span>
          </div>
        </a>
      </c:forEach>
    </div>
  </div>
</section>

<!-- ===== ƯU ĐÃI TRONG NGÀY (sản phẩm đang giảm giá) ===== -->
<c:set var="fsN" value="0" />
<c:forEach var="sp" items="${danhSachSanPham}">
</c:forEach>
<c:if test="${fsN gt 0}">
<section class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 mt-10">
  <div class="rounded-3xl bg-gradient-to-br from-terracotta-50 via-cream-50 to-moss-50 border border-terracotta-500/20 shadow-luxury p-5 sm:p-8">
    <div class="flex flex-col md:flex-row md:items-center justify-between gap-4 pb-6 border-b border-cream-200">
      <div class="flex items-center gap-3.5">
        <div class="w-12 h-12 rounded-2xl bg-terracotta-500 text-white flex items-center justify-center text-xl shadow-md shrink-0"><i class="fa-solid fa-bolt"></i></div>
        <div>
          <div class="flex items-center gap-2">
            <h2 class="font-serif font-extrabold text-xl sm:text-2xl text-moss-900">Ưu Đãi Thu Hoạch Trong Ngày</h2>
            <span class="hidden sm:inline-block px-2.5 py-0.5 rounded-full bg-terracotta-500 text-white text-[11px] font-bold">ĐANG GIẢM GIÁ</span>
          </div>
          <p class="text-xs sm:text-sm text-slate-600 mt-0.5">Số lượng có hạn, giá ưu đãi áp dụng đến hết hôm nay</p>
        </div>
      </div>
      <div class="flex items-center gap-2.5">
        <span class="text-xs font-semibold text-slate-600">Kết thúc sau:</span>
        <div class="flex items-center gap-1.5 font-mono font-bold text-sm sm:text-base">
          <span id="fsH" class="w-9 h-9 rounded-xl bg-moss-900 text-cream-50 flex items-center justify-center">00</span><span class="text-terracotta-600 font-extrabold">:</span>
          <span id="fsM" class="w-9 h-9 rounded-xl bg-moss-900 text-cream-50 flex items-center justify-center">00</span><span class="text-terracotta-600 font-extrabold">:</span>
          <span id="fsS" class="w-9 h-9 rounded-xl bg-terracotta-500 text-white flex items-center justify-center">00</span>
        </div>
      </div>
    </div>

   <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-5 pt-6">
      <c:set var="fsI" value="0" />
      <c:forEach var="sp" items="${danhSachSanPham}">
        <c:if test="${sp.soLuong gt 0 and not empty sp.giaGoc and sp.giaGoc gt sp.gia and fsI lt 4}">
          <c:set var="fsI" value="${fsI + 1}" />
          <div class="bg-white rounded-2xl border border-cream-200 p-3.5 hover:shadow-luxury transition-all flex flex-col justify-between group">
            <div>
              <div class="relative aspect-[4/3] rounded-xl overflow-hidden bg-cream-100 mb-3">
                <img src="<c:out value='${sp.hinhAnh}'/>" alt="<c:out value='${sp.ten}'/>" loading="lazy"
                     onerror="this.onerror=null;this.src='https://placehold.co/500x380/1A4331/FAF8F5?text=Uu+Dai'"
                     class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500">
              </div>
              <span class="text-[11px] font-semibold text-moss-600"><c:out value="${sp.xuatXu}"/></span>
              <h3 class="font-serif font-bold text-base text-moss-900 line-clamp-1 mt-0.5"><c:out value="${sp.ten}"/></h3>
              <div class="flex items-baseline gap-2 mt-2">
                <span class="font-extrabold text-lg text-terracotta-600"><fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</span>
                <span class="text-xs text-slate-400 line-through"><fmt:formatNumber value="${sp.giaGoc}" type="number" groupingUsed="true"/>₫</span>
              </div>
            </div>
            <div class="mt-3 pt-2.5 border-t border-cream-100 space-y-2.5">
              <div>
                <div class="flex justify-between text-[11px] font-semibold mb-1">
                  <span class="text-terracotta-600"><i class="fa-solid fa-fire mr-1"></i>Còn <c:out value="${sp.soLuong}"/> sản phẩm</span>
                </div>
                <div class="w-full h-2 bg-terracotta-100 rounded-full overflow-hidden">
                  <div class="h-full bg-gradient-to-r from-terracotta-500 to-amber-500 rounded-full"
                       style="width:${sp.soLuong gt 100 ? 100 : (sp.soLuong lt 5 ? 5 : sp.soLuong)}%"></div>
                </div>
              </div>
              <a href="${ctx}/thanh-toan?id=${sp.id}"
                 class="w-full py-2 rounded-xl bg-moss-800 hover:bg-moss-700 text-cream-50 font-bold text-xs transition-colors flex items-center justify-center gap-1.5">
                <i class="fa-solid fa-basket-shopping text-terracotta-500"></i><span>Chốt ưu đãi ngay</span></a>
            </div>
          </div>
        </c:if>
      </c:forEach>
    </div>
  </div>
</section>
</c:if>

<!-- ===== DANH SÁCH SẢN PHẨM + BỘ LỌC ===== -->
<main id="san-pham" class="scroll-mt-24 max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-12 pb-12">
  <div class="mb-6">
    <span class="text-xs font-bold uppercase tracking-widest text-moss-600">Cửa hàng trực tuyến</span>
    <h2 class="font-serif font-bold text-2xl sm:text-3xl text-moss-900 mt-1">Tất Cả Rau Củ Quả Tươi Sạch</h2>
  </div>
  <div class="flex flex-col lg:flex-row gap-8 items-start">
    <div id="filterBackdrop" onclick="toggleFilter(false)" class="fixed inset-0 bg-moss-900/60 backdrop-blur-md z-40 hidden lg:hidden"></div>
    <aside id="filterSidebar"
           class="fixed inset-y-0 left-0 z-50 w-80 max-w-[86vw] bg-cream-50 lg:bg-transparent lg:sticky lg:top-24 lg:z-auto lg:w-72 xl:w-80 shrink-0 -translate-x-full lg:translate-x-0 transition-transform duration-300 overflow-y-auto lg:overflow-visible p-4 lg:p-0 shadow-2xl lg:shadow-none">
      <div class="bg-cream-50 rounded-3xl border border-cream-200 shadow-luxury p-5 sm:p-6 space-y-6">
        <div class="flex items-center justify-between pb-3.5 border-b border-cream-200">
          <div class="flex items-center gap-2.5">
            <span class="w-8 h-8 rounded-xl bg-moss-800 text-cream-50 flex items-center justify-center text-xs"><i class="fa-solid fa-sliders"></i></span>
            <h3 class="font-serif font-bold text-lg text-moss-900">Bộ Lọc Thông Minh</h3>
          </div>
          <button type="button" onclick="toggleFilter(false)" class="lg:hidden w-8 h-8 rounded-full bg-cream-200 text-moss-900 flex items-center justify-center"><i class="fa-solid fa-xmark"></i></button>
        </div>

        <div>
          <h4 class="text-xs font-bold uppercase tracking-wider text-slate-400 mb-3">Danh mục sản phẩm</h4>
          <ul class="space-y-1.5">
            <li><a href="${ctx}/danh-muc" class="flex items-center justify-between px-3.5 py-2.5 rounded-xl text-sm font-medium transition-all ${empty ma ? 'bg-moss-800 text-cream-50 font-bold' : 'text-slate-700 hover:bg-cream-100'}">
              <span class="flex items-center gap-2.5"><i class="fa-solid fa-border-all w-4 text-center ${empty ma ? 'text-terracotta-500' : 'text-moss-600'}"></i>Tất cả nông sản</span>
              <span class="text-xs px-2 py-0.5 rounded-full ${empty ma ? 'bg-moss-700 text-cream-100' : 'bg-cream-200 text-slate-600'}">${tongTatCa}</span></a></li>
            <c:forEach var="d" items="${danhSachDanhMuc}">
              <c:set var="on" value="${ma eq d.maDanhMuc}" />
              <li><a href="${ctx}/danh-muc?ma=<c:out value='${d.maDanhMuc}'/>" class="flex items-center justify-between px-3.5 py-2.5 rounded-xl text-sm font-medium transition-all ${on ? 'bg-moss-800 text-cream-50 font-bold' : 'text-slate-700 hover:bg-cream-100'}">
                <span class="flex items-center gap-2.5 min-w-0"><i class="<c:out value='${empty d.icon ? "fa-solid fa-leaf" : d.icon}'/> w-4 text-center ${on ? 'text-terracotta-500' : 'text-moss-600'}"></i><span class="truncate"><c:out value="${d.tenDanhMuc}"/></span></span>
                <span class="text-xs px-2 py-0.5 rounded-full ${on ? 'bg-moss-700 text-cream-100' : 'bg-cream-200 text-slate-600'}"><c:out value="${empty soLuongTheoDM[d.id] ? 0 : soLuongTheoDM[d.id]}"/></span></a></li>
            </c:forEach>
          </ul>
        </div>

        <div class="pt-4 border-t border-cream-200">
          <div class="flex items-center justify-between mb-3">
            <h4 class="text-xs font-bold uppercase tracking-wider text-slate-400">Mức giá tối đa</h4>
            <span id="priceVal" class="text-xs font-bold text-moss-800 bg-moss-100 px-2.5 py-1 rounded-lg">0đ</span>
          </div>
          <input type="range" id="priceSlider" min="0" max="100" step="5000" value="100" class="w-full h-2 bg-cream-200 rounded-lg appearance-none cursor-pointer accent-moss-800">
          <div class="flex justify-between text-[11px] text-slate-400 mt-1.5 font-medium"><span id="priceMin">0đ</span><span id="priceMax">0đ</span></div>
          <div class="grid grid-cols-2 gap-2 mt-3">
            <button type="button" onclick="setMax(35000)" class="text-xs py-1.5 px-2.5 rounded-xl bg-cream-100 hover:bg-moss-800 hover:text-white border border-cream-300 text-slate-700 font-semibold transition-colors">Dưới 35.000đ</button>
            <button type="button" onclick="setMax(65000)" class="text-xs py-1.5 px-2.5 rounded-xl bg-cream-100 hover:bg-moss-800 hover:text-white border border-cream-300 text-slate-700 font-semibold transition-colors">Dưới 65.000đ</button>
          </div>
        </div>

        <div class="pt-4 border-t border-cream-200">
          <h4 class="text-xs font-bold uppercase tracking-wider text-slate-400 mb-3">Chứng nhận chất lượng</h4>
          <div class="space-y-2.5">
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="hữu cơ|organic" class="cert w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700 flex-1">Hữu cơ / Organic</span><span class="text-[10px] px-2 py-0.5 rounded-md bg-moss-100 text-moss-800 font-bold">Sạch</span></label>
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="globalgap" class="cert w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700 flex-1">Chuẩn GlobalGAP</span><span class="text-[10px] px-2 py-0.5 rounded-md bg-emerald-50 text-emerald-700 font-bold">Quốc tế</span></label>
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="vietgap" class="cert w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700 flex-1">Chuẩn VietGAP</span><span class="text-[10px] px-2 py-0.5 rounded-md bg-amber-50 text-amber-700 font-bold">VN</span></label>
          </div>
        </div>

        <div class="pt-4 border-t border-cream-200">
          <h4 class="text-xs font-bold uppercase tracking-wider text-slate-400 mb-3">Nguồn gốc vùng miền</h4>
          <div class="space-y-2.5">
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="dalat" class="reg w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700">Cao nguyên Đà Lạt</span></label>
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="taynguyen" class="reg w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700">Đắk Lắk &amp; Tây Nguyên</span></label>
            <label class="flex items-center gap-3 cursor-pointer"><input type="checkbox" value="mientay" class="reg w-4 h-4 accent-moss-800"><span class="text-sm text-slate-700">Vườn cây Miền Tây</span></label>
          </div>
        </div>

        <div class="pt-4 border-t border-cream-200 space-y-2">
          <button type="button" onclick="resetFilters()" class="w-full py-2.5 px-4 rounded-xl bg-cream-200/70 hover:bg-cream-200 text-moss-900 font-bold text-xs transition-colors flex items-center justify-center gap-2"><i class="fa-solid fa-rotate-left"></i><span>Đặt lại tất cả bộ lọc</span></button>
          <button type="button" onclick="toggleFilter(false)" class="lg:hidden w-full py-2.5 px-4 rounded-xl bg-moss-800 text-white font-bold text-xs">Áp dụng bộ lọc</button>
        </div>
      </div>
    </aside>
    <div class="flex-1 min-w-0 w-full">
      <div class="bg-cream-50 rounded-2xl border border-cream-200 p-4 mb-6 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div class="flex flex-wrap items-center gap-2.5 text-sm text-slate-600">
          <span>Hiển thị <strong id="productCount" class="text-moss-900 font-extrabold">${danhSachSanPham.size()}</strong> sản phẩm
            <c:if test="${not empty q}"> cho “<strong class="text-moss-900"><c:out value="${q}"/></strong>”</c:if></span>
          <c:if test="${not empty q}">
            <a href="${ctx}/danh-muc?ma=<c:out value='${ma}'/>" class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold bg-terracotta-50 text-terracotta-700 border border-terracotta-500/30">Xóa từ khóa <i class="fa-solid fa-xmark"></i></a>
          </c:if>
          <span id="filterBadge" class="hidden inline-flex items-center gap-1.5 px-3 py-1 rounded-full text-xs font-bold bg-terracotta-50 text-terracotta-700 border border-terracotta-500/30">
            Đang áp dụng lọc <button type="button" onclick="resetFilters()" title="Xóa bộ lọc"><i class="fa-solid fa-xmark"></i></button></span>
        </div>
        <div class="flex items-center justify-between sm:justify-end gap-3">
          <button type="button" onclick="toggleFilter(true)" class="lg:hidden inline-flex items-center gap-1.5 px-3 py-2 rounded-xl bg-cream-200/70 text-moss-900 text-xs font-bold"><i class="fa-solid fa-sliders text-moss-700"></i>Bộ lọc</button>
          <form method="get" action="${ctx}/danh-muc" class="flex items-center gap-2">
            <input type="hidden" name="ma" value="<c:out value='${ma}'/>">
            <input type="hidden" name="q" value="<c:out value='${q}'/>">
            <label for="sortSelect" class="hidden sm:block text-xs text-slate-500 font-medium whitespace-nowrap">Sắp xếp theo:</label>
            <select id="sortSelect" name="sort" onchange="this.form.submit()" class="bg-cream-100 hover:bg-white border border-cream-300 text-moss-900 text-xs sm:text-sm font-semibold rounded-xl px-3 py-2 outline-none focus:border-moss-600 cursor-pointer">
              <option value="moi"      ${sort eq 'moi'      ? 'selected' : ''}>Mới nhất</option>
              <option value="gia-tang" ${sort eq 'gia-tang' ? 'selected' : ''}>Giá thấp đến cao</option>
              <option value="gia-giam" ${sort eq 'gia-giam' ? 'selected' : ''}>Giá cao đến thấp</option>
              <option value="ten"      ${sort eq 'ten'      ? 'selected' : ''}>Tên A - Z</option>
            </select>
          </form>
          <div class="inline-flex items-center bg-cream-100 p-1 rounded-xl border border-cream-300">
            <button type="button" id="gridBtn" onclick="setView('grid')" class="p-2 rounded-lg bg-moss-800 text-cream-50" title="Dạng lưới"><i class="fa-solid fa-grip text-xs"></i></button>
            <button type="button" id="listBtn" onclick="setView('list')" class="p-2 rounded-lg text-slate-500" title="Dạng danh sách"><i class="fa-solid fa-list text-xs"></i></button>
          </div>
        </div>
      </div>

  <c:choose>
    <c:when test="${empty danhSachSanPham}">
      <div class="bg-cream-50 rounded-3xl border border-cream-200 p-12 text-center shadow-luxury">
        <div class="w-16 h-16 rounded-2xl bg-moss-50 text-moss-700 flex items-center justify-center mx-auto mb-4 text-2xl"><i class="fa-solid fa-seedling"></i></div>
        <h3 class="font-serif font-bold text-xl text-moss-900 mb-2">Chưa tìm thấy nông sản phù hợp</h3>
        <p class="text-sm text-slate-500 max-w-md mx-auto mb-6">Hãy thử từ khóa khác hoặc xem toàn bộ sản phẩm trong danh mục.</p>
        <a href="${ctx}/danh-muc?ma=<c:out value='${ma}'/>" class="inline-flex items-center gap-2 px-6 py-3 rounded-full bg-moss-800 hover:bg-moss-700 text-white font-bold text-sm transition-colors">
          <i class="fa-solid fa-rotate-left"></i>Xóa bộ lọc</a>
      </div>
    </c:when>
    <c:otherwise>
<div id="productGrid" class="grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-3 gap-5 sm:gap-6">
        <c:forEach var="sp" items="${danhSachSanPham}">
          <c:if test="${sp.soLuong gt 0}">
            <article data-price="<c:out value='${sp.gia}'/>" data-origin="<c:out value='${sp.xuatXu}'/>" class="pcard group bg-cream-50 rounded-3xl border border-cream-200 hover:shadow-luxury-hover hover:border-moss-600/40 hover:-translate-y-1 transition-all duration-300 flex flex-col overflow-hidden">
              <div class="pimg relative aspect-[4/3] overflow-hidden bg-cream-200">
                <img src="<c:out value='${sp.hinhAnh}'/>" alt="<c:out value='${sp.ten}'/>" loading="lazy"
                     onerror="this.onerror=null;this.src='https://placehold.co/600x450/1A4331/FAF8F5?text=Nong+San+Xanh'"
                     class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-700">

                <c:if test="${sp.noiBat}">
                  <span class="absolute top-3.5 left-3.5 px-3 py-1 rounded-full bg-moss-800 text-cream-50 text-[11px] font-extrabold shadow-sm">
                    <i class="fa-solid fa-fire text-terracotta-500 mr-1"></i>Nổi bật</span>
                </c:if>

                <button type="button" class="heart absolute top-3.5 right-3.5 w-9 h-9 rounded-full bg-white/90 hover:bg-terracotta-500 text-moss-900 hover:text-white shadow-md flex items-center justify-center transition-all"
                        data-id="${sp.id}" title="Lưu vào yêu thích"><i class="fa-regular fa-heart text-xs"></i></button>

                <div class="absolute bottom-3 left-3.5 right-3.5 flex items-center justify-between gap-2">
                  <span class="px-2.5 py-1 rounded-lg bg-moss-900/80 backdrop-blur-md text-cream-50 text-[11px] font-medium truncate">
                    <i class="fa-solid fa-location-dot text-terracotta-500 mr-1"></i><c:out value="${sp.xuatXu}"/></span>
                  <span class="px-2.5 py-1 rounded-lg bg-white/90 text-moss-900 text-[11px] font-bold shrink-0"><c:out value="${sp.donViTinh}"/></span>
                </div>
              </div>

              <div class="p-5 flex-1 flex flex-col">
                <h3 class="font-serif font-bold text-lg text-moss-900 group-hover:text-terracotta-600 transition-colors line-clamp-2 leading-snug min-h-[3rem]">
                  <c:out value="${sp.ten}"/></h3>
                <p class="text-xs text-slate-500 leading-relaxed line-clamp-2 mt-2 flex-1"><c:out value="${sp.motaNgan}"/></p>

                <div class="pt-3.5 mt-3.5 border-t border-cream-200">
                  <div class="flex items-baseline gap-2 flex-wrap mb-3.5">
                    <span class="font-serif font-extrabold text-xl text-moss-900 leading-none">
                      <fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</span>
                  </div>
                  <div class="grid grid-cols-2 gap-2">
                    
                    <a href="${ctx}/thanh-toan?id=${sp.id}"
                       class="text-center py-2.5 rounded-xl border-2 border-moss-800 bg-moss-800 hover:bg-moss-700 text-cream-50 font-bold text-xs transition-colors">
                      <i class="fa-solid fa-basket-shopping text-terracotta-500 mr-1"></i>Thanh toán</a>
                  </div>
                </div>
              </div>
            </article>
          </c:if>
        </c:forEach>
      </div>
    </c:otherwise>
  </c:choose>

      <div id="emptyFilter" class="hidden bg-cream-50 rounded-3xl border border-cream-200 p-12 text-center shadow-luxury">
        <div class="w-16 h-16 rounded-2xl bg-moss-50 text-moss-700 flex items-center justify-center mx-auto mb-4 text-2xl"><i class="fa-solid fa-seedling"></i></div>
        <h3 class="font-serif font-bold text-xl text-moss-900 mb-2">Chưa có nông sản khớp bộ lọc</h3>
        <p class="text-sm text-slate-500 mb-6">Hãy nới rộng mức giá hoặc bỏ bớt tiêu chí lọc.</p>
        <button type="button" onclick="resetFilters()" class="inline-flex items-center gap-2 px-6 py-3 rounded-full bg-moss-800 hover:bg-moss-700 text-white font-bold text-sm"><i class="fa-solid fa-rotate-left"></i>Đặt lại bộ lọc</button>
      </div>
    </div>
  </div>
</main>

<!-- ===== FOOTER ===== -->
<footer class="bg-moss-900 text-cream-200 border-t border-moss-800">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10 grid grid-cols-1 md:grid-cols-3 gap-8">
    <div class="space-y-3">
      <span class="font-serif font-extrabold text-2xl text-cream-50">Nông Sản <span class="text-terracotta-500 italic">Xanh</span></span>
      <p class="text-xs sm:text-sm text-cream-200/80 leading-relaxed">Nông sản tươi sạch từ các nhà vườn liên kết, giao tận nhà để bữa cơm gia đình thêm xanh và ngon.</p>
    </div>
    <div>
      <h4 class="font-serif font-bold text-base text-cream-50 mb-3">Danh mục</h4>
      <ul class="space-y-2 text-xs sm:text-sm text-cream-200/80">
        <c:forEach var="d" items="${danhSachDanhMuc}">
          <li><a href="${ctx}/danh-muc?ma=<c:out value='${d.maDanhMuc}'/>" class="hover:text-terracotta-500 transition-colors"><c:out value="${d.tenDanhMuc}"/></a></li>
        </c:forEach>
      </ul>
    </div>
    <div>
      <h4 class="font-serif font-bold text-base text-cream-50 mb-3">Liên hệ</h4>
      <ul class="space-y-2 text-xs sm:text-sm text-cream-200/80">
        <li><i class="fa-solid fa-phone text-terracotta-500 mr-2"></i>Hotline: 0987 654 321</li>
        <li><i class="fa-solid fa-truck-fast text-terracotta-500 mr-2"></i>Miễn phí giao hàng từ 199.000đ</li>
      </ul>
    </div>
  </div>
  <div class="border-t border-moss-800 py-4 text-center text-xs text-cream-200/60">© 2026 Nông Sản Xanh. Bảo lưu mọi quyền.</div>
</footer>

<script>
/* Yêu thích: lưu mảng id trong localStorage 'favs' (cùng định dạng với index.jsp) */
(function () {
  function ids() {
    try { return JSON.parse(localStorage.getItem('favs') || '[]').map(function (x) { return String(x && x.id !== undefined ? x.id : x); }); }
    catch (e) { return []; }
  }
  function paint() {
    var f = ids();
    document.getElementById('favCount').textContent = f.length;
    document.querySelectorAll('.heart').forEach(function (h) {
      var on = f.indexOf(h.dataset.id) > -1;
      h.classList.toggle('on', on);
      h.querySelector('i').className = (on ? 'fa-solid' : 'fa-regular') + ' fa-heart text-xs';
    });
  }
  document.addEventListener('click', function (e) {
    var h = e.target.closest('.heart'); if (!h) return;
    var f = ids(), i = f.indexOf(h.dataset.id);
    if (i > -1) f.splice(i, 1); else f.push(h.dataset.id);
    try { localStorage.setItem('favs', JSON.stringify(f)); } catch (x) {}
    paint();
  });
  paint();
})();

/* ===== Bộ lọc thông minh (lọc ngay trên trình duyệt) + đồng hồ + chế độ xem ===== */
(function () {
  var grid = document.getElementById('productGrid');
  var cards = grid ? [].slice.call(grid.querySelectorAll('.pcard')) : [];
  var slider = document.getElementById('priceSlider');
  var REG = { dalat: ['đà lạt','lâm đồng'], taynguyen: ['tây nguyên','đắk lắk','gia lai','kon tum','buôn ma','đắk nông'],
              mientay: ['miền tây','vĩnh long','tiền giang','cần thơ','bến tre','đồng tháp','long an','an giang','hậu giang'] };
  function money(n) { return Math.round(n).toLocaleString('vi-VN') + 'đ'; }
  function checked(sel) { return [].slice.call(document.querySelectorAll(sel + ':checked')).map(function (i) { return i.value; }); }
  var lo = 0, hi = 0;

  if (cards.length) {
    var ps = cards.map(function (c) { return parseFloat(c.dataset.price) || 0; });
    lo = Math.floor(Math.min.apply(null, ps) / 5000) * 5000;
    hi = Math.ceil(Math.max.apply(null, ps) / 5000) * 5000;
    if (hi <= lo) hi = lo + 5000;
    slider.min = lo; slider.max = hi; slider.value = hi;
    document.getElementById('priceMin').textContent = money(lo);
    document.getElementById('priceMax').textContent = money(hi);
    document.getElementById('priceVal').textContent = money(hi);
  }

  function apply() {
    if (!cards.length) return;
    var max = +slider.value, certs = checked('.cert'), regs = checked('.reg'), shown = 0;
    document.getElementById('priceVal').textContent = money(max);
    cards.forEach(function (c) {
      var ok = (parseFloat(c.dataset.price) || 0) <= max;
      if (ok && certs.length) {
        var t = c.textContent.toLowerCase();
        ok = certs.every(function (v) { return v.split('|').some(function (k) { return t.indexOf(k) > -1; }); });
      }
      if (ok && regs.length) {
        var o = (c.dataset.origin || '').toLowerCase();
        ok = regs.some(function (r) { return REG[r].some(function (k) { return o.indexOf(k) > -1; }); });
      }
      c.classList.toggle('hidden', !ok);
      if (ok) shown++;
    });
    document.getElementById('productCount').textContent = shown;
    document.getElementById('emptyFilter').classList.toggle('hidden', shown > 0);
    document.getElementById('filterBadge').classList.toggle('hidden', !(max < hi || certs.length || regs.length));
  }

  if (slider) slider.addEventListener('input', apply);
  document.querySelectorAll('.cert,.reg').forEach(function (i) { i.addEventListener('change', apply); });

  window.setMax = function (v) { if (!cards.length) return; slider.value = Math.max(lo, Math.min(hi, v)); apply(); };
  window.resetFilters = function () {
    if (cards.length) slider.value = hi;
    document.querySelectorAll('.cert,.reg').forEach(function (i) { i.checked = false; });
    apply();
  };
  window.toggleFilter = function (open) {
    document.getElementById('filterSidebar').classList.toggle('-translate-x-full', !open);
    document.getElementById('filterBackdrop').classList.toggle('hidden', !open);
  };
  window.setView = function (m) {
    if (grid) grid.classList.toggle('view-list', m === 'list');
    document.getElementById('gridBtn').className = 'p-2 rounded-lg ' + (m === 'grid' ? 'bg-moss-800 text-cream-50' : 'text-slate-500');
    document.getElementById('listBtn').className = 'p-2 rounded-lg ' + (m === 'list' ? 'bg-moss-800 text-cream-50' : 'text-slate-500');
  };

  /* Đồng hồ đếm ngược đến hết ngày */
  var fh = document.getElementById('fsH');
  if (fh) {
    (function tick() {
      var n = new Date(), end = new Date(n); end.setHours(23, 59, 59, 999);
      var d = Math.max(0, end - n), p = function (x) { return String(x).padStart(2, '0'); };
      fh.textContent = p(Math.floor(d / 3600000));
      document.getElementById('fsM').textContent = p(Math.floor(d % 3600000 / 60000));
      document.getElementById('fsS').textContent = p(Math.floor(d % 60000 / 1000));
      setTimeout(tick, 1000);
    })();
  }
})();
</script>
<jsp:include page="/common/chill-music.jsp" />
</body>
</html>
