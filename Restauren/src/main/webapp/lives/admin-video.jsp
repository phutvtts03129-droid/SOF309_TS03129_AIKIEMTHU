<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="model.VideoTikTok" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Quản lý Video TikTok</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f8f2;
        }

        header {
            background: #198754;
            color: white;
            padding: 22px;
            text-align: center;
        }

        .container {
            width: 90%;
            max-width: 1000px;
            margin: 30px auto;
        }

        .form-box, .table-box {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        input {
            width: 100%;
            padding: 12px;
            margin: 10px 0 18px;
            border: 1px solid #ccc;
            border-radius: 7px;
        }

        button {
            padding: 10px 18px;
            border: none;
            border-radius: 7px;
            cursor: pointer;
            color: white;
        }

        .btn-add {
            background: #198754;
        }

        .btn-delete {
            background: #dc3545;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 13px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #e8f5e9;
        }

        a {
            color: #198754;
        }

        .link-video {
            max-width: 300px;
            overflow-wrap: anywhere;
        }
    </style>

</head>

<body>

<header>
    <h1>🎬 Quản lý Video TikTok</h1>
    <p>Green Mart Admin</p>
</header>

<div class="container">

    <div class="form-box">

        <h2>➕ Thêm video TikTok</h2>

        <form action="<%= request.getContextPath() %>/admin-video"
              method="post">

            <input type="hidden" name="action" value="them">

            <label>Tiêu đề video</label>

            <input type="text"
                   name="tieuDe"
                   placeholder="Nhập tiêu đề video..."
                   required>

            <label>Đường dẫn TikTok</label>

            <input type="url"
                   name="linkVideo"
                   placeholder="https://www.tiktok.com/@username/video/..."
                   required>

            <button type="submit" class="btn-add">
                Thêm video
            </button>

        </form>

        <p>
            Ví dụ:
            https://www.tiktok.com/@lio_clips2625/video/7700963922538499348
        </p>

    </div>

    <div class="table-box">

        <h2>📋 Danh sách video</h2>

        <table>

            <tr>
                <th>ID</th>
                <th>Tiêu đề</th>
                <th>Mã TikTok</th>
                <th>Trạng thái</th>
                <th>Thao tác</th>
            </tr>

            <%
                ArrayList<VideoTikTok> listVideo =
                    (ArrayList<VideoTikTok>) request.getAttribute("listVideo");

                if (listVideo != null && !listVideo.isEmpty()) {

                    for (VideoTikTok v : listVideo) {
            %>

            <tr>

                <td><%= v.getId() %></td>

                <td><%= v.getTieuDe() %></td>

                <td><%= v.getIdVideo() %></td>

                <td>
                    <%= v.isTrangThai() ? "Đang hiển thị" : "Đã ẩn" %>
                </td>

                <td>

                    <form action="<%= request.getContextPath() %>/admin-video"
                          method="post"
                          onsubmit="return confirm('Bạn có chắc muốn xóa video này?');">

                        <input type="hidden" name="action" value="xoa">

                        <input type="hidden"
                               name="id"
                               value="<%= v.getId() %>">

                        <button type="submit" class="btn-delete">
                            Xóa
                        </button>

                    </form>

                </td>

            </tr>

            <%
                    }

                } else {
            %>

            <tr>
                <td colspan="5">Chưa có video nào.</td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

    <a href="<%= request.getContextPath() %>/video-tiktok">
        Xem trang video TikTok
    </a>

</div>

</body>
</html>