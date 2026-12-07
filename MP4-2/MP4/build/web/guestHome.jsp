    <%@page import="java.util.List"%>
    <%@page import="models.Book"%>
    <%@page contentType="text/html" pageEncoding="UTF-8"%>
    <!DOCTYPE html>
    <html>
        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1">
            <link rel="stylesheet" href="css/style.css">
            <title>Guest Homepage</title>
        </head>
        <body>
            <jsp:include page="/WEB-INF/header.jsp"></jsp:include>

            <nav>
                <a href="BookServlet?role=guest">Home</a>
                <a href="BookServlet">Book Catalog</a>
                <a href="index.jsp">Login</a>
            </nav>

            <h1 style="margin-bottom: 5px;">Hello, Guest!</h1>
            <p>Browse through our catalog and see what title catches your interest.</p>       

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
            </section>
                <div class="more-books">
                    <p>Want to see more books?</p>
                    <a href="BookServlet">View more of our collection here</a>
                </div>
                <div class="guest-login">
                    <p>Log in to access your personal reading list.</p>
                    <a href="index.jsp">Login</a>
                </div>
            <jsp:include page="/WEB-INF/footer.jsp"></jsp:include>
        </body>
    </html>
