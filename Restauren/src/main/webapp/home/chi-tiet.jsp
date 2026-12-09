<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title><c:out value="${sp.ten}"/> - Nông Sản Xanh</title>

<!-- Dùng chung chế độ sáng/tối với trang chủ -->
<script>
(function(){try{var t=localStorage.getItem('theme');if(t){document.documentElement.setAttribute('data-theme',t);document.documentElement.setAttribute('data-bs-theme',t);}}catch(e){}})();
</script>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Be+Vietnam+Pro:wght@400;500;600;700;800&family=Dancing+Script:wght@600;700&display=swap" rel="stylesheet">

<style>
:root{
  --g900:#14532d;--g800:#1b6b34;--g700:#2e7d32;--g500:#4caf50;--g100:#e8f5e9;--g50:#f4faf0;
  --orange:#ff7a00;--red:#e53935;--bg:#fbfdf6;--bg2:#f0f7ec;--card:#fff;--text:#1f2d24;--muted:#66756b;
  --line:#e0ecdc;--head:#14532d;--shadow:rgba(20,83,45,.13);--hh:74px;
}
[data-theme="dark"]{
  --bg:#040b18;--bg2:#071428;--card:#0b1930;--text:#e8f1ff;--muted:#9db3cf;--line:rgba(110,170,255,.2);
  --head:#9fe0ff;--g700:#35c9a0;--g100:rgba(53,201,160,.14);--g50:#0f1c16;--shadow:rgba(0,0,0,.55);
}
*{scroll-behavior:smooth}
html{scroll-padding-top:calc(var(--hh) + 64px)}
body{font-family:'Be Vietnam Pro',sans-serif;color:var(--text);background:var(--bg);overflow-x:hidden;transition:background .4s,color .4s}
[data-theme="dark"] body{background:radial-gradient(1100px 650px at 90% -10%,#0d2a52 0,transparent 60%),radial-gradient(800px 500px at 0 35%,#2a0f1c 0,transparent 55%),#040b18}
a{text-decoration:none}
.script{font-family:'Dancing Script',cursive;font-weight:700}
.muted{color:var(--muted)}
.stars{color:#ffb300;letter-spacing:1px}

/* ---------- Header ---------- */
.site-header{position:sticky;top:0;z-index:1030;background:var(--card);box-shadow:0 2px 16px var(--shadow);height:var(--hh)}
[data-theme="dark"] .site-header{backdrop-filter:blur(12px)}
.hd{display:flex;align-items:center;gap:18px;height:var(--hh)}
.brand{display:flex;align-items:center;gap:10px;color:var(--g700);flex-shrink:0}
.brand i{font-size:2.1rem}.brand b{display:block;font-size:1.35rem;line-height:1;font-weight:800}.brand small{color:var(--muted);font-size:.74rem}
.search{display:flex;flex:1;max-width:460px;margin:0 auto;border:2px solid var(--g700);border-radius:50px;overflow:hidden;background:var(--bg2)}
.search input{flex:1;min-width:0;border:0;background:transparent;color:var(--text);padding:8px 18px;outline:0}
.search button{border:0;background:var(--g700);color:#fff;padding:0 20px}
.hd-actions{display:flex;align-items:center;gap:10px;margin-left:auto}
.btn-back{display:inline-flex;align-items:center;gap:6px;border:2px solid var(--g700);color:var(--g700);border-radius:50px;padding:7px 16px;font-weight:600;font-size:.88rem;white-space:nowrap;transition:.25s}
.btn-back:hover{background:var(--g700);color:#fff}
.icon-btn{position:relative;width:44px;height:44px;border-radius:50%;border:0;background:var(--g100);color:var(--g700);font-size:1.2rem;transition:.25s}
.icon-btn:hover{background:var(--g700);color:#fff}
.icon-btn .cnt{position:absolute;top:-4px;right:-4px;background:var(--red);color:#fff;font-size:.65rem;font-weight:700;min-width:18px;height:18px;border-radius:9px;display:grid;place-items:center;padding:0 4px}
@media(max-width:767px){.search,.btn-back span{display:none}.hd-actions{margin-left:auto}}

/* ---------- Breadcrumb ---------- */
.crumb{padding:18px 0 6px;font-size:.86rem;color:var(--muted)}
.crumb a{color:var(--g700);font-weight:600}
.crumb i{font-size:.7rem;margin:0 8px}

/* ---------- Khu sản phẩm ---------- */
.pd{padding:18px 0 56px;position:relative}
.pd::before{content:"";position:absolute;left:-8%;top:-60px;width:520px;height:520px;border-radius:50%;background:radial-gradient(circle,rgba(139,224,78,.22),transparent 68%);pointer-events:none}
.gal{position:sticky;top:calc(var(--hh) + 20px)}
.gal-stage{position:relative;padding:26px;border-radius:34px;background:radial-gradient(circle at 25% 15%,rgba(255,255,255,.75),transparent 55%),linear-gradient(160deg,var(--g100),#d4efc9);border:1px solid var(--line);overflow:hidden}
[data-theme="dark"] .gal-stage{background:linear-gradient(160deg,#16314f,#0c1e36)}
.gal-frame{position:relative;border-radius:28px;cursor:zoom-in}
.gal-frame::before{content:"";position:absolute;inset:0;border-radius:inherit;transform:translate(14px,14px) rotate(3deg);background:linear-gradient(135deg,var(--g500),var(--orange));opacity:.85;z-index:0}
.gal-frame img{position:relative;z-index:1;display:block;width:100%;aspect-ratio:1/1;object-fit:cover;border-radius:inherit;border:6px solid #fff;box-shadow:0 22px 40px rgba(0,0,0,.25);transition:transform .35s}
[data-theme="dark"] .gal-frame img{border-color:#0c1e36}
.gal-frame:hover img{transform:scale(1.03)}
.sale-badge{position:absolute;top:16px;left:16px;z-index:3;background:linear-gradient(90deg,#ff5252,#ff7a00);color:#fff;font-weight:800;font-size:.9rem;padding:7px 16px;border-radius:50px;box-shadow:0 8px 18px rgba(255,82,82,.4)}
.heart{position:absolute;top:14px;right:14px;z-index:3;width:46px;height:46px;border-radius:50%;border:0;background:#fff;color:#b5bdb7;font-size:1.25rem;box-shadow:0 8px 18px rgba(0,0,0,.18);transition:.3s}
.heart:hover{transform:scale(1.12)}
.heart.on{color:var(--red);animation:beat .45s}
@keyframes beat{40%{transform:scale(1.45)}}
.chip{position:absolute;z-index:3;background:#fff;color:#1f2d24;font-size:.76rem;font-weight:700;padding:6px 13px;border-radius:50px;box-shadow:0 10px 20px rgba(0,0,0,.2);white-space:nowrap}
.chip.a{left:14px;bottom:22px}.chip.b{right:14px;bottom:44px}
.trust{display:grid;grid-template-columns:repeat(3,1fr);gap:12px;margin-top:20px}
.trust div{background:var(--card);border:1px solid var(--line);border-radius:18px;padding:14px 8px;text-align:center;font-size:.78rem;font-weight:600;line-height:1.35}
.trust i{display:block;font-size:1.6rem;color:var(--g700);margin-bottom:4px}

/* ---------- Thông tin ---------- */
.tag-pill{display:inline-flex;align-items:center;gap:6px;background:var(--g100);color:var(--g700);font-weight:700;padding:6px 14px;border-radius:50px;font-size:.82rem}
.title{font-weight:800;font-size:clamp(1.8rem,3.2vw,2.5rem);line-height:1.18;color:var(--head);margin:12px 0 10px}
.rate-row{display:flex;flex-wrap:wrap;align-items:center;gap:6px 12px;font-size:.92rem;margin-bottom:18px}
.rate-row a{color:inherit}
.rate-row .link{color:var(--g700);font-weight:600;text-decoration:underline;text-underline-offset:3px}
.rate-row .sep{width:1px;height:16px;background:var(--line)}
.price-box{position:relative;padding:20px 24px;border-radius:24px;overflow:hidden;color:#fff;background:linear-gradient(120deg,#1b6b34,#43a047 70%,#7bd35a);box-shadow:0 16px 34px rgba(46,125,50,.35)}
.price-box::after{content:"";position:absolute;width:220px;height:220px;border-radius:50%;background:rgba(255,255,255,.12);right:-60px;top:-90px}
.pb-label{font-size:.82rem;opacity:.9;font-weight:600}
.pb-row{position:relative;z-index:1;display:flex;flex-wrap:wrap;align-items:baseline;gap:6px 14px}
.price-current{font-size:clamp(2rem,4vw,2.6rem);font-weight:800;line-height:1.1}
.pb-row .unit{opacity:.9}
.pb-row s{opacity:.75;font-size:1.05rem}
.pb-off{background:#fff;color:var(--red);font-weight:800;font-size:.82rem;padding:3px 11px;border-radius:50px}
.save{position:relative;z-index:1;margin-top:6px;font-size:.88rem;font-weight:600;color:#ffe9a8}
.desc{margin:18px 0 0;color:var(--muted);line-height:1.75}
.specs{display:grid;grid-template-columns:repeat(2,1fr);gap:12px;margin:20px 0}
.spec{display:flex;gap:12px;align-items:center;background:var(--card);border:1px solid var(--line);border-radius:18px;padding:12px 14px}
.spec .ic{width:42px;height:42px;border-radius:13px;background:var(--g100);color:var(--g700);display:grid;place-items:center;font-size:1.25rem;flex-shrink:0}
.spec small{display:block;color:var(--muted);font-size:.74rem}
.spec b{font-size:.95rem}
.stock-bar{height:6px;border-radius:6px;background:var(--line);margin-top:5px;overflow:hidden}
.stock-bar i{display:block;height:100%;border-radius:6px;background:linear-gradient(90deg,var(--g500),var(--orange))}
.promo-strip{display:flex;flex-wrap:wrap;gap:10px;margin-bottom:20px}
.promo-strip span{display:inline-flex;align-items:center;gap:7px;border:1.5px dashed var(--g500);background:var(--g100);color:var(--g700);border-radius:14px;padding:7px 13px;font-size:.82rem;font-weight:600}
.buy-card{background:var(--card);border:1px solid var(--line);border-radius:26px;padding:22px;box-shadow:0 12px 30px var(--shadow)}
.qty-row{display:flex;align-items:center;flex-wrap:wrap;gap:8px}
.qty-btn{width:44px;height:44px;border-radius:14px;border:1.5px solid var(--line);background:var(--bg2);color:var(--text);font-weight:700;font-size:1.2rem;transition:.2s}
.qty-btn:hover{background:var(--g700);color:#fff;border-color:var(--g700)}
.qty-input{width:76px;height:44px;text-align:center;border:1.5px solid var(--line);border-radius:14px;font-weight:700;background:var(--card);color:var(--text)}
.total-row{display:flex;align-items:center;justify-content:space-between;margin:18px 0;padding:14px 18px;border-radius:18px;background:var(--g50);border:1px dashed var(--g500)}
[data-theme="dark"] .total-row{background:rgba(53,201,160,.08)}
.total-row .amt{font-size:1.7rem;font-weight:800;color:var(--red)}
.btn-row{display:grid;grid-template-columns:1fr auto;gap:12px}
.btn-buy{background:linear-gradient(90deg,#ff8a00,#ff5e00);color:#fff;border:0;border-radius:50px;font-weight:800;font-size:1.1rem;padding:14px 26px;box-shadow:0 12px 24px rgba(255,106,0,.4);transition:.3s}
.btn-buy:hover{transform:translateY(-3px);box-shadow:0 16px 30px rgba(255,106,0,.5);color:#fff}
.btn-cart{display:inline-flex;align-items:center;justify-content:center;gap:8px;border:2px solid var(--g700);color:var(--g700);background:transparent;border-radius:50px;font-weight:700;padding:12px 22px;transition:.25s}
.btn-cart:hover{background:var(--g700);color:#fff}
@media(max-width:991px){.gal{position:static}}
@media(max-width:575px){.btn-row{grid-template-columns:1fr}.specs{grid-template-columns:1fr}}

/* ---------- Thanh điều hướng mục ---------- */
.subnav{position:sticky;top:var(--hh);z-index:1020;background:var(--card);border-block:1px solid var(--line)}
[data-theme="dark"] .subnav{backdrop-filter:blur(12px)}
.subnav .in{display:flex;gap:6px;overflow-x:auto;scrollbar-width:none;padding:8px 0}
.subnav .in::-webkit-scrollbar{display:none}
.subnav a{flex-shrink:0;padding:8px 20px;border-radius:50px;font-weight:600;font-size:.92rem;color:var(--text);transition:.25s}
.subnav a:hover,.subnav a.on{background:var(--g700);color:#fff}

/* ---------- Khối nội dung ---------- */
.blk{padding:60px 0 8px}
.blk-title{margin-bottom:26px}
.blk-title .script{font-size:1.6rem;color:var(--orange);display:block;line-height:1.1}
.blk-title h2{font-weight:800;color:var(--head);font-size:clamp(1.5rem,2.6vw,2rem);margin:0}
.blk-title .line{width:80px;height:5px;border-radius:5px;background:linear-gradient(90deg,var(--g700),var(--orange));margin-top:10px}
.panel{background:var(--card);border:1px solid var(--line);border-radius:26px;padding:28px;box-shadow:0 8px 24px var(--shadow)}
.long-desc{white-space:pre-line;line-height:1.85;margin:0}
.tips{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-top:20px}
.tip{background:var(--card);border:1px solid var(--line);border-radius:22px;padding:20px;box-shadow:0 8px 24px var(--shadow)}
.tip .ic{width:50px;height:50px;border-radius:16px;background:linear-gradient(135deg,var(--g700),var(--g500));color:#fff;display:grid;place-items:center;font-size:1.4rem;margin-bottom:12px;transform:rotate(-6deg)}
.tip h6{font-weight:700;margin-bottom:6px}.tip p{margin:0;color:var(--muted);font-size:.88rem;line-height:1.65}
@media(max-width:767px){.tips{grid-template-columns:1fr}}

/* ---------- Đánh giá ---------- */
.rv-wrap{display:grid;grid-template-columns:340px 1fr;gap:24px;align-items:start}
.rv-sum{position:sticky;top:calc(var(--hh) + 70px)}
.rv-score{display:flex;align-items:center;gap:16px;margin-bottom:16px}
.rv-score .big{font-size:3.6rem;font-weight:800;line-height:1;color:var(--g700)}
.rv-score small{display:block;color:var(--muted)}
.bars{display:grid;gap:8px;margin-bottom:18px}
.bar{display:grid;grid-template-columns:34px 1fr 30px;gap:8px;align-items:center;font-size:.82rem;color:var(--muted);cursor:pointer}
.bar:hover b{color:var(--g700)}
.bar .trk{height:8px;border-radius:8px;background:var(--line);overflow:hidden}
.bar .trk i{display:block;height:100%;border-radius:8px;background:linear-gradient(90deg,#ffb300,#ff7a00);transition:width .6s}
.btn-write{width:100%;border:0;border-radius:50px;padding:12px;font-weight:700;color:#fff;background:linear-gradient(90deg,var(--g700),var(--g500));box-shadow:0 10px 22px rgba(46,125,50,.35);transition:.3s}
.btn-write:hover{transform:translateY(-2px)}
.filters{display:flex;flex-wrap:wrap;gap:8px;margin-bottom:16px}
.filters button{border:1.5px solid var(--line);background:var(--card);color:var(--text);border-radius:50px;padding:7px 15px;font-size:.84rem;font-weight:600;transition:.2s}
.filters button:hover{border-color:var(--g500)}
.filters button.on{background:var(--g700);border-color:var(--g700);color:#fff}
.rv{display:flex;gap:14px;background:var(--card);border:1px solid var(--line);border-radius:22px;padding:18px;margin-bottom:14px;box-shadow:0 6px 18px var(--shadow);animation:rvIn .35s ease-out}
@keyframes rvIn{from{opacity:0;transform:translateY(10px)}}
.rv-av{width:48px;height:48px;border-radius:50%;object-fit:cover;border:3px solid var(--g500);flex-shrink:0}
.rv-main{flex:1;min-width:0}
.rv-top{display:flex;flex-wrap:wrap;align-items:center;gap:4px 10px;margin-bottom:2px}
.rv-top time{margin-left:auto;font-size:.78rem;color:var(--muted)}
.verified{font-size:.74rem;font-weight:700;color:var(--g700);background:var(--g100);padding:2px 9px;border-radius:50px}
.rv .stars{font-size:.88rem}
.rv p{margin:8px 0 10px;line-height:1.7;overflow-wrap:anywhere}
.rv-ph{display:flex;flex-wrap:wrap;gap:8px;margin-bottom:10px}
.rv-ph img{width:92px;height:92px;object-fit:cover;border-radius:14px;border:2px solid var(--line);cursor:zoom-in;transition:.25s}
.rv-ph img:hover{transform:scale(1.06) rotate(-1.5deg);border-color:var(--g500)}
.reply{background:var(--g50);border-left:4px solid var(--g500);border-radius:0 14px 14px 0;padding:10px 14px;font-size:.86rem;margin-bottom:10px}
[data-theme="dark"] .reply{background:rgba(53,201,160,.08)}
.reply b{color:var(--g700)}
.helpful{border:1.5px solid var(--line);background:transparent;color:var(--muted);border-radius:50px;padding:5px 14px;font-size:.8rem;font-weight:600;transition:.2s}
.helpful:hover,.helpful.on{border-color:var(--g500);color:var(--g700);background:var(--g100)}
.more-btn{display:block;margin:6px auto 0;border:2px solid var(--g700);background:transparent;color:var(--g700);border-radius:50px;padding:10px 30px;font-weight:700;transition:.25s}
.more-btn:hover{background:var(--g700);color:#fff}
.empty{text-align:center;color:var(--muted);padding:30px 0}

/* form viết đánh giá */
.wform{display:none;margin-bottom:18px;border:2px solid var(--g500);box-shadow:0 14px 34px var(--shadow)}
.wform.open{display:block;animation:rvIn .3s}
.star-pick{display:flex;align-items:center;gap:4px;margin-bottom:12px}
.star-pick button{border:0;background:transparent;font-size:2rem;color:#d3dbd5;line-height:1;padding:0 2px;transition:.15s}
.star-pick button.on{color:#ffb300}
.star-pick button:hover{transform:scale(1.2)}
.star-pick span{margin-left:10px;font-weight:700;color:var(--g700);font-size:.9rem}
.wform input[type=text],.wform textarea{width:100%;border:1.5px solid var(--line);border-radius:14px;padding:10px 14px;background:var(--bg2);color:var(--text);outline:0;margin-bottom:12px;font:inherit}
.wform input:focus,.wform textarea:focus{border-color:var(--g500)}
.up-row{display:flex;flex-wrap:wrap;gap:10px;align-items:center;margin-bottom:14px}
.up-add{width:84px;height:84px;border:2px dashed var(--g500);border-radius:16px;background:var(--g100);color:var(--g700);display:grid;place-items:center;font-size:.75rem;font-weight:700;cursor:pointer;text-align:center;line-height:1.3}
.up-add i{display:block;font-size:1.5rem}
.up-th{position:relative;width:84px;height:84px}
.up-th img{width:100%;height:100%;object-fit:cover;border-radius:16px;border:2px solid var(--g500)}
.up-th button{position:absolute;top:-7px;right:-7px;width:22px;height:22px;border-radius:50%;border:0;background:var(--red);color:#fff;font-size:.7rem;line-height:1}
.w-actions{display:flex;gap:10px;flex-wrap:wrap}
.btn-send{border:0;border-radius:50px;padding:11px 28px;font-weight:700;color:#fff;background:linear-gradient(90deg,#ff8a00,#ff5e00)}
.btn-cancel{border:2px solid var(--line);background:transparent;color:var(--muted);border-radius:50px;padding:9px 22px;font-weight:600}
@media(max-width:991px){.rv-wrap{grid-template-columns:1fr}.rv-sum{position:static}}
@media(max-width:575px){.rv{padding:14px}.rv-av{width:40px;height:40px}.rv-ph img{width:76px;height:76px}}

/* ---------- Sản phẩm liên quan ---------- */
.rel-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:22px}
.rel{background:var(--card);border:1px solid var(--line);border-radius:26px;overflow:hidden;box-shadow:0 10px 26px var(--shadow);display:flex;flex-direction:column;transition:.35s}
.rel:hover{transform:translateY(-8px);border-color:var(--g500);box-shadow:0 20px 40px var(--shadow)}
.rel-img{position:relative;aspect-ratio:1/1;background:linear-gradient(160deg,var(--g100),#d4efc9);overflow:hidden}
[data-theme="dark"] .rel-img{background:linear-gradient(160deg,#16314f,#0c1e36)}
.rel-img img{width:100%;height:100%;object-fit:cover;transition:.6s}
.rel:hover .rel-img img{transform:scale(1.1)}
.rel-img .off{position:absolute;top:12px;left:12px;background:linear-gradient(90deg,#ff5252,#ff7a00);color:#fff;font-size:.74rem;font-weight:800;padding:4px 12px;border-radius:50px}
.rel-body{padding:16px 18px 18px;display:flex;flex-direction:column;flex:1}
.rel-body h5{font-size:1.02rem;font-weight:700;margin:0 0 4px;color:var(--text)}
.rel-body .stars{font-size:.78rem;margin-bottom:6px}
.rel-body p{font-size:.84rem;color:var(--muted);flex:1;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;margin-bottom:10px}
.rel-price{font-size:1.3rem;font-weight:800;color:var(--red);margin-bottom:12px}
.rel-act{display:grid;grid-template-columns:1fr 1fr;gap:8px}
.rel-act a{text-align:center;border-radius:50px;font-weight:700;font-size:.82rem;padding:9px 4px;white-space:nowrap;transition:.25s}
.rel-act .d{border:2px solid var(--g700);color:var(--g700)}.rel-act .d:hover{background:var(--g700);color:#fff}
.rel-act .p{background:linear-gradient(90deg,var(--g700),var(--g500));color:#fff;border:2px solid transparent}.rel-act .p:hover{transform:translateY(-2px);color:#fff}
@media(max-width:1199px){.rel-grid{grid-template-columns:repeat(2,1fr)}}
@media(max-width:575px){.rel-grid{grid-template-columns:1fr}}

/* ---------- Footer, lightbox, toast ---------- */
footer{margin-top:70px;background:#0f3d20;color:#cfe3d2;padding:34px 0;text-align:center;font-size:.88rem}
[data-theme="dark"] footer{background:#06100a}
footer a{color:#ffd54f}
#lb{position:fixed;inset:0;z-index:4000;background:rgba(0,0,0,.86);display:none;align-items:center;justify-content:center;padding:24px;cursor:zoom-out}
#lb.show{display:flex}
#lb img{max-width:100%;max-height:100%;border-radius:18px;box-shadow:0 20px 60px rgba(0,0,0,.6)}
#lb button{position:absolute;top:18px;right:20px;width:46px;height:46px;border-radius:50%;border:0;background:rgba(255,255,255,.2);color:#fff;font-size:1.3rem}
.toast-mini{position:fixed;left:50%;bottom:30px;transform:translate(-50%,120px);background:var(--g900);color:#fff;padding:12px 24px;border-radius:50px;z-index:2200;transition:.4s;box-shadow:0 10px 30px rgba(0,0,0,.3);max-width:92vw}
.toast-mini.show{transform:translate(-50%,0)}
@media(prefers-reduced-motion:reduce){*{animation:none!important;transition:none!important;scroll-behavior:auto}}
</style>
</head>
<body>

<!-- ================= HEADER ================= -->
<header class="site-header">
  <div class="container hd">
    <a href="${ctx}/trang-chu" class="brand"><i class="bi bi-flower3"></i><span><b>Nông Sản Xanh</b><small>Tươi ngon từ thiên nhiên</small></span></a>
    <form class="search" action="${ctx}/tim-kiem" method="get">
      <input type="text" name="q" placeholder="Tìm kiếm rau củ, quả...">
      <button type="submit" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
    </form>
    <div class="hd-actions">
      <a href="${ctx}/trang-chu#san-pham" class="btn-back"><i class="bi bi-arrow-left"></i><span>Về danh sách sản phẩm</span></a>
      <button class="icon-btn" type="button" title="Giỏ hàng"><i class="bi bi-cart3"></i><span class="cnt" id="cartCount">0</span></button>
    </div>
  </div>
</header>

<div class="container">
  <nav class="crumb" aria-label="Breadcrumb">
    <a href="${ctx}/trang-chu">Trang chủ</a><i class="bi bi-chevron-right"></i>
    <a href="${ctx}/trang-chu#san-pham">Sản phẩm</a><i class="bi bi-chevron-right"></i>
    <span><c:out value="${sp.ten}"/></span>
  </nav>
</div>

<!-- ================= SẢN PHẨM ================= -->
<section class="pd" id="top">
  <div class="container position-relative">
    <div class="row g-5">

      <!-- Ảnh -->
      <div class="col-lg-6">
        <div class="gal">
          <div class="gal-stage">
            <c:if test="${sp.khuyenMai > 0}"><span class="sale-badge"><i class="bi bi-lightning-charge-fill"></i> Giảm ${sp.khuyenMai}%</span></c:if>
            <button class="heart" type="button" id="heartBtn" data-id="${sp.id}" title="Yêu thích" aria-label="Yêu thích"><i class="bi bi-heart-fill"></i></button>
            <div class="gal-frame" id="galFrame">
              <img id="mainImg" src="${sp.hinhAnh}" alt="<c:out value='${sp.ten}'/>"
                   onerror="this.src='https://placehold.co/600x600/e8f5e9/2e7d32?text=No+Image'">
            </div>
            <span class="chip a"><i class="bi bi-patch-check-fill text-success"></i> Hữu cơ</span>
            <span class="chip b"><i class="bi bi-star-fill text-warning"></i> <span id="chipAvg">4.8</span></span>
          </div>
          <div class="trust">
            <div><i class="bi bi-qr-code-scan"></i>Truy xuất nguồn gốc</div>
            <div><i class="bi bi-snow2"></i>Bảo quản lạnh</div>
            <div><i class="bi bi-arrow-repeat"></i>Đổi trả 24 giờ</div>
          </div>
        </div>
      </div>

      <!-- Thông tin -->
      <div class="col-lg-6">
        <span class="tag-pill"><i class="bi bi-patch-check-fill"></i> Nông sản sạch VietGAP</span>
        <h1 class="title" id="spName" data-name="<c:out value='${sp.ten}'/>"><c:out value="${sp.ten}"/></h1>

        <div class="rate-row">
          <a href="#danh-gia" class="stars" id="topStars"></a>
          <b id="avgTop">4.8</b>
          <a href="#danh-gia" class="link"><span id="cntTop">0</span> đánh giá</a>
          <span class="sep"></span>
          <span>Đã bán <b>${sp.daBan > 0 ? sp.daBan : 120}</b></span>
        </div>

        <div class="price-box">
          <div class="pb-label">Giá hôm nay</div>
          <div class="pb-row">
            <span class="price-current" id="unitPriceDisplay"><fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</span>
            <span class="unit">/ 1 <c:out value="${not empty sp.donViTinh ? sp.donViTinh : 'Kg'}"/></span>
            <c:if test="${sp.giaGoc != null && sp.giaGoc > sp.gia}">
              <s><fmt:formatNumber value="${sp.giaGoc}" type="number" groupingUsed="true"/>₫</s>
            </c:if>
            <c:if test="${sp.khuyenMai > 0}"><span class="pb-off">-${sp.khuyenMai}%</span></c:if>
          </div>
          <div class="save" id="saveLine" hidden></div>
        </div>

        <p class="desc"><c:out value="${not empty sp.motaNgan ? sp.motaNgan : 'Sản phẩm được trồng theo quy trình hữu cơ, thu hoạch tươi mỗi ngày.'}"/></p>

        <div class="specs">
          <div class="spec"><span class="ic"><i class="bi bi-geo-alt-fill"></i></span><div><small>Xuất xứ</small><b><c:out value="${sp.xuatXu != null ? sp.xuatXu : 'Đà Lạt'}"/></b></div></div>
          <div class="spec"><span class="ic"><i class="bi bi-box-seam-fill"></i></span><div><small>Đơn vị tính</small><b><c:out value="${not empty sp.donViTinh ? sp.donViTinh : 'Kg'}"/></b></div></div>
          <div class="spec"><span class="ic"><i class="bi bi-truck"></i></span><div><small>Giao hàng</small><b>2 giờ nội thành</b></div></div>
          <div class="spec"><span class="ic"><i class="bi bi-check2-circle"></i></span>
            <div style="flex:1"><small>Tình trạng kho</small>
              <c:choose>
                <c:when test="${sp.soLuong > 0}">
                  <b>Còn ${sp.soLuong} <c:out value="${not empty sp.donViTinh ? sp.donViTinh : 'Kg'}"/></b>
                  <div class="stock-bar"><i style="width:${sp.soLuong > 100 ? 100 : sp.soLuong}%"></i></div>
                </c:when>
                <c:otherwise><b>Còn hàng</b></c:otherwise>
              </c:choose>
            </div>
          </div>
        </div>

        <div class="promo-strip">
          <span><i class="bi bi-truck"></i> Miễn phí giao từ 199.000₫</span>
          <span><i class="bi bi-gift"></i> Mã NONGSAN10 giảm 10% đơn đầu</span>
        </div>

        <div class="buy-card">
          <form action="${ctx}/thanh-toan" method="GET">
            <input type="hidden" name="id" value="${sp.id}">
            <label class="fw-bold mb-2 d-block">Chọn số lượng (<c:out value="${not empty sp.donViTinh ? sp.donViTinh : 'Kg'}"/>)</label>
            <div class="qty-row">
              <button type="button" class="qty-btn" onclick="changeQty(-1)" aria-label="Giảm">-</button>
              <input type="number" id="soLuong" name="soLuong" class="qty-input" value="1" min="1" max="${sp.soLuong > 0 ? sp.soLuong : 99}" onchange="calculateTotal()" oninput="calculateTotal()">
              <button type="button" class="qty-btn" onclick="changeQty(1)" aria-label="Tăng">+</button>
            </div>

            <div class="total-row">
              <span class="fw-semibold">Tổng tiền thanh toán</span>
              <span class="amt" id="totalPriceDisplay"><fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</span>
            </div>

            <div class="btn-row">
              <button type="submit" class="btn-buy"><i class="bi bi-credit-card me-2"></i>Mua ngay</button>
              <button type="button" class="btn-cart" id="addCart"><i class="bi bi-cart-plus"></i> Thêm vào giỏ</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- ================= THANH ĐIỀU HƯỚNG MỤC ================= -->
<div class="subnav">
  <div class="container"><div class="in" id="subnav">
    <a href="#mo-ta" class="on">Mô tả</a>
    <a href="#danh-gia">Đánh giá (<span id="cntNav">0</span>)</a>
    <a href="#lien-quan">Sản phẩm liên quan</a>
  </div></div>
</div>

<!-- ================= MÔ TẢ ================= -->
<section class="blk" id="mo-ta">
  <div class="container">
    <div class="blk-title"><span class="script">Tìm hiểu kỹ hơn</span><h2>Mô tả chi tiết sản phẩm</h2><div class="line"></div></div>
    <div class="panel">
      <c:choose>
        <c:when test="${not empty sp.motaChiTiet}"><p class="long-desc"><c:out value="${sp.motaChiTiet}"/></p></c:when>
        <c:otherwise><p class="long-desc muted">Nông sản sạch thu hoạch trực tiếp tại vườn, đạt chuẩn an toàn thực phẩm VietGAP, không sử dụng hóa chất kích thích sinh trưởng và thuốc bảo vệ thực vật độc hại.</p></c:otherwise>
      </c:choose>
    </div>
    <div class="tips">
      <div class="tip"><div class="ic"><i class="bi bi-hand-index-thumb"></i></div><h6>Cách chọn mua</h6><p>Ưu tiên sản phẩm có màu sắc tự nhiên, bề mặt tươi, không dập nát và còn cuống hoặc lá xanh.</p></div>
      <div class="tip"><div class="ic"><i class="bi bi-thermometer-snow"></i></div><h6>Bảo quản</h6><p>Để ngăn mát tủ lạnh ở 3-5°C, bọc giấy khô hoặc túi thoáng khí. Nên dùng trong 3-5 ngày để giữ độ tươi.</p></div>
      <div class="tip"><div class="ic"><i class="bi bi-egg-fried"></i></div><h6>Gợi ý chế biến</h6><p>Rửa sạch dưới vòi nước chảy, dùng cho món luộc, xào, nấu canh hoặc ăn sống tùy loại sản phẩm.</p></div>
    </div>
  </div>
</section>

<!-- ================= ĐÁNH GIÁ ================= -->
<section class="blk" id="danh-gia">
  <div class="container">
    <div class="blk-title"><span class="script">Khách hàng nói gì</span><h2>Đánh giá sản phẩm</h2><div class="line"></div></div>

    <div class="rv-wrap">
      <aside class="panel rv-sum">
        <div class="rv-score">
          <div class="big" id="avgBig">0.0</div>
          <div><div class="stars" id="avgStars"></div><small><span id="cntBig">0</span> lượt đánh giá</small></div>
        </div>
        <div class="bars" id="bars"></div>
        <button type="button" class="btn-write" id="openForm"><i class="bi bi-pencil-square me-1"></i> Viết đánh giá của bạn</button>
      </aside>

      <div>
        <!-- Form viết đánh giá -->
        <div class="panel wform" id="wform">
          <h5 class="fw-bold mb-3">Chia sẻ trải nghiệm của bạn</h5>
          <div class="star-pick" id="starPick">
            <button type="button" data-v="1" aria-label="1 sao">&#9733;</button><button type="button" data-v="2" aria-label="2 sao">&#9733;</button><button type="button" data-v="3" aria-label="3 sao">&#9733;</button><button type="button" data-v="4" aria-label="4 sao">&#9733;</button><button type="button" data-v="5" aria-label="5 sao">&#9733;</button>
            <span id="starTxt">Chọn số sao</span>
          </div>
          <input type="text" id="wName" maxlength="40" placeholder="Tên của bạn">
          <textarea id="wText" rows="4" maxlength="800" placeholder="Sản phẩm tươi không? Đóng gói và giao hàng thế nào? (ít nhất 10 ký tự)"></textarea>
          <div class="up-row" id="upRow">
            <label class="up-add" id="upAdd"><i class="bi bi-camera-fill"></i>Thêm ảnh<input type="file" id="wFile" accept="image/*" multiple hidden></label>
          </div>
          <div class="w-actions">
            <button type="button" class="btn-send" id="wSend"><i class="bi bi-send-fill me-1"></i> Gửi đánh giá</button>
            <button type="button" class="btn-cancel" id="wCancel">Hủy</button>
          </div>
        </div>

        <div class="filters" id="filters">
          <button type="button" class="on" data-f="all">Tất cả</button>
          <button type="button" data-f="5">5 sao</button>
          <button type="button" data-f="4">4 sao</button>
          <button type="button" data-f="3">3 sao trở xuống</button>
          <button type="button" data-f="photo"><i class="bi bi-image"></i> Có hình ảnh</button>
        </div>
        <div id="rvList"></div>
        <button type="button" class="more-btn" id="rvMore" hidden>Xem thêm đánh giá</button>
      </div>
    </div>
  </div>
</section>

<!-- ================= SẢN PHẨM LIÊN QUAN ================= -->
<section class="blk" id="lien-quan">
  <div class="container">
    <div class="blk-title"><span class="script">Có thể bạn sẽ thích</span><h2>Sản phẩm liên quan</h2><div class="line"></div></div>

    <c:choose>
      <c:when test="${not empty sanPhamLienQuan}">
        <div class="rel-grid">
          <c:forEach var="r" items="${sanPhamLienQuan}">
            <article class="rel">
              <div class="rel-img">
                <c:if test="${r.khuyenMai > 0}"><span class="off">-${r.khuyenMai}%</span></c:if>
                <a href="${ctx}/chi-tiet?id=${r.id}"><img src="${r.hinhAnh}" alt="<c:out value='${r.ten}'/>" loading="lazy" onerror="this.src='https://placehold.co/400x400/e8f5e9/2e7d32?text=No+Image'"></a>
              </div>
              <div class="rel-body">
                <h5 class="text-truncate"><c:out value="${r.ten}"/></h5>
                <div class="stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i></div>
                <p><c:out value="${r.motaNgan}"/></p>
                <div class="rel-price"><fmt:formatNumber value="${r.gia}" type="number" groupingUsed="true"/>₫</div>
                <div class="rel-act">
                  <a class="d" href="${ctx}/chi-tiet?id=${r.id}"><i class="bi bi-eye"></i> Xem chi tiết</a>
                  <a class="p" href="${ctx}/thanh-toan?id=${r.id}&soLuong=1"><i class="bi bi-credit-card"></i> Thanh toán</a>
                </div>
              </div>
            </article>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div class="panel empty">
          <i class="bi bi-basket3 fs-1"></i>
          <p class="mt-2 mb-3">Chưa có sản phẩm liên quan để hiển thị.</p>
          <a href="${ctx}/trang-chu#san-pham" class="btn-back">Xem sản phẩm nổi bật</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</section>

<footer>
  <div class="container">&copy; 2026 Nông Sản Xanh. Hotline <a href="tel:0987654321">0987 654 321</a> &middot; 123 Đường Nông Nghiệp, Quận 1, TP. HCM</div>
</footer>

<div id="lb" role="dialog" aria-label="Xem ảnh"><img alt=""><button type="button" aria-label="Đóng"><i class="bi bi-x-lg"></i></button></div>
<div class="toast-mini" id="toast"></div>

<script>
/* ===== Dữ liệu từ server ===== */
var unitPrice = ${sp.gia};
var origPrice = ${sp.giaGoc != null ? sp.giaGoc : 0};
var maxStock  = ${sp.soLuong > 0 ? sp.soLuong : 999};

function $(id){ return document.getElementById(id); }
function toast(msg){
  var t=$('toast'); t.textContent=msg; t.classList.add('show');
  clearTimeout(window._tt); window._tt=setTimeout(function(){ t.classList.remove('show'); },2200);
}
window.toast = toast;                       /* khung chat AI dùng chung */
function esc(s){ return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;'); }
function money(n){ return Math.round(n).toLocaleString('vi-VN')+'\u20AB'; }

/* ===== Số lượng + tổng tiền ===== */
function changeQty(d){
  var input=$('soLuong'), next=(parseInt(input.value)||1)+d;
  if(next>=1 && next<=maxStock){ input.value=next; calculateTotal(); }
}
function calculateTotal(){
  var input=$('soLuong'), q=parseInt(input.value)||1;
  if(q<1) q=1; if(q>maxStock) q=maxStock;
  input.value=q;
  $('totalPriceDisplay').textContent=money(q*unitPrice);
}
(function(){
  if(origPrice>unitPrice){
    var s=$('saveLine'); s.hidden=false;
    s.innerHTML='<i class="bi bi-piggy-bank-fill"></i> Bạn tiết kiệm '+money(origPrice-unitPrice)+' mỗi đơn vị';
  }
})();

/* ===== Giỏ hàng (demo) + yêu thích ===== */
var cart=0;
$('addCart').addEventListener('click',function(){
  cart+=parseInt($('soLuong').value)||1; $('cartCount').textContent=cart; toast('Đã thêm sản phẩm vào giỏ hàng');
});
var favs=[]; try{ favs=JSON.parse(localStorage.getItem('favs')||'[]'); }catch(e){}
var heart=$('heartBtn');
function renderFav(){ heart.classList.toggle('on', favs.indexOf(heart.dataset.id)>-1); }
heart.addEventListener('click',function(e){
  e.stopPropagation();
  var id=heart.dataset.id, i=favs.indexOf(id);
  if(i>-1){ favs.splice(i,1); toast('Đã bỏ khỏi yêu thích'); } else { favs.push(id); toast('Đã thêm vào yêu thích'); }
  try{ localStorage.setItem('favs',JSON.stringify(favs)); }catch(e){}
  renderFav();
});
renderFav();

/* ===== Phóng to ảnh ===== */
var lb=$('lb'), lbImg=lb.querySelector('img');
function openLb(src){ lbImg.src=src; lb.classList.add('show'); }
lb.addEventListener('click',function(){ lb.classList.remove('show'); });
document.addEventListener('keydown',function(e){ if(e.key==='Escape') lb.classList.remove('show'); });
$('galFrame').addEventListener('click',function(){ openLb($('mainImg').src); });
document.addEventListener('click',function(e){
  var t=e.target.closest('[data-lb]'); if(t) openLb(t.getAttribute('data-lb'));
});
/* kính lúp nhẹ khi rê chuột */
(function(){
  var f=$('galFrame'), im=$('mainImg');
  if(!window.matchMedia('(hover:hover)').matches) return;
  f.addEventListener('mousemove',function(e){
    var r=f.getBoundingClientRect();
    im.style.transformOrigin=((e.clientX-r.left)/r.width*100)+'% '+((e.clientY-r.top)/r.height*100)+'%';
    im.style.transform='scale(1.35)';
  });
  f.addEventListener('mouseleave',function(){ im.style.transform=''; });
})();

/* =====================================================
   ĐÁNH GIÁ  (dữ liệu mẫu, lưu tạm trên trình duyệt)
   ===================================================== */
var U='https://images.unsplash.com/';
var reviews=[
 {n:'Nguyễn Thu Hà',a:47,r:5,d:'06/11/2026',buy:true,h:24,
  t:'Hàng rất tươi, đóng gói cẩn thận, giao tới vẫn còn mát lạnh. Gia đình mình đặt mỗi tuần, con nhỏ ăn rất thích.',
  p:[U+'photo-1540420773420-3366772f4999?w=500',U+'photo-1490645935967-10de6ba17061?w=500'],
  reply:'Cảm ơn chị Hà đã tin tưởng Nông Sản Xanh. Cửa hàng sẽ tiếp tục giữ chất lượng như vậy ạ!'},
 {n:'Trần Minh Quân',a:12,r:5,d:'04/11/2026',buy:true,h:17,
  t:'Giá tốt hơn siêu thị mà chất lượng nhỉnh hơn hẳn. Giao đúng giờ, shipper nhiệt tình.',
  p:[U+'photo-1610832958506-aa56368176cf?w=500']},
 {n:'Lê Lan Anh',a:32,r:4,d:'01/11/2026',buy:true,h:9,
  t:'Sản phẩm đồng đều, vị ngon. Trừ 1 sao vì lần này giao hơi trễ so với dự kiến, còn lại mình hài lòng.',p:[],
  reply:'Cửa hàng xin lỗi chị về sự chậm trễ, mình đã nhắc đội giao hàng cải thiện ạ.'},
 {n:'Hoàng Gia Nam',a:15,r:5,d:'29/10/2026',buy:true,h:12,
  t:'Mua cho quán ăn, chất lượng ổn định qua nhiều lần đặt. Có hóa đơn và nguồn gốc rõ ràng nên rất yên tâm.',
  p:[U+'photo-1566385101042-1a0aa0c1268c?w=500',U+'photo-1488459716781-31db52582fe9?w=500',U+'photo-1498837167922-ddd27525d352?w=500']},
 {n:'Phạm Phương Thảo',a:44,r:4,d:'25/10/2026',buy:true,h:6,
  t:'Tươi, sạch, ăn có vị ngọt tự nhiên. Mong shop có thêm nhiều size đóng gói nhỏ cho gia đình 2 người.',p:[]},
 {n:'Võ Bảo Ngọc',a:25,r:3,d:'20/10/2026',buy:false,h:3,
  t:'Sản phẩm ổn, nhưng có vài phần hơi dập do vận chuyển. Shop hỗ trợ đổi nhanh nên mình vẫn ủng hộ.',p:[]},
 {n:'Đặng Quốc Huy',a:60,r:5,d:'15/10/2026',buy:true,h:8,
  t:'Lần đầu thử, rất bất ngờ về độ tươi. Sẽ đặt thêm combo lần sau.',p:[U+'photo-1464226184884-fa280b87c399?w=500']}
];

var flt='all', limit=4;
function starsHtml(v){
  var s='';
  for(var i=1;i<=5;i++) s+= v>=i ? '<i class="bi bi-star-fill"></i>' : (v>=i-.5 ? '<i class="bi bi-star-half"></i>' : '<i class="bi bi-star"></i>');
  return s;
}
function stats(){
  var cnt=reviews.length, sum=0, dist={1:0,2:0,3:0,4:0,5:0};
  reviews.forEach(function(r){ sum+=r.r; dist[r.r]++; });
  return {cnt:cnt, avg: cnt? sum/cnt : 0, dist:dist};
}
function renderSummary(){
  var s=stats(), avg=s.avg.toFixed(1);
  $('avgBig').textContent=avg; $('avgTop').textContent=avg; $('chipAvg').textContent=avg;
  $('cntBig').textContent=s.cnt; $('cntTop').textContent=s.cnt; $('cntNav').textContent=s.cnt;
  $('avgStars').innerHTML=starsHtml(s.avg); $('topStars').innerHTML=starsHtml(s.avg);
  var h='';
  for(var i=5;i>=1;i--){
    var pc=s.cnt? Math.round(s.dist[i]/s.cnt*100) : 0;
    h+='<div class="bar" data-f="'+(i>=3 ? i : 3)+'"><b>'+i+' <i class="bi bi-star-fill" style="color:#ffb300;font-size:.7rem"></i></b><div class="trk"><i style="width:'+pc+'%"></i></div><span>'+s.dist[i]+'</span></div>';
  }
  $('bars').innerHTML=h;
}
function matches(r){
  if(flt==='all') return true;
  if(flt==='photo') return r.p && r.p.length>0;
  if(flt==='3') return r.r<=3;
  return r.r===parseInt(flt);
}
function cardHtml(r,i){
  var ph='';
  if(r.p && r.p.length){
    ph='<div class="rv-ph">'+r.p.map(function(u){ return '<img src="'+esc(u)+'" data-lb="'+esc(u)+'" alt="Ảnh đánh giá" loading="lazy">'; }).join('')+'</div>';
  }
  return '<article class="rv"><img class="rv-av" src="'+(r.av?esc(r.av):'https://i.pravatar.cc/120?img='+r.a)+'" alt="">'+
    '<div class="rv-main"><div class="rv-top"><b>'+esc(r.n)+'</b>'+(r.buy?'<span class="verified"><i class="bi bi-patch-check-fill"></i> Đã mua hàng</span>':'')+'<time>'+esc(r.d)+'</time></div>'+
    '<div class="stars">'+starsHtml(r.r)+'</div>'+
    '<p>'+esc(r.t).replace(/\n/g,'<br>')+'</p>'+ph+
    (r.reply?'<div class="reply"><b><i class="bi bi-shop"></i> Nông Sản Xanh phản hồi:</b> '+esc(r.reply)+'</div>':'')+
    '<button type="button" class="helpful'+(r.liked?' on':'')+'" data-i="'+i+'"><i class="bi bi-hand-thumbs-up'+(r.liked?'-fill':'')+'"></i> Hữu ích (<span>'+r.h+'</span>)</button></div></article>';
}
function renderList(){
  var items=[]; reviews.forEach(function(r,i){ if(matches(r)) items.push({r:r,i:i}); });
  var box=$('rvList');
  if(!items.length){ box.innerHTML='<div class="panel empty"><i class="bi bi-chat-square-text fs-1"></i><p class="mt-2 mb-0">Chưa có đánh giá phù hợp bộ lọc này.</p></div>'; $('rvMore').hidden=true; return; }
  box.innerHTML=items.slice(0,limit).map(function(x){ return cardHtml(x.r,x.i); }).join('');
  $('rvMore').hidden = items.length<=limit;
}
function renderAll(){ renderSummary(); renderList(); }

$('filters').addEventListener('click',function(e){
  var b=e.target.closest('button'); if(!b) return;
  flt=b.dataset.f; limit=4;
  this.querySelectorAll('button').forEach(function(x){ x.classList.toggle('on',x===b); });
  renderList();
});
$('bars').addEventListener('click',function(e){
  var b=e.target.closest('.bar'); if(!b) return;
  flt=b.dataset.f; limit=4;
  $('filters').querySelectorAll('button').forEach(function(x){ x.classList.toggle('on',x.dataset.f===flt); });
  renderList();
});
$('rvMore').addEventListener('click',function(){ limit+=4; renderList(); });
$('rvList').addEventListener('click',function(e){
  var b=e.target.closest('.helpful'); if(!b) return;
  var r=reviews[+b.dataset.i]; r.liked=!r.liked; r.h+= r.liked?1:-1;
  b.classList.toggle('on',r.liked);
  b.innerHTML='<i class="bi bi-hand-thumbs-up'+(r.liked?'-fill':'')+'"></i> Hữu ích (<span>'+r.h+'</span>)';
});

/* ----- Viết đánh giá ----- */
var wform=$('wform'), pick=0, pics=[];
var LBL=['Chọn số sao','Rất tệ','Chưa tốt','Bình thường','Hài lòng','Tuyệt vời'];
function setStars(v,hover){
  $('starPick').querySelectorAll('button').forEach(function(b){ b.classList.toggle('on',+b.dataset.v<=v); });
  $('starTxt').textContent=LBL[hover||pick];
}
$('openForm').addEventListener('click',function(){
  wform.classList.toggle('open');
  if(wform.classList.contains('open')) wform.scrollIntoView({behavior:'smooth',block:'center'});
});
$('wCancel').addEventListener('click',function(){ wform.classList.remove('open'); });
$('starPick').addEventListener('click',function(e){ var b=e.target.closest('button'); if(b){ pick=+b.dataset.v; setStars(pick); } });
$('starPick').addEventListener('mouseover',function(e){ var b=e.target.closest('button'); if(b) setStars(+b.dataset.v,+b.dataset.v); });
$('starPick').addEventListener('mouseleave',function(){ setStars(pick); });

function renderPics(){
  var row=$('upRow');
  row.querySelectorAll('.up-th').forEach(function(n){ n.remove(); });
  pics.forEach(function(u,i){
    var d=document.createElement('div'); d.className='up-th';
    d.innerHTML='<img src="'+u+'" alt=""><button type="button" data-x="'+i+'" aria-label="Bỏ ảnh">&times;</button>';
    row.insertBefore(d,$('upAdd'));
  });
  $('upAdd').style.display = pics.length>=4 ? 'none' : '';
}
$('upRow').addEventListener('click',function(e){
  var b=e.target.closest('[data-x]'); if(b){ pics.splice(+b.dataset.x,1); renderPics(); }
});
$('wFile').addEventListener('change',function(){
  var files=Array.prototype.slice.call(this.files); this.value='';
  files.forEach(function(f){
    if(pics.length>=4) return;
    if(!/^image\//.test(f.type)){ toast('Chỉ nhận file ảnh'); return; }
    if(f.size>4*1024*1024){ toast('Mỗi ảnh tối đa 4MB'); return; }
    var fr=new FileReader();
    fr.onload=function(){ if(pics.length<4){ pics.push(fr.result); renderPics(); } };
    fr.readAsDataURL(f);
  });
});
$('wSend').addEventListener('click',function(){
  var name=$('wName').value.trim()||'Khách hàng', text=$('wText').value.trim();
  if(!pick){ toast('Hãy chọn số sao nhé'); return; }
  if(text.length<10){ toast('Vui lòng viết ít nhất 10 ký tự'); return; }
  var n=new Date(), p=function(x){ return String(x).padStart(2,'0'); };
  reviews.unshift({n:name,a:Math.floor(Math.random()*70)+1,r:pick,d:p(n.getDate())+'/'+p(n.getMonth()+1)+'/'+n.getFullYear(),buy:false,h:0,t:text,p:pics.slice()});
  pick=0; pics=[]; setStars(0); renderPics(); $('wName').value=''; $('wText').value='';
  wform.classList.remove('open');
  flt='all'; limit=4;
  $('filters').querySelectorAll('button').forEach(function(x){ x.classList.toggle('on',x.dataset.f==='all'); });
  renderAll(); toast('Cảm ơn bạn đã đánh giá!');
  $('rvList').scrollIntoView({behavior:'smooth',block:'start'});
});
setStars(0); renderAll();

/* ===== Làm sáng mục đang xem trên thanh điều hướng ===== */
(function(){
  var links=document.querySelectorAll('#subnav a'), ids=['mo-ta','danh-gia','lien-quan'];
  if(!('IntersectionObserver' in window)) return;
  var io=new IntersectionObserver(function(es){
    es.forEach(function(e){
      if(e.isIntersecting){ links.forEach(function(a){ a.classList.toggle('on',a.getAttribute('href')==='#'+e.target.id); }); }
    });
  },{rootMargin:'-35% 0px -55% 0px'});
  ids.forEach(function(id){ var el=$(id); if(el) io.observe(el); });
})();
</script>

<%-- Trợ lý AI Milk (bỏ dòng này nếu không muốn hiện ở trang chi tiết).
     Nếu chi-tiet.jsp không cùng thư mục với chat-ai.jspf, sửa lại đường dẫn. --%>
<%@ include file="chat-ai.jspf" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<jsp:include page="/common/chill-music.jsp" />
</body>
</html>
