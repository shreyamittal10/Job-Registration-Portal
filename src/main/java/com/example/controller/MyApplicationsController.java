package com.example.controller;

import com.example.model.Application;
import com.example.model.Job;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/myApplications")
public class MyApplicationsController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String email = request.getParameter("email");

        SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");
        Session session = factory.openSession();

        Query<Application> query = session.createQuery(
                "FROM Application WHERE applicantEmail = :email", Application.class);
        query.setParameter("email", email);
        List<Application> applications = query.list();

        List<Application> validApplications = new ArrayList<>();
        for (Application app : applications) {
            Job job = session.get(Job.class, app.getJobId());
            if (job != null) {
                validApplications.add(app);
            }
        }

        session.close();

        request.setAttribute("applications", validApplications);
        request.setAttribute("userEmail", email);
        request.getRequestDispatcher("myApplications.jsp").forward(request, response);
    }
}
