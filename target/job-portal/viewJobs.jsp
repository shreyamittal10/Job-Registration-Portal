<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*,org.hibernate.*,com.example.model.Job" %>

<html>
<head>
    <title>View Jobs</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: #f8f9fa;
        }

        nav {
            background-color: #8b48c7;
            padding: 12px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        nav .logo {
            color: white;
            font-weight: bold;
            font-size: 20px;
        }
        nav a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
            font-weight: 500;
        }
        nav a:hover {
            text-decoration: underline;
        }

        .jobs-container {
            width: 80%;
            margin: 40px auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 25px;
        }

        .job-card {
            background: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            transition: transform 0.2s ease;
        }
        .job-card:hover {
            transform: translateY(-5px);
        }
        .job-title {
            font-size: 20px;
            font-weight: bold;
            color: #6d28d9;
            margin-bottom: 10px;
        }
        .job-detail {
            font-size: 14px;
            margin: 4px 0;
            color: #444;
        }
        .apply-btn {
            display: inline-block;
            margin-top: 12px;
            padding: 10px 18px;
            background: #8b48c7;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
        }
        .apply-btn:hover {
            background: #6d28d9;
        }
    </style>
</head>
<body>
    <nav>
        <div class="logo">Job Registration Portal</div>
        <div>
            <a href="index.jsp">Home</a>
            <a href="postJob.jsp">Post Job</a>
            <a href="viewJobs.jsp">View Jobs</a>
            <a href="myJobs.jsp">My Jobs</a>
            <a href="myApplications.jsp">My Applications</a>
        </div>
    </nav>

    <div class="jobs-container">
        <%
            SessionFactory factory = (SessionFactory) application.getAttribute("SessionFactory");
            Session hibSession = factory.openSession();
            List<Job> jobs = hibSession.createQuery("from Job", Job.class).list();
            hibSession.close();

            for (Job job : jobs) {
        %>
            <div class="job-card">
                <div class="job-title"><%= job.getTitle() %></div>
                <div class="job-detail"><b>Category:</b> <%= job.getCategory() %></div>
                <div class="job-detail"><b>Location:</b> <%= job.getLocation() %></div>
                <div class="job-detail"><b>Salary:</b> ₹<%= job.getSalary() %></div>
                <div class="job-detail"><b>Deadline:</b> <%= job.getDeadline() %></div>
                <div class="job-detail"><b>Experience:</b> <%= job.getExperience() %></div>
                <div class="job-detail"><b>Contact Email:</b> <%= job.getContactEmail() %></div>
                <div class="job-detail"><b>Description:</b> <%= job.getDescription() %></div>
                <div class="job-detail"><b>Responsibilities:</b> <%= job.getResponsibilities() %></div>
                
                <a href="applyJob.jsp?jobId=<%= job.getId() %>" class="apply-btn">Apply</a>
            </div>
        <% } %>
    </div>
</body>
</html>
