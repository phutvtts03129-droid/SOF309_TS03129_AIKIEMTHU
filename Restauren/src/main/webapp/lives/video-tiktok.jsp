<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.VideoTikTok" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Video - Green Mart</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f8f2;
            color: #333;
        }

        header {
            background: #198754;
            color: white;
            padding: 22px;
            text-align: center;
        }

        .container {
            max-width: 850px;
            width: 94%;
            margin: 30px auto;
        }

        .video-box {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 3px 15px rgba(0,0,0,0.08);
            text-align: center;
        }

        .video-card {
            display: none;
        }

        .video-card.active {
            display: block;
        }

        .video-card h3 {
            color: #198754;
            margin-bottom: 20px;
        }

        .tiktok-embed {
            margin: 0 auto !important;
        }

        .controls {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 20px;
            margin-top: 20px;
        }

        .controls button {
            background: #198754;
            color: white;
            border: none;
            padding: 12px 22px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
        }

        .controls button:hover {
            background: #146c43;
        }

        .controls button:disabled {
            background: #aaa;
            cursor: not-allowed;
        }

        #soThuTu {
            font-weight: bold;
            color: #198754;
        }

        .empty {
            padding: 40px;
        }
    </style>
</head>

<body>

<header>
    <h1>🥬 Green Mart</h1>
    <p>Video chia sẻ và giới thiệu</p>
</header>

<div class="container">

    <h2>🎬 Video nổi bật</h2>

    <div class="video-box">

        <%
            ArrayList<VideoTikTok> listVideo =
                (ArrayList<VideoTikTok>) request.getAttribute("listVideo");

            if (listVideo != null && !listVideo.isEmpty()) {

                for (int i = 0; i < listVideo.size(); i++) {

                    VideoTikTok v = listVideo.get(i);
        %>

        <div class="video-card <%= i == 0 ? "active" : "" %>">

            <h3><%= v.getTieuDe() %></h3>

            <blockquote class="tiktok-embed"
                cite="<%= v.getLinkVideo() %>"
                data-video-id="<%= v.getIdVideo() %>"
                style="max-width: 605px; min-width: 325px;">

                <section></section>

            </blockquote>

        </div>

        <%
                }
            } else {
        %>

        <div class="empty">
            <h3>Chưa có video nào!</h3>
            <p>Green Mart sẽ cập nhật video sớm nhé.</p>
        </div>

        <%
            }
        %>

        <% if (listVideo != null && !listVideo.isEmpty()) { %>

        <div class="controls">

            <button id="videoTruoc" onclick="chuyenVideo(-1)">
                ❮ Video trước
            </button>

            <span id="soThuTu">1 / <%= listVideo.size() %></span>

            <button id="videoTiep" onclick="chuyenVideo(1)">
                Video tiếp ❯
            </button>

        </div>

        <% } %>

    </div>

</div>

<script async src="https://www.tiktok.com/embed.js"></script>

<script>
    var viTriHienTai = 0;

    var danhSachVideo = document.querySelectorAll(".video-card");

    function hienThiVideo() {

        for (var i = 0; i < danhSachVideo.length; i++) {

            danhSachVideo[i].classList.remove("active");
        }

        danhSachVideo[viTriHienTai].classList.add("active");

        document.getElementById("soThuTu").innerText =
            (viTriHienTai + 1) + " / " + danhSachVideo.length;

        document.getElementById("videoTruoc").disabled =
            viTriHienTai === 0;

        document.getElementById("videoTiep").disabled =
            viTriHienTai === danhSachVideo.length - 1;
    }

    function chuyenVideo(buoc) {

        viTriHienTai = viTriHienTai + buoc;

        if (viTriHienTai < 0) {
            viTriHienTai = 0;
        }

        if (viTriHienTai >= danhSachVideo.length) {
            viTriHienTai = danhSachVideo.length - 1;
        }

        hienThiVideo();
    }

    if (danhSachVideo.length > 0) {
        hienThiVideo();
    }
</script>

</body>
</html>