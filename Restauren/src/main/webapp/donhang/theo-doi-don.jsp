<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Theo dõi đơn <c:out value="${dh.maDon}"/> - Nông Sản Xanh</title>

<script>
(function(){try{var t=localStorage.getItem('theme');if(t){document.documentElement.setAttribute('data-theme',t);document.documentElement.setAttribute('data-bs-theme',t);}}catch(e){}})();
</script>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&family=Dancing+Script:wght@600;700&display=swap" rel="stylesheet">

<style>
:root{
  --g900:#14532d;--g800:#1b6b34;--g700:#2e7d32;--g500:#4caf50;--g100:#e8f5e9;--g50:#f4faf0;
  --orange:#ff7a00;--red:#e53935;--bg:#fbfdf6;--bg2:#f0f7ec;--card:#fff;--text:#1f2d24;--muted:#66756b;
  --line:#e0ecdc;--head:#14532d;--shadow:rgba(20,83,45,.13);--hh:70px;
}
[data-theme="dark"]{
  --bg:#040b18;--bg2:#071428;--card:#0b1930;--text:#e8f1ff;--muted:#9db3cf;--line:rgba(110,170,255,.2);
  --head:#9fe0ff;--g700:#35c9a0;--g100:rgba(53,201,160,.14);--g50:#0f1c16;--shadow:rgba(0,0,0,.55);
}
body{font-family:'Be Vietnam Pro',sans-serif;color:var(--text);background:var(--bg);overflow-x:hidden;transition:background .4s,color .4s}
[data-theme="dark"] body{background:radial-gradient(1100px 650px at 90% -10%,#0d2a52 0,transparent 60%),radial-gradient(800px 500px at 0 35%,#2a0f1c 0,transparent 55%),#040b18}
a{text-decoration:none}

/* header */
.site-header{position:sticky;top:0;z-index:1030;background:var(--card);box-shadow:0 2px 16px var(--shadow);height:var(--hh)}
.hd{display:flex;align-items:center;gap:16px;height:var(--hh)}
.brand{display:flex;align-items:center;gap:10px;color:var(--g700)}
.brand i{font-size:2rem}.brand b{display:block;font-size:1.3rem;line-height:1;font-weight:800}.brand small{color:var(--muted);font-size:.72rem}
.hd-r{margin-left:auto;display:flex;gap:10px;align-items:center}
.btn-line{display:inline-flex;align-items:center;gap:7px;border:2px solid var(--g700);color:var(--g700);border-radius:50px;padding:7px 16px;font-weight:700;font-size:.86rem;transition:.25s;white-space:nowrap}
.btn-line:hover{background:var(--g700);color:#fff}
@media(max-width:575px){.btn-line span{display:none}}

.page{padding:26px 0 60px}
.top{display:flex;flex-wrap:wrap;align-items:center;gap:10px 16px;margin-bottom:20px}
.top h1{font-size:clamp(1.4rem,2.6vw,2rem);font-weight:800;color:var(--head);margin:0}
.top .ma{color:var(--g700)}
.chip-st{display:inline-flex;align-items:center;gap:7px;padding:7px 16px;border-radius:50px;font-weight:700;font-size:.86rem}
.chip-st.wait{background:#fdecd6;color:#b45b08}.chip-st.prep{background:#e3f0ff;color:#0d5cb0}
.chip-st.go{background:#d8efe3;color:#0f4a3c}.chip-st.done{background:#c8f2cf;color:#0b5d1e}
.chip-st.cancel{background:#fbe1de;color:#c8453a}.chip-st.proc{background:#d8efe3;color:#0f4a3c}
.chip-st .dot{width:9px;height:9px;border-radius:50%;background:currentColor;animation:blink 1.2s infinite}
@keyframes blink{50%{opacity:.25}}

.card2{background:var(--card);border:1px solid var(--line);border-radius:26px;box-shadow:0 8px 24px var(--shadow)}
.pad{padding:22px}

/* map */
.map-wrap{position:relative;border-radius:26px;overflow:hidden;border:1px solid var(--line);box-shadow:0 14px 34px var(--shadow)}
#trackMap{height:min(64vh,560px);min-height:380px;width:100%;background:#dfeadb}
.eta{position:absolute;z-index:500;left:14px;top:14px;background:var(--card);color:var(--text);border-radius:20px;padding:10px 18px;box-shadow:0 10px 26px rgba(0,0,0,.28)}
.eta small{display:block;color:var(--muted);font-size:.72rem;font-weight:600}
.eta b{font-size:1.6rem;font-weight:800;color:var(--g700);font-variant-numeric:tabular-nums;line-height:1.1}
.follow{position:absolute;z-index:500;right:14px;top:14px;border:0;border-radius:50px;padding:9px 16px;background:var(--card);color:var(--g700);font-weight:700;font-size:.82rem;box-shadow:0 10px 26px rgba(0,0,0,.28)}
.follow.on{background:var(--g700);color:#fff}
.legend{position:absolute;z-index:500;left:14px;bottom:14px;display:flex;gap:8px;flex-wrap:wrap}
.legend span{background:var(--card);color:var(--text);border-radius:50px;padding:5px 12px;font-size:.74rem;font-weight:600;box-shadow:0 6px 16px rgba(0,0,0,.2)}
.leaflet-container{font-family:'Be Vietnam Pro',sans-serif}
.pin{width:44px;height:44px;border-radius:50% 50% 50% 8px;transform:rotate(-45deg);display:grid;place-items:center;border:3px solid #fff;box-shadow:0 8px 18px rgba(0,0,0,.35)}
.pin span{transform:rotate(45deg);font-size:1.35rem;line-height:1}
.pin.store{background:linear-gradient(135deg,#2e7d32,#7bd35a)}
.pin.home{background:linear-gradient(135deg,#ff7a00,#ff4d00)}
.moto{font-size:2.3rem;line-height:1;filter:drop-shadow(0 6px 6px rgba(0,0,0,.45));display:block}
.moto .bk{display:inline-block;transition:transform .25s}
.moto.bob{animation:bob 1s ease-in-out infinite}
@keyframes bob{50%{transform:translateY(-5px)}}
.pulse-ring{position:absolute;left:50%;top:50%;width:60px;height:60px;margin:-30px 0 0 -30px;border-radius:50%;border:3px solid var(--orange);animation:ring 1.8s infinite;pointer-events:none}
@keyframes ring{from{transform:scale(.5);opacity:1}to{transform:scale(1.6);opacity:0}}

/* progress */
.prog{margin-top:16px;padding:18px 22px}
.prog-top{display:flex;justify-content:space-between;align-items:center;margin-bottom:12px;font-size:.88rem;flex-wrap:wrap;gap:6px}
.prog-bar{position:relative;height:12px;border-radius:12px;background:var(--line)}
.prog-fill{height:100%;border-radius:12px;background:linear-gradient(90deg,var(--g500),var(--orange));width:0;transition:width .3s linear}
.prog-bike{position:absolute;top:-17px;left:0;font-size:1.6rem;transform:translateX(-50%);transition:left .3s linear;line-height:1}
.prog-stats{display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-top:18px}
.ps{background:var(--g100);border-radius:16px;padding:10px;text-align:center}
.ps b{display:block;font-size:1.1rem;color:var(--head)}.ps small{color:var(--muted);font-size:.72rem}

/* banner phía phải */
.banner{display:flex;gap:14px;align-items:center;border-radius:24px;padding:18px 20px;color:#fff;margin-bottom:16px;box-shadow:0 14px 30px rgba(0,0,0,.18)}
.banner .ic{width:56px;height:56px;border-radius:18px;background:rgba(255,255,255,.22);display:grid;place-items:center;font-size:1.8rem;flex-shrink:0}
.banner h5{margin:0 0 3px;font-weight:800;font-size:1.08rem}
.banner p{margin:0;font-size:.84rem;opacity:.95}
.banner.wait{background:linear-gradient(120deg,#ff9a1f,#ff6a00)}
.banner.prep{background:linear-gradient(120deg,#1976d2,#42a5f5)}
.banner.go{background:linear-gradient(120deg,#1b6b34,#43a047 70%,#7bd35a)}
.banner.done{background:linear-gradient(120deg,#0b8a2c,#4cd964)}
.banner.cancel{background:linear-gradient(120deg,#c62828,#ef5350)}
.banner.proc{background:linear-gradient(120deg,#1b6b34,#43a047)}
.demo-note{font-size:.76rem;color:var(--muted);background:var(--g100);border-radius:12px;padding:7px 12px;margin-bottom:16px}

/* timeline */
.tl{list-style:none;margin:0;padding:0}
.tl li{position:relative;display:flex;gap:14px;padding-bottom:20px}
.tl li:last-child{padding-bottom:0}
.tl li::before{content:"";position:absolute;left:19px;top:42px;bottom:2px;width:3px;background:var(--line);border-radius:3px}
.tl li:last-child::before{display:none}
.tl .nd{width:40px;height:40px;border-radius:50%;background:var(--line);color:var(--muted);display:grid;place-items:center;font-size:1.1rem;flex-shrink:0;position:relative;z-index:1}
.tl h6{margin:0;font-weight:700;font-size:.92rem;color:var(--muted)}
.tl small{color:var(--muted);font-size:.78rem}
.tl li.done .nd{background:var(--g500);color:#fff}
.tl li.done::before{background:var(--g500)}
.tl li.done h6{color:var(--text)}
.tl li.now .nd{background:linear-gradient(135deg,var(--orange),#ff5e00);color:#fff;box-shadow:0 0 0 6px rgba(255,122,0,.2);animation:glow 1.6s infinite}
.tl li.now h6{color:var(--text)}
@keyframes glow{50%{box-shadow:0 0 0 10px rgba(255,122,0,0)}}

.sec-t{font-weight:800;color:var(--head);font-size:1rem;margin-bottom:14px;display:flex;align-items:center;gap:8px}
.kv{display:flex;gap:10px;padding:7px 0;font-size:.88rem;border-bottom:1px dashed var(--line)}
.kv:last-child{border:0}
.kv i{color:var(--g700);margin-top:2px}
.kv span{overflow-wrap:anywhere}
.ship{display:flex;gap:12px;align-items:center;background:var(--g100);border-radius:18px;padding:12px 14px;margin-bottom:12px}
.ship .av{width:46px;height:46px;border-radius:50%;background:#fff;display:grid;place-items:center;font-size:1.6rem;box-shadow:0 4px 12px rgba(0,0,0,.15)}
.ship b{display:block;font-size:.92rem}.ship small{color:var(--muted)}
.ship a{margin-left:auto;width:40px;height:40px;border-radius:50%;background:var(--g700);color:#fff;display:grid;place-items:center}
.it{display:flex;justify-content:space-between;gap:10px;padding:8px 0;font-size:.9rem;border-bottom:1px dashed var(--line)}
.it:last-child{border:0}
.total{display:flex;justify-content:space-between;align-items:baseline;margin-top:10px;padding-top:12px;border-top:2px solid var(--line)}
.total b{font-size:1.5rem;color:var(--red);font-weight:800}
.empty-map{padding:46px 24px;text-align:center}
.empty-map i{font-size:3.2rem;color:var(--muted)}

.confetti{position:fixed;top:-30px;z-index:3000;font-size:1.6rem;pointer-events:none;animation:fall 2.8s ease-in forwards}
@keyframes fall{to{transform:translateY(110vh) rotate(540deg);opacity:.9}}
@media(prefers-reduced-motion:reduce){.confetti{display:none}}
</style>
</head>
<body>

<header class="site-header">
  <div class="container hd">
    <a href="${ctx}/trang-chu" class="brand"><i class="bi bi-flower3"></i><span><b>Nông Sản Xanh</b><small>Tươi ngon từ thiên nhiên</small></span></a>
    <div class="hd-r">
      <a href="tel:0987654321" class="btn-line"><i class="bi bi-telephone"></i><span>Hotline 0987 654 321</span></a>
      <a href="${ctx}/don-hang-cua-toi" class="btn-line"><i class="bi bi-arrow-left"></i><span>Đơn hàng của tôi</span></a>
    </div>
  </div>
</header>

<main class="page">
<div class="container">

  <div class="top">
    <h1>Theo dõi đơn <span class="ma">#<c:out value="${dh.maDon}"/></span></h1>
    <span class="chip-st" id="chipSt"></span>
  </div>

  <div class="row g-4">

    <!-- ============ CỘT TRÁI: BẢN ĐỒ ============ -->
    <div class="col-lg-8">
      <c:choose>
        <c:when test="${dh.giaiDoan eq 'HUY'}">
          <div class="card2 empty-map"><i class="bi bi-x-octagon"></i><h5 class="fw-bold mt-3">Đơn hàng này đã bị hủy</h5>
            <p class="text-muted mb-3">Nếu cần hỗ trợ, bạn vui lòng liên hệ hotline 0987 654 321.</p>
            <a class="btn-line" href="${ctx}/trang-chu#san-pham"><i class="bi bi-basket"></i> Tiếp tục mua sắm</a></div>
        </c:when>
        <c:when test="${not dh.coViTri}">
          <div class="card2 empty-map"><i class="bi bi-geo-alt"></i><h5 class="fw-bold mt-3">Đơn này chưa có vị trí trên bản đồ</h5>
            <p class="text-muted mb-0">Đơn được đặt trước khi hệ thống theo dõi bản đồ hoạt động. Bạn vẫn có thể xem trạng thái và chi tiết đơn ở bên cạnh.</p></div>
        </c:when>
        <c:otherwise>
          <div class="map-wrap">
            <div class="eta" id="etaBox"><small id="etaLbl">Dự kiến</small><b id="etaVal">--:--</b></div>
            <button type="button" class="follow on" id="followBtn"><i class="bi bi-crosshair"></i> Theo xe</button>
            <div id="trackMap" aria-label="Bản đồ theo dõi xe giao hàng"></div>
            <div class="legend"><span>🏪 Cửa hàng</span><span>🛵 Shipper</span><span>🏠 Nhà bạn</span></div>
          </div>

          <div class="card2 prog">
            <div class="prog-top"><b id="progTxt">Đang tải tuyến đường...</b><span class="text-muted" id="progPct">0%</span></div>
            <div class="prog-bar"><div class="prog-fill" id="progFill"></div><span class="prog-bike" id="progBike">🛵</span></div>
            <div class="prog-stats">
              <div class="ps"><b id="stDone">-</b><small>Đã đi</small></div>
              <div class="ps"><b id="stLeft">-</b><small>Còn lại</small></div>
              <div class="ps"><b id="stArr">-</b><small>Dự kiến đến</small></div>
            </div>
          </div>
        </c:otherwise>
      </c:choose>
    </div>

    <!-- ============ CỘT PHẢI ============ -->
    <div class="col-lg-4">

      <div class="banner" id="banner"><div class="ic"><i class="bi" id="banIc"></i></div><div><h5 id="banH">-</h5><p id="banP">-</p></div></div>
      <c:if test="${demo}"><div class="demo-note"><i class="bi bi-info-circle me-1"></i> Chế độ demo: thời gian giao được rút ngắn để bạn dễ theo dõi trên bản đồ.</div></c:if>

      <div class="card2 pad mb-3">
        <div class="sec-t"><i class="bi bi-signpost-2"></i> Tiến trình đơn hàng</div>
        <ul class="tl" id="tl">
          <li><span class="nd"><i class="bi bi-bag-check"></i></span><div><h6>Đặt hàng thành công</h6><small><fmt:formatDate value="${dh.ngayDat}" pattern="HH:mm dd/MM/yyyy"/></small></div></li>
          <li><span class="nd"><i class="bi bi-person-check"></i></span><div><h6>Cửa hàng xác nhận</h6><small id="tm1"><c:choose><c:when test="${not empty dh.ngayXuLy && dh.giaiDoan ne 'HUY'}"><fmt:formatDate value="${dh.ngayXuLy}" pattern="HH:mm dd/MM/yyyy"/><c:if test="${not empty dh.tenNhanVien}"> · <c:out value="${dh.tenNhanVien}"/></c:if></c:when><c:otherwise>Đang chờ nhân viên</c:otherwise></c:choose></small></div></li>
          <li><span class="nd"><i class="bi bi-bicycle"></i></span><div><h6>Shipper đang giao hàng</h6><small id="tm2">-</small></div></li>
          <li><span class="nd"><i class="bi bi-house-heart"></i></span><div><h6>Giao hàng thành công</h6><small id="tm3">-</small></div></li>
        </ul>
      </div>

      <div class="card2 pad mb-3">
        <div class="sec-t"><i class="bi bi-geo-alt"></i> Thông tin giao hàng</div>
        <c:if test="${dh.giaiDoan eq 'CHUAN_BI' or dh.giaiDoan eq 'DANG_GIAO' or dh.giaiDoan eq 'DA_GIAO'}">
          <div class="ship"><span class="av">🛵</span><div><b>Shipper Nông Sản Xanh</b><small>Giao hàng nhanh trong ngày</small></div><a href="tel:0987654321" aria-label="Gọi cửa hàng"><i class="bi bi-telephone-fill"></i></a></div>
        </c:if>
        <div class="kv"><i class="bi bi-person-fill"></i><span><b><c:out value="${dh.tenNguoiNhan}"/></b> · <c:out value="${dh.sdt}"/></span></div>
        <div class="kv"><i class="bi bi-geo-alt-fill"></i><span><c:out value="${dh.diaChi}"/></span></div>
        <c:if test="${not empty dh.ghiChu}"><div class="kv"><i class="bi bi-chat-quote-fill"></i><span><c:out value="${dh.ghiChu}"/></span></div></c:if>
        <c:if test="${not empty dh.khoangCachKm}"><div class="kv"><i class="bi bi-signpost-split"></i><span>Quãng đường khoảng <b><fmt:formatNumber value="${dh.khoangCachKm}" maxFractionDigits="1"/> km</b></span></div></c:if>
      </div>

      <div class="card2 pad">
        <div class="sec-t"><i class="bi bi-receipt"></i> Chi tiết đơn hàng</div>
        <c:forEach var="ct" items="${dh.chiTiet}">
          <div class="it"><span><c:out value="${ct.tenSanPham}"/> <span class="text-muted">x ${ct.soLuong}</span></span><b><fmt:formatNumber value="${ct.donGia * ct.soLuong}" type="number" groupingUsed="true"/>₫</b></div>
        </c:forEach>
        <div class="it"><span class="text-muted">Phí vận chuyển</span><b class="text-success">Miễn phí</b></div>
        <div class="it"><span class="text-muted">Thanh toán</span>
          <b><c:choose><c:when test="${dh.phuongThucTt eq 'BANKING'}">Chuyển khoản</c:when><c:otherwise>Tiền mặt (COD)</c:otherwise></c:choose></b></div>
        <div class="total"><span class="fw-bold">Tổng tiền</span><b><fmt:formatNumber value="${dh.tongTien}" type="number" groupingUsed="true"/>₫</b></div>
      </div>
    </div>
  </div>
</div>
</main>

<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.js"></script>
<script>
/* =====================================================
   Dữ liệu từ server
   ===================================================== */
var CTX = '${ctx}';
var D = {
  id: ${dh.id},
  phase: '${dh.giaiDoan}',          // CHO | CHUAN_BI | DANG_GIAO | DA_GIAO | DA_XU_LY | HUY
  now: ${nowMs},                    // giờ database (ms)
  depart: ${departMs},              // lúc xe xuất phát
  arrive: ${arriveMs},              // lúc xe tới nhà
  hasLoc: ${dh.coViTri},
  store: { lat: ${storeLat}, lng: ${storeLng} },
  dest:  { lat: ${not empty dh.viDo ? dh.viDo : 0}, lng: ${not empty dh.kinhDo ? dh.kinhDo : 0} }
};
var offset = D.now - Date.now();               // lệch giữa đồng hồ server và trình duyệt
function now(){ return Date.now() + offset; }
function $(id){ return document.getElementById(id); }
function p2(n){ return String(n).padStart(2,'0'); }
function hhmm(ms){ var d=new Date(ms); return p2(d.getHours())+':'+p2(d.getMinutes()); }
function mmss(sec){ sec=Math.max(0,Math.ceil(sec)); return p2(Math.floor(sec/60))+':'+p2(sec%60); }
function clamp(v,a,b){ return Math.max(a,Math.min(b,v)); }

/* =====================================================
   Giai đoạn
   ===================================================== */
var UI = {
  CHO:      {st:'wait',   chip:'Chờ xác nhận',     ico:'bi-hourglass-split',  h:'Đang chờ cửa hàng xác nhận', p:'Nhân viên sẽ xác nhận đơn trong ít phút. Trang này tự cập nhật.', step:0},
  CHUAN_BI: {st:'prep',   chip:'Đang chuẩn bị hàng',ico:'bi-box-seam',         h:'Cửa hàng đang chuẩn bị hàng', p:'Shipper sẽ xuất phát ngay khi hàng sẵn sàng.', step:1},
  DANG_GIAO:{st:'go',     chip:'Đang giao hàng',   ico:'bi-bicycle',          h:'Shipper đang trên đường giao', p:'Bạn có thể theo dõi vị trí xe trên bản đồ.', step:2},
  DA_GIAO:  {st:'done',   chip:'Đã giao',          ico:'bi-house-heart-fill', h:'Giao hàng thành công!', p:'Cảm ơn bạn đã mua sắm tại Nông Sản Xanh.', step:3},
  DA_XU_LY: {st:'proc',   chip:'Đã xử lý',         ico:'bi-check2-circle',    h:'Đơn hàng đã được xử lý', p:'Cửa hàng đã xác nhận và đang giao đơn của bạn.', step:2},
  HUY:      {st:'cancel', chip:'Đã hủy',           ico:'bi-x-circle-fill',    h:'Đơn hàng đã bị hủy', p:'Liên hệ hotline nếu bạn cần hỗ trợ.', step:-1}
};
var shown = null;

function curPhase(){
  if(D.phase==='CHO' || D.phase==='HUY' || D.phase==='DA_XU_LY') return D.phase;
  var t=now();
  return t<D.depart ? 'CHUAN_BI' : (t<D.arrive ? 'DANG_GIAO' : 'DA_GIAO');
}
function applyPhase(ph, live){
  var u=UI[ph]; shown=ph;
  $('chipSt').className='chip-st '+u.st;
  $('chipSt').innerHTML=(ph==='DANG_GIAO'||ph==='CHO'?'<span class="dot"></span>':'')+u.chip;
  $('banner').className='banner '+u.st; $('banIc').className='bi '+u.ico; $('banH').textContent=u.h; $('banP').textContent=u.p;
  var li=$('tl').children;
  for(var i=0;i<li.length;i++){
    li[i].className = u.step<0 ? '' : (i<u.step ? 'done' : (i===u.step ? (ph==='DA_GIAO'?'done':'now') : ''));
  }
  if(D.phase!=='CHO' && D.phase!=='HUY' && D.phase!=='DA_XU_LY'){
    $('tm2').textContent = (ph==='CHUAN_BI'?'Dự kiến xuất phát ':'Xuất phát ')+hhmm(D.depart);
    $('tm3').textContent = (ph==='DA_GIAO'?'Đã tới lúc ':'Dự kiến ')+hhmm(D.arrive);
  } else if(D.phase==='CHO'){ $('tm2').textContent='Sau khi cửa hàng xác nhận'; $('tm3').textContent='-'; }
  else { $('tm2').textContent='-'; $('tm3').textContent='-'; }
  if(live && ph==='DA_GIAO') confetti();
}
function confetti(){
  var em=['\uD83C\uDF89','\u2728','\uD83E\uDD6C','\uD83C\uDF45','\uD83E\uDD55','\uD83D\uDC9A','\uD83C\uDF4B'];
  for(var i=0;i<26;i++){
    var s=document.createElement('span'); s.className='confetti'; s.textContent=em[i%em.length];
    s.style.left=(Math.random()*100)+'vw'; s.style.animationDelay=(Math.random()*.8)+'s'; s.style.fontSize=(1.2+Math.random()*1.2)+'rem';
    document.body.appendChild(s); (function(n){ setTimeout(function(){ n.remove(); },3800); })(s);
  }
}
applyPhase(curPhase(), false);

/* Đang chờ nhân viên: tự kiểm tra, khi có thay đổi thì tải lại trang để hiện bản đồ xe chạy */
if(D.phase==='CHO'){
  setInterval(function(){
    fetch(CTX+'/theo-doi-don?id='+D.id+'&format=json',{cache:'no-store'})
      .then(function(r){ return r.json(); })
      .then(function(j){ if(j.giaiDoan!=='CHO') location.reload(); })
      .catch(function(){});
  },5000);
}

/* =====================================================
   Bản đồ + xe chạy
   ===================================================== */
if(D.hasLoc && D.phase!=='HUY' && $('trackMap')){
  var map=L.map('trackMap',{zoomControl:false}).setView([D.store.lat,D.store.lng],13);
  L.control.zoom({position:'bottomright'}).addTo(map);
  var dark=document.documentElement.getAttribute('data-theme')==='dark';
  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
	    maxZoom: 19,
	    attribution: '&copy; OpenStreetMap contributors'
	}).addTo(map);
  setTimeout(function(){ map.invalidateSize(); },300);

  function pin(cls,e){ return L.divIcon({className:'clean',html:'<div class="pin '+cls+'"><span>'+e+'</span></div>',iconSize:[44,44],iconAnchor:[22,50]}); }
  L.marker([D.store.lat,D.store.lng],{icon:pin('store','\uD83C\uDFEA'),zIndexOffset:300}).addTo(map).bindTooltip('Cửa hàng Nông Sản Xanh',{direction:'top',offset:[0,-46]});
  L.marker([D.dest.lat,D.dest.lng],{icon:pin('home','\uD83C\uDFE0'),zIndexOffset:400}).addTo(map).bindTooltip('Nhà bạn',{direction:'top',offset:[0,-46]});

  var coords=null, cum=[0], total=0, routeKm=0;
  var base=null, done=null, moto=null, motoEl=null, lastIdx=0, follow=true, lastDraw=0, lastX=null;

  function hav(a,b){
    var R=6371000,t=function(x){return x*Math.PI/180;},dl=t(b[0]-a[0]),dg=t(b[1]-a[1]);
    var h=Math.sin(dl/2)*Math.sin(dl/2)+Math.cos(t(a[0]))*Math.cos(t(b[0]))*Math.sin(dg/2)*Math.sin(dg/2);
    return 2*R*Math.asin(Math.sqrt(h));
  }
  function setRoute(c,km){
    coords=c; cum=[0]; total=0;
    for(var i=1;i<c.length;i++){ total+=hav(c[i-1],c[i]); cum.push(total); }
    routeKm = km>0 ? km : total/1000;
    base=L.polyline(c,{color:'#fff',weight:11,opacity:.95}).addTo(map);
    L.polyline(c,{color:'#9bc9a0',weight:6,opacity:.95,lineCap:'round'}).addTo(map);
    done=L.polyline([c[0]],{color:'#2e7d32',weight:6,opacity:1,lineCap:'round'}).addTo(map);
    map.fitBounds(L.latLngBounds(c),{padding:[60,60]});

    moto=L.marker(c[0],{icon:L.divIcon({className:'clean',html:'<div class="moto bob" id="motoEl"><span class="bk">\uD83D\uDEF5</span></div>',iconSize:[42,42],iconAnchor:[21,21]}),zIndexOffset:900}).addTo(map);
    setTimeout(function(){ motoEl=$('motoEl'); },0);
    if(D.phase==='CHO' || D.phase==='DA_XU_LY'){ map.removeLayer(moto); moto=null; }
    start();
  }
  function fallback(){ setRoute([[D.store.lat,D.store.lng],[D.dest.lat,D.dest.lng]],0); }

  fetch('https://router.project-osrm.org/route/v1/driving/'+D.store.lng+','+D.store.lat+';'+D.dest.lng+','+D.dest.lat+'?overview=full&geometries=geojson')
    .then(function(r){ return r.json(); })
    .then(function(d){
      if(d.code!=='Ok'||!d.routes.length) throw new Error('no route');
      setRoute(d.routes[0].geometry.coordinates.map(function(c){ return [c[1],c[0]]; }), d.routes[0].distance/1000);
    }).catch(fallback);

  function pointAt(p){
    var dist=p*total, lo=0, hi=cum.length-1;
    while(lo<hi-1){ var mid=(lo+hi)>>1; if(cum[mid]<=dist) lo=mid; else hi=mid; }
    var seg=(cum[hi]-cum[lo])||1, f=clamp((dist-cum[lo])/seg,0,1), a=coords[lo], b=coords[hi];
    return {pt:[a[0]+(b[0]-a[0])*f, a[1]+(b[1]-a[1])*f], idx:lo, dx:b[1]-a[1]};
  }

  $('followBtn').addEventListener('click',function(){
    follow=!follow; this.classList.toggle('on',follow);
    if(follow && moto) map.panTo(moto.getLatLng());
  });
  map.on('dragstart',function(){ follow=false; $('followBtn').classList.remove('on'); });

  var raf=0;
  function start(){ cancelAnimationFrame(raf); raf=requestAnimationFrame(tick); }

  function tick(){
    var ph=curPhase();
    if(ph!==shown){ var wasLive=(shown!==null); applyPhase(ph, wasLive); }

    var p = ph==='DANG_GIAO' ? clamp((now()-D.depart)/(D.arrive-D.depart),0,1) : (ph==='DA_GIAO'?1:0);
    var pa=pointAt(p), t=now();

    if(moto){
      moto.setLatLng(pa.pt);
      if(motoEl){
        motoEl.classList.toggle('bob', ph!=='DANG_GIAO');
        var bk=motoEl.firstChild; if(bk && ph==='DANG_GIAO' && Math.abs(pa.dx)>1e-6) bk.style.transform = pa.dx>0 ? 'scaleX(-1)' : '';
      }
    }
    // vẽ phần đường đã đi (giới hạn tần suất để mượt)
    if(done && (t-lastDraw>250 || ph==='DA_GIAO')){
      lastDraw=t; var pts=coords.slice(0,pa.idx+1); pts.push(pa.pt); done.setLatLngs(pts);
    }
    if(follow && ph==='DANG_GIAO' && moto && !map.getBounds().pad(-0.3).contains(pa.pt)) map.panTo(pa.pt,{animate:true,duration:.6});

    // thanh tiến độ + số liệu
    var pct=Math.round(p*100);
    $('progFill').style.width=(p*100)+'%'; $('progBike').style.left=(p*100)+'%'; $('progPct').textContent=pct+'%';
    var kmDone=routeKm*p, kmLeft=Math.max(0,routeKm-kmDone);
    $('stDone').textContent=kmDone.toFixed(1)+' km'; $('stLeft').textContent=kmLeft.toFixed(1)+' km'; $('stArr').textContent=hhmm(D.arrive);

    if(ph==='CHO'){ $('etaLbl').textContent='Trạng thái'; $('etaVal').textContent='Chờ xác nhận'; $('etaVal').style.fontSize='1rem'; $('progTxt').textContent='Đang chờ cửa hàng xác nhận đơn'; $('stArr').textContent='-'; }
    else if(ph==='DA_XU_LY'){ $('etaLbl').textContent='Trạng thái'; $('etaVal').textContent='Đã xử lý'; $('etaVal').style.fontSize='1rem'; $('progTxt').textContent='Đơn đã được xử lý'; }
    else if(ph==='CHUAN_BI'){ $('etaLbl').textContent='Xe xuất phát sau'; $('etaVal').textContent=mmss((D.depart-t)/1000); $('progTxt').textContent='Cửa hàng đang chuẩn bị hàng'; }
    else if(ph==='DANG_GIAO'){ $('etaLbl').textContent='Còn khoảng'; $('etaVal').textContent=mmss((D.arrive-t)/1000); $('progTxt').textContent='Shipper đang trên đường giao hàng'; }
    else { $('etaLbl').textContent='Đã tới nơi'; $('etaVal').textContent='Hoàn tất'; $('etaVal').style.fontSize='1.2rem'; $('progTxt').textContent='Đã giao hàng thành công'; $('progFill').style.width='100%'; return; }

    if(ph==='CHO' || ph==='DA_XU_LY') return;    // trạng thái tĩnh, không cần vẽ liên tục
    raf=requestAnimationFrame(tick);
  }
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="/common/chill-music.jsp" />
</body>
</html>
