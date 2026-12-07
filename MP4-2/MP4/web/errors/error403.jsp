
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        <title>403 - Forbidden</title>
    </head>
    <body class="error-page">
        <jsp:include page="/WEB-INF/header.jsp"></jsp:include>
        <main>
            <h1 class="error-code">403 - Access Denied</h1>
            <p class="error-message">You must be logged in to view this page</p>
            <a href="${pageContext.request.contextPath}/index.jsp">Return to Homepage</a>
        </main>
        <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
    </body>
</html>