<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.example.model.Application, com.example.model.Job" %>
<%@ page import="org.hibernate.Session, org.hibernate.SessionFactory" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Applications</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { background: #fdfdff; font-family: Arial, sans-serif; padding: 40px; }
        h2 { color: #6d28d9; margin-bottom: 30px; }
        .card { margin-bottom: 20px; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .card-header { background-color: #8360ee; color: white; font-weight: bold; }
        .btn-purple { background: #8665eb; color: white; }
        .btn-purple:hover { background: #6d28d9; color: white; }
        a.resume-link { color: #6d28d9; text-decoration: none; }
        a.resume-link:hover { text-decoration: underline; }

        nav {
    background-color: #8b48c7;
    padding: 12px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    width: 100%;
    position: fixed;
    top: 0;
    left: 0;
    z-index: 1000;
}

body {
    padding-top: 70px; 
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

    <h2>My Applications</h2>

    <form action="myApplications" method="post" class="mb-4">
        <div class="mb-3">
            <label>Enter your email:</label>
            <input type="email" name="email" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-purple">View My Applications</button>
    </form>

<%
    List<Application> applications = (List<Application>) request.getAttribute("applications");
    if (applications != null) {
        if (applications.isEmpty()) {
%>
    <p>No applications found for this email.</p>
<%
        } else {
            // Open Hibernate session to fetch job details for each application
            SessionFactory factory = (SessionFactory) application.getAttribute("SessionFactory");
            Session hibSession = factory.openSession();

            for (Application app : applications) {
                Job job = hibSession.get(Job.class, app.getJobId());
%>
    <div class="card">
        <div class="card-header"><%= job.getTitle() %> - <%= job.getLocation() %></div>
        <div class="card-body">
            <p><strong>Category:</strong> <%= job.getCategory() %></p>
            <p><strong>Salary:</strong> <%= job.getSalary() %></p>
            <p><strong>Experience:</strong> <%= job.getExperience() %></p>
            <p><strong>Status:</strong> <%= app.getStatus() %></p>
            <p><strong>Resume:</strong> <a class="resume-link" href="<%= app.getResume() %>" target="_blank">View Resume</a></p>
        </div>
    </div>
<%
            }
            hibSession.close();
        }
    }
%>

</body>
</html>
