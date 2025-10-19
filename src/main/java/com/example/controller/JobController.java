package com.example.controller;

import com.example.model.Job;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;

import javax.servlet.RequestDispatcher;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/saveJob")
public class JobController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        try {
            SessionFactory factory = (SessionFactory) getServletContext().getAttribute("SessionFactory");

            String title = request.getParameter("title");
            String description = request.getParameter("description");
            String responsibilities = request.getParameter("responsibilities");
            String category = request.getParameter("category");
            String location = request.getParameter("location");

            double salary = 0.0;
            try {
                String salaryStr = request.getParameter("salary");
                if (salaryStr != null && !salaryStr.isEmpty()) {
                    salary = Double.parseDouble(salaryStr);
                }
            } catch (NumberFormatException e) {
                salary = 0.0;
            }

            java.util.Date deadline = null;
            try {
                String deadlineStr = request.getParameter("deadline");
                if (deadlineStr != null && !deadlineStr.isEmpty()) {
                    deadline = new SimpleDateFormat("yyyy-MM-dd").parse(deadlineStr);
                }
            } catch (Exception e) {
                e.printStackTrace();
            }

            String experience = request.getParameter("experience");
            String contactEmail = request.getParameter("contactEmail");

            Job job = new Job();
            job.setTitle(title);
            job.setDescription(description);
            job.setResponsibilities(responsibilities);
            job.setCategory(category);
            job.setLocation(location);
            job.setSalary(salary);
            job.setDeadline(deadline);
            job.setExperience(experience);
            job.setContactEmail(contactEmail);

            Session session = factory.openSession();
            Transaction tx = session.beginTransaction();
            session.persist(job);
            tx.commit();
            session.close();

            response.sendRedirect(request.getContextPath() + "/postJob.jsp?posted=true");
            return;

        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error while posting job.");
        }
    }
}
