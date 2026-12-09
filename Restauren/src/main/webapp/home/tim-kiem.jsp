<%-- ====================================================================
     tim-kiem.jsp (đã tái chế) – CHỈ trả về phần thẻ sản phẩm (HTML fragment),
     không còn <html>/<head>/<body>. Trang chủ gọi bằng AJAX rồi nhét vào
     #srBody của tim-kiem.jspf.
     ==================================================================== --%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />

<c:choose>
  <c:when test="${not empty danhSachSanPham}">
    <p class="sr-count">Tìm thấy <b>${danhSachSanPham.size()}</b> sản phẩm phù hợp</p>

    <div class="p-grid">
      <c:forEach var="sp" items="${danhSachSanPham}" varStatus="st">
        <div class="p-item" style="animation-delay:${st.index * 130}ms">
          <div class="p-card">
            <div class="p-media">
              <span class="p-tag"><i class="bi bi-stars"></i> Phù hợp</span>
              <button class="heart" type="button" data-id="${sp.id}" title="Yêu thích"><i class="bi bi-heart-fill"></i></button>
              <div class="frame f${st.index % 4}">
                <img src="<c:out value='${sp.hinhAnh}'/>" alt="<c:out value='${sp.ten}'/>"
                     onerror="this.src='https://placehold.co/400x400/e8f5e9/2e7d32?text=No+Image'">
              </div>
              <span class="chip ca"><i class="bi bi-patch-check-fill text-success"></i> Hữu cơ</span>
              <span class="chip cz"><i class="bi bi-star-fill text-warning"></i> 4.8</span>
            </div>

            <div class="p-body">
              <h5 class="text-truncate"><c:out value="${sp.ten}"/></h5>
              <p class="p-desc"><c:out value="${sp.motaNgan}"/></p>
              <div class="p-foot">
                <div>
                  <div class="p-price"><fmt:formatNumber value="${sp.gia}" type="number" groupingUsed="true"/>₫</div>
                  <span class="p-stock"><i class="bi bi-check2-circle"></i> Còn hàng</span>
                </div>
                <button class="btn-cart add-cart" type="button" title="Thêm vào giỏ"><i class="bi bi-cart-plus"></i></button>
              </div>
              <div class="p-actions">
                <a class="btn-detail" href="${ctx}/chi-tiet?id=${sp.id}"><i class="bi bi-eye"></i> Xem chi tiết</a>
                <a class="btn-pay" href="${ctx}/thanh-toan?id=${sp.id}&soLuong=1"><i class="bi bi-credit-card"></i> Thanh toán</a>
              </div>
            </div>
          </div>
        </div>
      </c:forEach>
    </div>
  </c:when>

  <c:otherwise>
    <div class="sr-empty">
      <i class="bi bi-search"></i>
      Không tìm thấy sản phẩm nào phù hợp với “<c:out value="${tuKhoa}"/>”.
    </div>
  </c:otherwise>
</c:choose>
