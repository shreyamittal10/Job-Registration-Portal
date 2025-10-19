package com.example.controller;

import com.example.model.Application;
import org.hibernate.Session;
import org.hibernate.SessionFactory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/updateApplicationStatus")
public class UpdateStatusController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Long applicationId = Long.parseLong(request.getParameter("applicationId"));
        String status = request.getParameter("status");

        SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");
        Session session = factory.openSession();
        session.beginTransaction();

        Application app = session.get(Application.class, applicationId);
        if (app != null) {
            app.setStatus(status);
            session.update(app);
        }

        session.getTransaction().commit();
        session.close();

        response.sendRedirect("myJobs.jsp");
    }
}
