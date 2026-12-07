
<%@page import="models.Book"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="css/style.css">
        <title>Book Collection</title>
    </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp"></jsp:include>
        
        <nav>
            <% if(session.getAttribute("username")!=null){ %>
                <a href="BookServlet?role=user">Home</a>
                <a href="BookServlet">Book Catalog</a>
            <a href="readingList.jsp">My Reading List</a>
                <a href="LogoutServlet">Logout</a>
            <% }else { %>
                <a href="BookServlet?role=guest">Home</a>
                <a href="BookServlet">Book Catalog</a>
                <a href="index.jsp">Login</a>
            <% } %>   
        </nav>
        
        <div class="collection">
            <h1 class="collection-title">Book Collection</h1>
        
            <form class="search" action="${pageContext.request.contextPath}/BookServlet" method="POST">
                <input type="text" name="search" placeholder="Search for a book...">
                <button type="submit">Search</button>
            </form>
        
        
            <% 
                List<Book> books=(List<Book>)request.getAttribute("books");
                for(Book book:books){
            %>
            <article class="book-card">
                <div class="book-cover">
                    <% if (book.getCover() != null && !book.getCover().isEmpty()) {%>
                    <img src="${pageContext.request.contextPath}/images/covers/<%= book.getCover()%>"
                         alt="Cover of <%= book.getTitle()%>">
                    <% } else {%>
                    <span class="cover-placeholder"><%= book.getTitle()%></span>
                    <% }%>
                </div>
                <h3><%= book.getTitle() %></h3>
                <div class="book">
                    <p>Author: <%= book.getAuthor() %></p>
                    <p>Genre: <%= book.getGenre() %></p>
                    <p>Year of Publication: <%= book.getYear() %></p>
                    <p><%= book.getSummary() %></p>
                    <p><a href="${pageContext.request.contextPath}/readingList.jsp">Add to Reading List</a></p>
                </div>
            </article>
        
            <% } %>
        </div>
        <p class="comming-soon">More coming soon!</p>
        
        <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
    </body>
</html>
