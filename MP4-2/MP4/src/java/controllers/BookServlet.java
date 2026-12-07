
package controllers;

import java.util.List;
import java.util.ArrayList;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.http.HttpSession;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.RequestDispatcher;
import exceptions.BookNotFoundException;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import models.Book;
import models.BookList;


public class BookServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setHeader("Cache-control","no-store");
        String result="bookCollection.jsp";
        String role=request.getParameter("role");
        String search=request.getParameter("search");
        HttpSession session=request.getSession(false);
        
        BookList bookList=new BookList();
        List<Book> books=bookList.getBook();
        
        if(search !=null && !search.trim().isEmpty()) {
            String keyword = search.trim().toLowerCase();
            List<Book> searchResult= new ArrayList<>();
            for(Book book:books) {
                if(book.getTitle().toLowerCase().contains(keyword))
                    searchResult.add(book);
            }
            if(searchResult.isEmpty())
                throw new BookNotFoundException("Book not Found");
            books = searchResult;
        }
        
        request.setAttribute("books",books);
        
        if("guest".equals(role))
            result="/guestHome.jsp";
        else if("user".equals(role)){
            if(session==null||session.getAttribute("username")==null){
                response.sendRedirect("index.jsp");
                return;
            }
            result="/userHome.jsp";
        }
        
        RequestDispatcher rd=request.getRequestDispatcher(result);
        rd.forward(request,response);
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
