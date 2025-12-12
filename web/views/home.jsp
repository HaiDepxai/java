<%-- 
    Document   : home
    Created on : Jul 31, 2025, 1:28:34 PM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Home Page</title>
        <link rel="stylesheet" type="text/css" href="./css/style.css">
        <div class="form-container">
    </head>
    <body>
        <h2>Mua hàng</h2>
        <%
            if(request.getSession().getAttribute("cart")!=null)
               out.print("Cart items:"+(Integer)request.getSession().getAttribute("num"));
            else
               out.print("Cart items: 0");
        %>
        <div style="font-size: 22px">
            <form action="home" method="post">
                Mã sản phẩm:<br>
                <input type="text" name="id" required><br>
                Tên sản phẩm:<br>
                <input type="text" name="name" required><br>
                Đơn giá:<br>
                <input type="text" name="price" required><br>
                Số lượng:<br>
                <input type="text" name="quantity" required><br>
                <button type="submit">thêm vào giỏ hàng</button>
                <button type="button" onclick="location.href = 'cart'">Xem giỏ hàng</button>
            </form>
        </div>
    </body>
</html>
