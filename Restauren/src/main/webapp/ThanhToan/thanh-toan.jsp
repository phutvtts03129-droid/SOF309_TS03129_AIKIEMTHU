<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thanh toán - Nông Sản Xanh</title>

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
.script{font-family:'Dancing Script',cursive;font-weight:700}

.site-header{position:sticky;top:0;z-index:1030;background:var(--card);box-shadow:0 2px 16px var(--shadow);height:var(--hh)}
.hd{display:flex;align-items:center;gap:20px;height:var(--hh)}
.brand{display:flex;align-items:center;gap:10px;color:var(--g700);flex-shrink:0}
.brand i{font-size:2rem}.brand b{display:block;font-size:1.3rem;line-height:1;font-weight:800}.brand small{color:var(--muted);font-size:.72rem}
.steps{display:flex;align-items:center;gap:8px;margin:0 auto;font-size:.84rem;font-weight:600;color:var(--muted)}
.steps .s{display:flex;align-items:center;gap:8px}
.steps .n{width:28px;height:28px;border-radius:50%;display:grid;place-items:center;background:var(--line);color:var(--muted);font-weight:800;font-size:.8rem}
.steps .s.done .n{background:var(--g500);color:#fff}
.steps .s.now{color:var(--g700)}
.steps .s.now .n{background:linear-gradient(135deg,var(--g700),var(--g500));color:#fff;box-shadow:0 0 0 5px rgba(76,175,80,.22)}
.steps .bar{width:46px;height:3px;border-radius:3px;background:var(--line)}
.steps .bar.done{background:var(--g500)}
.secure{display:flex;align-items:center;gap:6px;font-size:.8rem;font-weight:700;color:var(--g700);background:var(--g100);padding:7px 14px;border-radius:50px;white-space:nowrap}
@media(max-width:767px){.steps .t,.secure span{display:none}.steps .bar{width:22px}}

.page{padding:30px 0 70px}
.ttl{font-weight:800;color:var(--head);font-size:clamp(1.6rem,3vw,2.2rem);margin-bottom:4px}
.sub{color:var(--muted);margin-bottom:24px}

.sec{background:var(--card);border:1px solid var(--line);border-radius:26px;padding:24px;margin-bottom:20px;box-shadow:0 8px 24px var(--shadow)}
.sec-h{display:flex;align-items:center;gap:12px;margin-bottom:18px}
.sec-h .no{width:36px;height:36px;border-radius:12px;background:linear-gradient(135deg,var(--g700),var(--g500));color:#fff;display:grid;place-items:center;font-weight:800;transform:rotate(-6deg);box-shadow:0 6px 14px rgba(46,125,50,.35)}
.sec-h h5{margin:0;font-weight:800;color:var(--head);font-size:1.12rem}
.sec-h small{display:block;color:var(--muted);font-weight:500;font-size:.8rem}
.lbl{font-weight:600;font-size:.86rem;margin-bottom:6px;display:block}
.inp{width:100%;border:1.5px solid var(--line);border-radius:14px;padding:11px 15px;background:var(--bg2);color:var(--text);outline:0;font:inherit;transition:border-color .2s,box-shadow .2s}
.inp:focus{border-color:var(--g500);box-shadow:0 0 0 4px rgba(76,175,80,.16);background:var(--card)}
textarea.inp{resize:vertical}

.searchbox{position:relative}
.searchbox .inp{padding-left:44px}
.searchbox>i{position:absolute;left:16px;top:50%;transform:translateY(-50%);color:var(--g700);font-size:1.05rem;pointer-events:none}
.sugg{position:absolute;left:0;right:0;top:calc(100% + 6px);z-index:600;background:var(--card);border:1px solid var(--line);border-radius:16px;box-shadow:0 18px 40px rgba(0,0,0,.25);overflow:hidden;display:none}
.sugg.show{display:block}
.sugg button{display:flex;gap:10px;align-items:flex-start;width:100%;text-align:left;border:0;background:transparent;color:var(--text);padding:11px 15px;font-size:.86rem;border-bottom:1px solid var(--line)}
.sugg button:last-child{border:0}
.sugg button:hover{background:var(--g100)}
.sugg button i{color:var(--orange);margin-top:2px}
.sugg .none{padding:14px 16px;color:var(--muted);font-size:.86rem}
.map-tools{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin:12px 0}
.btn-loc{display:inline-flex;align-items:center;gap:7px;border:2px solid var(--g700);color:var(--g700);background:transparent;border-radius:50px;padding:7px 16px;font-weight:700;font-size:.84rem;transition:.25s}
.btn-loc:hover{background:var(--g700);color:#fff}
.hint{font-size:.8rem;color:var(--muted)}
#mapCard{position:relative;border-radius:22px;overflow:hidden;border:2px solid var(--line);margin-bottom:14px}
#map{height:400px;width:100%;background:#dfeadb}
.map-badge{position:absolute;z-index:500;left:12px;top:12px;background:var(--card);color:var(--text);border-radius:14px;padding:8px 13px;font-size:.78rem;font-weight:700;box-shadow:0 8px 20px rgba(0,0,0,.25);display:flex;align-items:center;gap:7px}
.leaflet-container{font-family:'Be Vietnam Pro',sans-serif}
.pin{width:44px;height:44px;border-radius:50% 50% 50% 8px;transform:rotate(-45deg);display:grid;place-items:center;border:3px solid #fff;box-shadow:0 8px 18px rgba(0,0,0,.35)}
.pin span{transform:rotate(45deg);font-size:1.35rem;line-height:1}
.pin.store{background:linear-gradient(135deg,#2e7d32,#7bd35a)}
.pin.home{background:linear-gradient(135deg,#ff7a00,#ff4d00)}
.leaflet-div-icon.clean{background:transparent;border:0}
.route-info{display:none;grid-template-columns:repeat(3,1fr);gap:12px;margin-bottom:14px}
.route-info.show{display:grid}
.ri{background:var(--g100);border:1px dashed var(--g500);border-radius:18px;padding:12px 14px;text-align:center}
.ri i{font-size:1.3rem;color:var(--g700)}
.ri b{display:block;font-size:1.15rem;color:var(--head)}
.ri small{color:var(--muted);font-size:.74rem}
.warn{display:none;background:#fff4e0;color:#8a4b00;border:1px solid #ffd08a;border-radius:14px;padding:9px 14px;font-size:.84rem;margin-bottom:14px}
.warn.show{display:block}

.pay-opt{position:relative;display:block;margin-bottom:12px;cursor:pointer}
.pay-opt input{position:absolute;opacity:0}
.pay-card{display:flex;align-items:center;gap:14px;border:2px solid var(--line);border-radius:18px;padding:14px 16px;transition:.25s;background:var(--card)}
.pay-card .ic{width:50px;height:50px;border-radius:15px;display:grid;place-items:center;font-size:1.5rem;color:#fff;flex-shrink:0}
.pay-card .ic.cod{background:linear-gradient(135deg,#ff9a1f,#ff6a00)}
.pay-card .ic.bank{background:linear-gradient(135deg,#1976d2,#42a5f5)}
.pay-card b{display:block}.pay-card small{color:var(--muted)}
.pay-card .tick{margin-left:auto;font-size:1.4rem;color:var(--line);transition:.25s}
.pay-opt input:checked+.pay-card{border-color:var(--g500);background:var(--g50);box-shadow:0 8px 22px rgba(76,175,80,.22)}
[data-theme="dark"] .pay-opt input:checked+.pay-card{background:rgba(53,201,160,.08)}
.pay-opt input:checked+.pay-card .tick{color:var(--g500)}
.bank-box{display:none;border:2px dashed #42a5f5;border-radius:18px;padding:16px;margin:-2px 0 12px;background:rgba(66,165,245,.07)}
.bank-box.show{display:block}
.bank-grid{display:grid;grid-template-columns:150px 1fr;gap:16px;align-items:center}
.bank-grid img{width:150px;height:150px;border-radius:14px;border:3px solid #fff;box-shadow:0 8px 20px rgba(0,0,0,.2);background:#fff;object-fit:contain}
.bank-row{display:flex;justify-content:space-between;gap:10px;padding:6px 0;border-bottom:1px dashed var(--line);font-size:.88rem}
.bank-row:last-child{border:0}
.bank-row span{color:var(--muted)}
.bank-note{font-size:.84rem;color:var(--muted);margin:0}

.sum{position:sticky;top:calc(var(--hh) + 20px)}
.sum-card{background:var(--card);border:1px solid var(--line);border-radius:28px;overflow:hidden;box-shadow:0 14px 34px var(--shadow)}
.sum-top{padding:18px 22px;color:#fff;background:linear-gradient(120deg,#1b6b34,#43a047 70%,#7bd35a);display:flex;align-items:center;justify-content:space-between}
.sum-top h5{margin:0;font-weight:800}
.sum-top span{background:rgba(255,255,255,.25);padding:3px 12px;border-radius:50px;font-size:.78rem;font-weight:700}
.sum-body{padding:20px 22px 22px}
.item{display:flex;gap:14px;align-items:center;padding-bottom:16px;border-bottom:1px dashed var(--line)}
.item .im{width:84px;height:84px;border-radius:20px;flex-shrink:0;overflow:hidden;border:3px solid #fff;box-shadow:0 8px 18px rgba(0,0,0,.2);background:linear-gradient(160deg,var(--g100),#d4efc9);display:grid;place-items:center;font-size:2rem}
.item .im img{width:100%;height:100%;object-fit:cover}
.item h6{font-weight:700;margin:0 0 3px}
.item small{color:var(--muted)}
.qty{display:inline-flex;align-items:center;border:1.5px solid var(--line);border-radius:50px;overflow:hidden;margin-top:6px}
.qty button{width:32px;height:32px;border:0;background:var(--bg2);color:var(--text);font-weight:700}
.qty button:hover{background:var(--g700);color:#fff}
.qty b{min-width:36px;text-align:center;font-size:.9rem}
.rows{margin:16px 0}
.rw{display:flex;justify-content:space-between;padding:6px 0;font-size:.92rem}
.rw span:first-child{color:var(--muted)}
.rw .free{color:var(--g700);font-weight:700}
.rw.tot{border-top:2px solid var(--line);margin-top:6px;padding-top:14px;align-items:baseline}
.rw.tot span:first-child{color:var(--text);font-weight:800;font-size:1.05rem}
.rw.tot b{font-size:1.7rem;color:var(--red);font-weight:800}
.dlv{display:flex;gap:10px;background:var(--g100);border-radius:16px;padding:11px 14px;font-size:.84rem;margin-bottom:16px}
.dlv i{color:var(--g700);font-size:1.15rem;margin-top:1px}
.dlv b{display:block;font-size:.8rem;color:var(--g700)}
.dlv span{color:var(--text);overflow-wrap:anywhere}
.btn-order{width:100%;border:0;border-radius:50px;padding:15px;font-weight:800;font-size:1.08rem;color:#fff;background:linear-gradient(90deg,#ff8a00,#ff5e00);box-shadow:0 12px 26px rgba(255,106,0,.42);transition:.3s}
.btn-order:hover:not(:disabled){transform:translateY(-3px);box-shadow:0 16px 32px rgba(255,106,0,.52)}
.btn-order:disabled{opacity:.7;cursor:wait}
.assure{display:flex;justify-content:space-around;margin-top:16px;font-size:.74rem;color:var(--muted);text-align:center}
.assure i{display:block;font-size:1.3rem;color:var(--g700);margin-bottom:2px}

.ok-card{background:var(--card);border:1px solid var(--line);border-radius:30px;padding:38px 28px;text-align:center;box-shadow:0 14px 34px var(--shadow)}
.ok-ring{width:104px;height:104px;border-radius:50%;margin:0 auto 18px;display:grid;place-items:center;color:#fff;font-size:3.2rem;background:linear-gradient(135deg,#2e7d32,#7bd35a);box-shadow:0 0 0 10px rgba(76,175,80,.18),0 14px 30px rgba(46,125,50,.4)}
.ok-card h2{font-weight:800;color:var(--head)}
.ma{display:inline-block;margin:8px 0 22px;padding:8px 22px;border-radius:50px;background:#fff4e0;color:var(--red);font-weight:800;font-size:1.2rem;border:2px dashed #ffb74d}
.track{display:flex;justify-content:center;gap:0;margin:6px auto 26px;max-width:560px;flex-wrap:wrap}
.track .st{flex:1;min-width:110px;text-align:center;position:relative;font-size:.78rem;font-weight:600;color:var(--muted)}
.track .st i{display:grid;place-items:center;width:44px;height:44px;margin:0 auto 6px;border-radius:50%;background:var(--line);font-size:1.15rem;position:relative;z-index:1}
.track .st::after{content:"";position:absolute;top:21px;left:calc(50% + 24px);width:calc(100% - 48px);height:3px;background:var(--line)}
.track .st:last-child::after{display:none}
.track .st.on{color:var(--g700)}
.track .st.on i{background:linear-gradient(135deg,var(--g700),var(--g500));color:#fff;box-shadow:0 0 0 6px rgba(76,175,80,.2)}
.btn-main{display:inline-flex;align-items:center;gap:8px;border-radius:50px;padding:12px 28px;font-weight:700;color:#fff;background:linear-gradient(90deg,var(--g700),var(--g500));box-shadow:0 10px 22px rgba(46,125,50,.35)}
.btn-line{display:inline-flex;align-items:center;gap:8px;border-radius:50px;padding:10px 26px;font-weight:700;color:var(--g700);border:2px solid var(--g700)}
.err{background:#fff1f0;color:#b71c1c;border:1px solid #ff9d94;border-radius:16px;padding:12px 16px;margin-bottom:18px;display:flex;gap:10px;align-items:center}
.toast-mini{position:fixed;left:50%;bottom:30px;transform:translate(-50%,120px);background:var(--g900);color:#fff;padding:12px 24px;border-radius:50px;z-index:2200;transition:.4s;box-shadow:0 10px 30px rgba(0,0,0,.3);max-width:92vw;text-align:center}
.toast-mini.show{transform:translate(-50%,0)}
</style>
</head>
<body>

<header class="site-header">
  <div class="container hd">
    <a href="${ctx}/trang-chu" class="brand"><i class="bi bi-flower3"></i><span><b>Nông Sản Xanh</b><small>Tươi ngon từ thiên nhiên</small></span></a>
    <div class="steps" aria-label="Các bước đặt hàng">
      <div class="s done"><span class="n"><i class="bi bi-check-lg"></i></span><span class="t">Chọn sản phẩm</span></div>
      <span class="bar done"></span>
      <div class="s ${not empty successMsg ? 'done' : 'now'}"><span class="n">${not empty successMsg ? '<i class="bi bi-check-lg"></i>' : '2'}</span><span class="t">Thanh toán</span></div>
      <span class="bar ${not empty successMsg ? 'done' : ''}"></span>
      <div class="s ${not empty successMsg ? 'now' : ''}"><span class="n">3</span><span class="t">Hoàn tất</span></div>
    </div>
    <div class="secure"><i class="bi bi-shield-lock-fill"></i><span>Thanh toán an toàn</span></div>
  </div>
</header>

<main class="page">
<div class="container">

  <c:if test="${not empty errorMsg}">
    <div class="err"><i class="bi bi-exclamation-triangle-fill fs-4"></i><div><c:out value="${errorMsg}"/></div></div>
  </c:if>

  <div class="row g-4">
    <div class="col-lg-7 col-xl-8">

      <c:if test="${not empty successMsg}">
        <div class="ok-card">
          <div class="ok-ring"><i class="bi bi-check-lg"></i></div>
          <h2>Đặt hàng thành công!</h2>
          <p class="text-muted mb-1"><c:out value="${successMsg}"/></p>
          <div class="ma">Mã đơn hàng #<c:out value="${maDon}"/></div>

          <div class="track">
            <div class="st on"><i class="bi bi-hourglass-split"></i>Chờ xác nhận</div>
            <div class="st"><i class="bi bi-box-seam"></i>Chuẩn bị hàng</div>
            <div class="st"><i class="bi bi-bicycle"></i>Đang giao</div>
            <div class="st"><i class="bi bi-house-heart"></i>Đã giao</div>
          </div>

          <p class="text-muted small mb-4">Nhân viên sẽ xác nhận đơn của bạn trong ít phút. Bạn có thể xem trạng thái đơn bất cứ lúc nào.</p>
          <div class="d-flex justify-content-center gap-2 flex-wrap">
            <a href="${ctx}/don-hang-cua-toi" class="btn-main"><i class="bi bi-bag-check"></i> Xem đơn hàng của tôi</a>
            <a href="${ctx}/trang-chu" class="btn-line"><i class="bi bi-house"></i> Về trang chủ</a>
          </div>
        </div>
      </c:if>

      <c:if test="${empty isSuccess}">
      <form action="${ctx}/thanh-toan" method="POST" id="formThanhToan" novalidate>
        <input type="hidden" name="spId" value="${mon.spId}">
        <input type="hidden" name="comboId" value="${mon.comboId}">
        <input type="hidden" name="soLuong" id="soLuongHidden" value="${soLuong != null ? soLuong : 1}">
        <input type="hidden" name="viDo" id="viDo">
        <input type="hidden" name="kinhDo" id="kinhDo">
        <input type="hidden" name="khoangCachKm" id="khoangCachKm">
        <input type="hidden" name="thoiGianPhut" id="thoiGianPhut">

        <h1 class="ttl">Xác nhận thanh toán</h1>
        <p class="sub">Điền thông tin, chọn địa điểm giao hàng trên bản đồ và hoàn tất đơn hàng.</p>

        <section class="sec">
          <div class="sec-h"><span class="no">1</span><div><h5>Thông tin người nhận</h5><small>Để shipper liên hệ khi giao hàng</small></div></div>
          <div class="row g-3">
            <div class="col-sm-6">
              <label class="lbl" for="tenNhan">Họ và tên</label>
              <input type="text" class="inp" id="tenNhan" name="tenNhan" required maxlength="80" autocomplete="name"
                     value="<c:out value='${sessionScope.currentUser != null ? sessionScope.currentUser.fullname : ""}'/>" placeholder="Nguyễn Văn A">
            </div>
            <div class="col-sm-6">
              <label class="lbl" for="sdt">Số điện thoại</label>
              <input type="tel" class="inp" id="sdt" name="sdt" required inputmode="numeric" maxlength="10" pattern="[0-9]{10}" autocomplete="tel" placeholder="0912345678">
            </div>
            <div class="col-12">
              <label class="lbl" for="ghiChu">Ghi chú đơn hàng (tuỳ chọn)</label>
              <textarea class="inp" id="ghiChu" name="ghiChu" rows="2" placeholder="Lời nhắn cho shipper hoặc dặn dò khi giao..."></textarea>
            </div>
          </div>
        </section>

        <section class="sec">
          <div class="sec-h"><span class="no">2</span><div><h5>Địa chỉ giao hàng</h5><small>Chọn trên bản đồ để xem đường đi từ cửa hàng đến nhà bạn</small></div></div>

          <div class="searchbox">
            <i class="bi bi-search"></i>
            <input type="text" class="inp" id="timDiaChi" autocomplete="off" placeholder="Tìm địa chỉ: số nhà, đường, phường, quận...">
            <div class="sugg" id="sugg"></div>
          </div>

          <div class="map-tools">
            <button type="button" class="btn-loc" id="btnGps"><i class="bi bi-crosshair"></i> Dùng vị trí hiện tại</button>
            <span class="hint"><i class="bi bi-hand-index"></i> Hoặc bấm lên bản đồ / kéo ghim <b>🏠</b> để chọn chính xác.</span>
          </div>

          <div id="mapCard">
            <div class="map-badge"><i class="bi bi-geo-alt-fill text-danger"></i> <span id="mapState">Chưa chọn địa điểm</span></div>
            <div id="map" aria-label="Bản đồ chọn địa điểm giao hàng"></div>
          </div>

          <div class="warn" id="warnFar"><i class="bi bi-exclamation-circle me-1"></i> Địa điểm này khá xa cửa hàng, thời gian giao có thể lâu hơn dự kiến.</div>

          <div class="route-info" id="routeInfo">
            <div class="ri"><i class="bi bi-signpost-split"></i><b id="riKm">-</b><small>Khoảng cách</small></div>
            <div class="ri"><i class="bi bi-clock-history"></i><b id="riMin">-</b><small>Thời gian di chuyển</small></div>
            <div class="ri"><i class="bi bi-bicycle"></i><b>Xe máy</b><small>Phương tiện giao</small></div>
          </div>

          <label class="lbl" for="diaChi">Địa chỉ giao hàng đầy đủ</label>
          <input type="text" class="inp" id="diaChi" name="diaChi" required maxlength="255"
                 placeholder="Tự điền khi bạn chọn trên bản đồ. Bạn có thể thêm số nhà, tầng, căn hộ...">
        </section>

        <section class="sec">
          <div class="sec-h"><span class="no">3</span><div><h5>Phương thức thanh toán</h5><small>Chọn cách thanh toán phù hợp với bạn</small></div></div>

          <label class="pay-opt">
            <input type="radio" name="phuongThuc" id="cod" value="COD" checked>
            <span class="pay-card"><span class="ic cod"><i class="bi bi-cash-coin"></i></span>
              <span><b>Thanh toán khi nhận hàng (COD)</b><small>Kiểm tra hàng rồi trả tiền mặt cho shipper</small></span>
              <i class="bi bi-check-circle-fill tick"></i></span>
          </label>

          <label class="pay-opt">
            <input type="radio" name="phuongThuc" id="banking" value="BANKING">
            <span class="pay-card"><span class="ic bank"><i class="bi bi-qr-code-scan"></i></span>
              <span><b>Chuyển khoản ngân hàng / Quét mã QR SePay</b><small>Thanh toán trước bằng ứng dụng ngân hàng, Loa thu ngân đọc tự động</small></span>
              <i class="bi bi-check-circle-fill tick"></i></span>
          </label>

          <div class="bank-box" id="bankBox">
            <div class="bank-grid">
              <img id="qrImg" alt="Mã QR chuyển khoản SePay" style="display:none">
              <div>
                <div class="bank-row"><span>Ngân hàng</span><b id="bkName">-</b></div>
                <div class="bank-row"><span>Số tài khoản</span><b id="bkAcc">-</b></div>
                <div class="bank-row"><span>Chủ tài khoản</span><b id="bkOwner">-</b></div>
                <div class="bank-row"><span>Số tiền</span><b class="text-danger" id="bkAmt">-</b></div>
                <div class="bank-row"><span>Nội dung CK</span><b id="bkNote" style="color:#d9534f;">-</b></div>
              </div>
            </div>
            <p class="bank-note mt-2" id="bkMsg"></p>
          </div>

          <div class="mt-4 p-3 border rounded-3 bg-light">
            <div class="form-check form-switch">
              <input class="form-check-input" type="checkbox" id="xuatHoaDon" name="xuatHoaDon" value="true">
              <label class="form-check-label fw-bold text-success" for="xuatHoaDon">
                <i class="bi bi-receipt me-1"></i> Yêu cầu xuất hóa đơn cho đơn hàng này
              </label>
            </div>
          </div>

          <button class="btn-order d-lg-none mt-3" type="submit"><i class="bi bi-bag-check-fill me-2"></i>Đặt hàng ngay</button>
        </section>
      </form>
      </c:if>
    </div>

    <div class="col-lg-5 col-xl-4">
      <aside class="sum">
        <div class="sum-card">
          <div class="sum-top"><h5><i class="bi bi-receipt me-2"></i>Đơn hàng của bạn</h5><span>1 món</span></div>
          <div class="sum-body">

            <div class="item">
              <div class="im">
                <c:choose>
                  <c:when test="${not empty mon.hinh}">
                    <img src="${mon.hinh}" alt="<c:out value='${mon.ten}'/>" onerror="this.parentNode.textContent='📦'">
                  </c:when>
                  <c:otherwise><c:out value="${not empty mon.emoji ? mon.emoji : '📦'}"/></c:otherwise>
                </c:choose>
              </div>
              <div class="flex-grow-1 min-w-0">
                <h6><c:out value="${mon.ten}"/></h6>
                <small>Đơn giá <fmt:formatNumber value="${mon.gia}" type="number" groupingUsed="true"/>₫<c:if test="${not empty mon.donVi}"> / <c:out value="${mon.donVi}"/></c:if></small>
                <c:if test="${empty isSuccess}">
                  <div class="qty">
                    <button type="button" id="qMinus" aria-label="Giảm">-</button>
                    <b id="qVal">${soLuong != null ? soLuong : 1}</b>
                    <button type="button" id="qPlus" aria-label="Tăng">+</button>
                  </div>
                </c:if>
                <c:if test="${not empty isSuccess}"><div><small>Số lượng: <b>${soLuong != null ? soLuong : 1}</b></small></div></c:if>
              </div>
            </div>

            <div class="rows">
              <div class="rw"><span>Tạm tính</span><span id="sumSub"><fmt:formatNumber value="${mon.gia * (soLuong != null ? soLuong : 1)}" type="number" groupingUsed="true"/>₫</span></div>
              <div class="rw"><span>Phí vận chuyển</span><span class="free">Miễn phí</span></div>
              <div class="rw tot"><span>Tổng tiền</span><b id="sumTotal"><fmt:formatNumber value="${mon.gia * (soLuong != null ? soLuong : 1)}" type="number" groupingUsed="true"/>₫</b></div>
            </div>

            <c:if test="${empty isSuccess}">
              <div class="dlv"><i class="bi bi-geo-alt-fill"></i><div><b>Giao đến</b><span id="dlvText">Chưa chọn địa điểm giao hàng</span></div></div>
              <button class="btn-order d-none d-lg-block" type="submit" form="formThanhToan" id="btnOrder"><i class="bi bi-bag-check-fill me-2"></i>Đặt hàng ngay</button>
            </c:if>

            <div class="assure">
              <div><i class="bi bi-truck"></i>Giao nhanh<br>2 giờ nội thành</div>
              <div><i class="bi bi-arrow-repeat"></i>Đổi trả<br>trong 24 giờ</div>
              <div><i class="bi bi-patch-check"></i>Hàng sạch<br>VietGAP</div>
            </div>

            <div class="small text-muted mt-3"><i class="bi bi-info-circle me-1"></i> Kho hiện có: <strong>${mon.tonKho != Integer.MAX_VALUE ? mon.tonKho : 'Sẵn hàng'}</strong></div>
          </div>
        </div>
      </aside>
    </div>
  </div>
</div>
</main>

<div class="toast-mini" id="toast"></div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/leaflet/1.9.4/leaflet.min.js"></script>
<script>
var STORE = { lat: 10.7725, lng: 106.6980, name: 'Nông Sản Xanh' };
var BANK = { id: 'MB', name: 'MB Bank', acc: '0764558936', owner: 'VO THIEN PHUC' };

var unit   = ${mon.gia != null ? mon.gia : 0};
var maxQty = ${mon.tonKho > 0 && mon.tonKho < 100000 ? mon.tonKho : 99};
var qty    = ${soLuong != null ? soLuong : 1};
var productName = "${mon.ten != null ? mon.ten : 'Sản phẩm'}";
var currentOrderCode = 'DH' + Math.floor(10000 + Math.random() * 90000);

function $(id){ return document.getElementById(id); }
function toast(m){ var t=$('toast'); t.textContent=m; t.classList.add('show'); clearTimeout(window._tt); window._tt=setTimeout(function(){ t.classList.remove('show'); },2600); }
function money(n){ return Math.round(n).toLocaleString('vi-VN')+'\u20AB'; }

function renderTotals(){
  var total = qty * unit;
  if($('sumSub')) $('sumSub').textContent = money(total);
  if($('sumTotal')) $('sumTotal').textContent = money(total);
  if($('qVal')) $('qVal').textContent = qty;
  if($('soLuongHidden')) $('soLuongHidden').value = qty;
  if($('bkAmt')) $('bkAmt').textContent = money(total);
  renderBank();
}

if($('qMinus')){
  $('qMinus').addEventListener('click', function(){ if(qty > 1){ qty--; renderTotals(); } });
  $('qPlus').addEventListener('click', function(){ if(qty < maxQty){ qty++; renderTotals(); } else toast('Đã đạt số lượng tối đa trong kho'); });
}

function renderBank(){
  if(!$('bankBox')) return;
  var amt = Math.round(qty * unit);
  var note = currentOrderCode + ' - Mua ' + qty + ' ' + productName + ' - ' + amt + 'd';
  $('bkNote').textContent = note;
  
  if(BANK.acc){
    $('bkName').textContent = BANK.name || BANK.id; 
    $('bkAcc').textContent = BANK.acc; 
    $('bkOwner').textContent = BANK.owner || '-';
    $('bkMsg').textContent = 'Quét mã QR bằng ứng dụng ngân hàng. Hệ thống SePay sẽ ghi nhận tự động.';
    
    var img = $('qrImg');
    if(BANK.id){
      img.src = 'https://qr.sepay.vn/img?bank=' + encodeURIComponent(BANK.id) + '&acc=' + encodeURIComponent(BANK.acc) + '&template=compact&amount=' + amt + '&des=' + encodeURIComponent(note);
      img.style.display = ''; 
      img.onerror = function(){ img.style.display = 'none'; };
    }
  }
}

document.querySelectorAll('input[name=phuongThuc]').forEach(function(r){
    r.addEventListener('change', function(){
        let isBanking = $('banking').checked;
        if($('bankBox')) $('bankBox').classList.toggle('show', isBanking);
        
        if (isBanking) {
            startCheckingPaymentStatus();
        } else {
            if (paymentCheckInterval) clearInterval(paymentCheckInterval);
        }
    });
});

let paymentCheckInterval = null;
function startCheckingPaymentStatus() {
    if (paymentCheckInterval) clearInterval(paymentCheckInterval);

    paymentCheckInterval = setInterval(function() {
        fetch('${ctx}/api/check-payment?orderCode=' + currentOrderCode)
            .then(response => response.json())
            .then(data => {
                if (data.status === 'SUCCESS') {
                    clearInterval(paymentCheckInterval);
                    toast('Thanh toán thành công! Đang chuyển hướng...');
                    setTimeout(function() {
                        window.location.href = '${ctx}/don-hang-cua-toi';
                    }, 1500);
                }
            })
            .catch(error => console.log('Đang chờ giao dịch...'));
    }, 3000);
}

renderTotals();

if($('map')){
  var map, homeMk=null, routeLayers=[], loc=null, ctrl=null, searchT=null, searchCtrl=null;

  function pin(cls,emoji){
    return L.divIcon({className:'clean',html:'<div class="pin '+cls+'"><span>'+emoji+'</span></div>',iconSize:[44,44],iconAnchor:[22,50]});
  }
  map=L.map('map',{zoomControl:false}).setView([STORE.lat,STORE.lng],13);
  L.control.zoom({position:'bottomright'}).addTo(map);

  L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png', {
      maxZoom: 19,
      attribution: '&copy; OpenStreetMap'
  }).addTo(map);
  L.marker([STORE.lat,STORE.lng],{icon:pin('store','🏪'),zIndexOffset:500}).addTo(map);
  setTimeout(function(){ map.invalidateSize(); },300);

  map.on('click',function(e){ setLocation(e.latlng.lat,e.latlng.lng,true); });

  function setState(t){ $('mapState').textContent=t; }

  function setLocation(lat,lng,reverse){
    loc={lat:lat,lng:lng};
    $('viDo').value=lat.toFixed(6); $('kinhDo').value=lng.toFixed(6);
    if(!homeMk){
      homeMk=L.marker([lat,lng],{icon:pin('home','🏠'),draggable:true,zIndexOffset:800}).addTo(map);
      homeMk.on('dragend',function(){ var p=homeMk.getLatLng(); setLocation(p.lat,p.lng,true); });
    } else homeMk.setLatLng([lat,lng]);
    setState('Đang tìm đường...');
    if(reverse) reverseGeocode(lat,lng);
    drawRoute();
  }

  $('timDiaChi').addEventListener('input',function(){
    clearTimeout(searchT);
    var q=this.value.trim();
    if(q.length<3){ $('sugg').classList.remove('show'); return; }
    searchT=setTimeout(function(){ search(q); },550);
  });
  document.addEventListener('click',function(e){ if(!e.target.closest('.searchbox')) $('sugg').classList.remove('show'); });

  function search(q){
    if(searchCtrl) searchCtrl.abort(); searchCtrl=new AbortController();
    var url='https://nominatim.openstreetmap.org/search?format=jsonv2&limit=6&countrycodes=vn&accept-language=vi&q='+encodeURIComponent(q);
    fetch(url,{signal:searchCtrl.signal}).then(function(r){ return r.json(); }).then(function(list){
      var box=$('sugg');
      if(!list.length){ box.innerHTML='<div class="none">Không tìm thấy địa điểm.</div>'; box.classList.add('show'); return; }
      box.innerHTML='';
      list.forEach(function(it){
        var b=document.createElement('button'); b.type='button';
        b.innerHTML='<i class="bi bi-geo-alt-fill"></i><span></span>';
        b.lastChild.textContent=it.display_name;
        b.addEventListener('click',function(){
          $('diaChi').value=it.display_name; $('timDiaChi').value='';
          box.classList.remove('show');
          setLocation(parseFloat(it.lat),parseFloat(it.lon),false);
        });
        box.appendChild(b);
      });
      box.classList.add('show');
    }).catch(function(e){});
  }

  function reverseGeocode(lat,lng){
    fetch('https://nominatim.openstreetmap.org/reverse?format=jsonv2&accept-language=vi&lat='+lat+'&lon='+lng)
      .then(function(r){ return r.json(); })
      .then(function(d){ if(d && d.display_name) $('diaChi').value=d.display_name; })
      .catch(function(){});
  }

  $('btnGps').addEventListener('click',function(){
    if(!navigator.geolocation){ toast('Trình duyệt không hỗ trợ GPS'); return; }
    toast('Đang lấy vị trí của bạn...');
    navigator.geolocation.getCurrentPosition(function(p){
      setLocation(p.coords.latitude,p.coords.longitude,true);
    },function(){ toast('Không thể lấy vị trí.'); },{enableHighAccuracy:true,timeout:12000});
  });

  function clearRoute(){
    routeLayers.forEach(function(l){ map.removeLayer(l); }); routeLayers=[];
  }
  function drawRoute(){
    if(ctrl) ctrl.abort(); ctrl=new AbortController();
    var url='https://router.project-osrm.org/route/v1/driving/'+STORE.lng+','+STORE.lat+';'+loc.lng+','+loc.lat+'?overview=full&geometries=geojson';
    fetch(url,{signal:ctrl.signal}).then(function(r){ return r.json(); }).then(function(d){
      if(d.code!=='Ok' || !d.routes.length) throw new Error('no route');
      var rt=d.routes[0];
      showRoute(rt.geometry.coordinates.map(function(c){ return [c[1],c[0]]; }), rt.distance/1000, rt.duration/60);
    }).catch(function(e){});
  }

  function showRoute(coords,km,min){
    clearRoute();
    routeLayers.push(L.polyline(coords,{color:'#2e7d32',weight:6,opacity:.95}).addTo(map));
    map.fitBounds(L.latLngBounds(coords),{padding:[50,50]});
    $('riKm').textContent=km.toFixed(1)+' km'; $('riMin').textContent=Math.max(1,Math.round(min))+' phút';
    $('routeInfo').classList.add('show');
    $('khoangCachKm').value=km.toFixed(1); $('thoiGianPhut').value=Math.max(1,Math.round(min));
    $('dlvText').textContent=($('diaChi').value||'Đã chọn trên bản đồ');
  }

  $('formThanhToan').addEventListener('submit',function(e){
    var name=$('tenNhan').value.trim(), phone=$('sdt').value.trim();
    if(!name){ e.preventDefault(); toast('Vui lòng nhập họ tên'); $('tenNhan').focus(); return; }
    if(!/^[0-9]{10}$/.test(phone)){ e.preventDefault(); toast('Số điện thoại phải gồm 10 chữ số'); $('sdt').focus(); return; }
    if(!loc){ e.preventDefault(); toast('Vui lòng chọn địa điểm giao hàng trên bản đồ'); return; }
  });
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>