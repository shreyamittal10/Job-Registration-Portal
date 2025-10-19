package com.example.controller;

import com.example.model.Job;
import org.hibernate.Session;
import org.hibernate.SessionFactory;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/deleteJob")
public class DeleteJobController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        Long jobId = Long.parseLong(request.getParameter("jobId"));

        SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");
        Session session = factory.openSession();
        session.beginTransaction();

        Job job = session.get(Job.class, jobId);
        if (job != null) {
            session.delete(job);
        }

        session.getTransaction().commit();
        session.close();

        response.sendRedirect("myJobs.jsp");
    }
}
