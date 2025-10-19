package com.example.controller;

import com.example.model.Job;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.query.Query;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/myJobs")
public class MyJobController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");

        SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");
        Session session = factory.openSession();

        Query<Job> query = session.createQuery("FROM Job WHERE contactEmail = :email", Job.class);
        query.setParameter("email", email);
        List<Job> jobs = query.list();

        session.close();

        request.setAttribute("jobs", jobs);
        RequestDispatcher rd = request.getRequestDispatcher("myJobs.jsp");
        rd.forward(request, response);
    }
}
