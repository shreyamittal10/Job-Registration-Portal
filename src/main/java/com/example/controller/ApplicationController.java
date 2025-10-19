package com.example.controller;

import com.example.model.Application;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/applyJob")
public class ApplicationController extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");

            Long jobId = Long.parseLong(request.getParameter("jobId"));
            String applicantName = request.getParameter("applicantName"); 
            String applicantEmail = request.getParameter("applicantEmail"); 
            String resume = request.getParameter("resume");

            Application app = new Application();
            app.setJobId(jobId);
            app.setApplicantName(applicantName);
            app.setApplicantEmail(applicantEmail);
            app.setResume(resume);

            Session session = factory.openSession();
            Transaction tx = session.beginTransaction();
            session.persist(app);
            tx.commit();
            session.close();

            response.sendRedirect("applyJob.jsp?applied=true&jobId=" + jobId);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error while applying.");
        }
    }
}
