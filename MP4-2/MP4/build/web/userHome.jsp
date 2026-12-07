<%@page import="models.Book"%>
<%@page import="java.util.List"%>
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
        <title>User Home Page</title>
     </head>
    <body>
        <jsp:include page="/WEB-INF/header.jsp"></jsp:include>
        
        <nav>
            <a href="BookServlet?role=user">Home</a>
            <a href="BookServlet">Book Catalog</a>
            <a href="readingList.jsp">My Reading List</a>
           <a href="${pageContext.request.contextPath}/LogoutServlet">Log Out</a>
        </nav>
        
        <h1>Welcome back, <%= username %>!</h1>
        
        <section class="book-section">
            <h2 class="section-title">Trending Titles:</h2>
            <div class="book-row">
                <% 
                    List<Book> books=(List<Book>)request.getAttribute("books");
                    int ctr=0;

                    for(Book book:books){
                        if(ctr<3){
                %>
                
                <article class="book-card">
                    <div class="book-cover">
                        <% if (book.getCover() != null && !book.getCover().isEmpty()) {%>
                        <img src="${pageContext.request.contextPath}/images/covers/<%= book.getCover()%>"
                         alt="Cover of <%= book.getTitle()%>">
                        <% } else {%>
                        <span class="cover-placeholder"><%= book.getTitle() %></span>
                        <% } %>
                    </div>
                    <h3><%= book.getTitle() %></h3>
                    <div class="book">
                        <p>Author: <%= book.getAuthor() %></p>
                        <p>Genre: <%= book.getGenre() %></p>
                        <p>Year of Publication: <%= book.getYear() %></p>
                        <p><%= book.getSummary() %></p>
                    </div>
                </article>

                <% 
                        }
                        ctr++;
                    }
                %>
            </div>
            <div class="more-books">
                <p>Want to see more books?</p>
                <a href="BookServlet">View more of our collection here</a>
            </div>
        </section>
        <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
    </body>
</html>
