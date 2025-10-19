package com.example.listener;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import org.hibernate.SessionFactory;
import org.hibernate.cfg.Configuration;

@WebListener
public class HibernateListener implements ServletContextListener {

    private SessionFactory factory;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        factory = new Configuration()
                    .configure("hibernate.cfg.xml")
                    .buildSessionFactory();
        sce.getServletContext().setAttribute("SessionFactory", factory);
        System.out.println("Hibernate SessionFactory created and stored in ServletContext");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        if (factory != null) factory.close();
        System.out.println("Hibernate SessionFactory closed");
    }
}
