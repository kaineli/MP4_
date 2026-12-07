/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package listeners;

import java.util.Date;
import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class MyContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext context=sce.getServletContext();
        
        //visitor counter
        context.setAttribute("visitorCtr",0);      
        //date
        context.setAttribute("date",new Date());       
        //header
        context.setAttribute("header","ICS2608 | 2CSC | EÑANO, ANDREA GAIL - VALERIO, ANNE KIMBERLY - VILA, RHIANNE KATE");
        //footer
        context.setAttribute("mpIdentifier", "MP4");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        
    }
}
