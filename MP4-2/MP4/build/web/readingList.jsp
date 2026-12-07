
<%@page import="java.util.List"%>
<%@page import="models.Book"%>
<%@page import="javax.servlet.http.HttpServletResponse"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    response.setHeader("Cache-control","no-store");
    String username= (String) session.getAttribute("username");
    if (username==null) {
        response.sendError(HttpServletResponse.SC_FORBIDDEN);
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="css/style.css">
        <title>Reading List</title>
    </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp"></jsp:include>
        
        <nav>
            <a href="BookServlet?role=user">Home</a>
            <a href="BookServlet">Book Catalog</a>
            <a href="readingList.jsp">My Reading List</a>
           <a href="${pageContext.request.contextPath}/LogoutServlet">Log Out</a>
        </nav>
        
        <h1><%= username %>'s Reading List</h1>
        
        <p>Your saved books will appear here :></p> 
               
        <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
    </body>
</html>