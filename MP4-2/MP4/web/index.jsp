<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    response.setHeader("Cache-control","no-store");
    if(session.getAttribute("username")!=null)
        session.invalidate();
    
    Integer ctr=(Integer)application.getAttribute("visitorCtr");
    if(ctr==null)
        ctr=0;
    ctr++;
    application.setAttribute("visitorCtr",ctr);
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="css/style.css">
        <title>Landing Page</title>
    </head>
    <body class="landing">
        <jsp:include page="/WEB-INF/header.jsp"></jsp:include>
        <div class="welcome-block">
                <h1 class="welcome">Welcome to</h1>
                <h1 class="appname">[app name]!</h1>
                <p>Looking for your next read? Our book catalog features a variety of titles, authors, and genres to help you find something that interests you. </p>
         </div>
        
        <form action="LoginServlet" method="POST" autocomplete="off">
            <h2>Login</h2>
            <label for="username">Username: </label>
            <input required type="text" id="username" name="username"><br>
            
            <label for="password">Password: </label>
            <input required type="password" id="password" name="password"><br>
            
            <button type="submit" id="submit">Login</button>
        </form>
        
        <div class="guest-options">
            <p>Just browsing?</p>
            <p>You can browse our book collection without needing an account.</p>
            <h4 class="guest"><a href="BookServlet?role=guest">Continue as Guest</a></h4>
        </div>
        
        <p>Total Visitors: <%= application.getAttribute("visitorCtr")%></p>
        
        <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
    </body>
</html>
