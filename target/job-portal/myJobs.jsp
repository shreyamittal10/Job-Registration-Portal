<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List, com.example.model.Job, com.example.model.Application" %>
<%@ page import="org.hibernate.Session, org.hibernate.SessionFactory, org.hibernate.query.Query" %>
<!DOCTYPE html>
<html>
<head>
    <title>My Jobs</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
        body { background: #fdfdff; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; padding: 40px; }
        h2 { color: #6d28d9; margin-bottom: 30px; }
        table { background: #fff; border-radius: 12px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        th { background: #8360ee; color: white; }
        td { vertical-align: middle; }
        .btn-purple { background: #8665eb; color: white; }
        .btn-purple:hover { background: #6d28d9; color: white; }
        .application-row { background: #f3f0ff; }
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
    <script>
        function toggleApplications(jobId) {
            const row = document.getElementById("apps-" + jobId);
            row.style.display = (row.style.display === "table-row") ? "none" : "table-row";
        }

        function confirmDelete(jobId) {
    if(confirm("Are you sure you want to delete this job?")) {
        window.location.href = 'deleteJob?jobId=' + jobId;
    }
}


        function updateStatus(appId, status) {
    fetch('updateApplicationStatus', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'applicationId=' + appId + '&status=' + status
    })
    .then(response => {
        if(response.ok) {
            document.getElementById('status-' + appId).innerText = status;
        } else {
            alert('Failed to update status');
        }
    })
    .catch(err => console.error(err));
}

    </script>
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

    <h2>My Jobs</h2>

    <form action="myJobs" method="post" class="mb-4">
        <div class="mb-3">
            <label>Email used to post jobs:</label>
            <input type="email" name="email" class="form-control" required>
        </div>
        <button type="submit" class="btn btn-purple">View My Jobs</button>
    </form>

<%
    List<Job> jobs = (List<Job>) request.getAttribute("jobs");
    if (jobs != null) {
        if (jobs.isEmpty()) {
%>
    <p>No jobs found for this email.</p>
<%
        } else {
%>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>Title</th>
                <th>Location</th>
                <th>Salary</th>
                <th>Deadline</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
<%
    SessionFactory factory = (SessionFactory) application.getAttribute("SessionFactory");
    Session hibSession = factory.openSession();

    for (Job job : jobs) {
%>
    <tr>
        <td><%= job.getTitle() %></td>
        <td><%= job.getLocation() %></td>
        <td><%= job.getSalary() %></td>
        <td><%= job.getDeadline() %></td>
        <td>
            <button class="btn btn-purple btn-sm" type="button" 
                onclick="toggleApplications('<%= job.getId() %>')">View Applications</button>
            <button class="btn btn-danger btn-sm" type="button" 
                onclick="confirmDelete('<%= job.getId() %>')">Delete Job</button>
        </td>
    </tr>

    <tr id="apps-<%= job.getId() %>" class="application-row" style="display:none;">
        <td colspan="5">
<%
        Query<Application> appQuery = hibSession.createQuery(
            "FROM Application WHERE jobId = :jobId", Application.class);
        appQuery.setParameter("jobId", job.getId());
        List<Application> applications = appQuery.list();

        if (applications.isEmpty()) {
%>
            <p>No applications for this job.</p>
<%
        } else {
%>
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Applicant Name</th>
                        <th>Email</th>
                        <th>Resume</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
<%
        for (Application app : applications) {
%>
        <tr id="app-row-<%= app.getId() %>">
            <td><%= app.getApplicantName() %></td>
            <td><%= app.getApplicantEmail() %></td>
            <td><a class="resume-link" href="<%= app.getResume() %>" target="_blank">View Resume</a></td>
            <td id="status-<%= app.getId() %>"><%= app.getStatus() %></td>
            <td>
                <button class="btn btn-success btn-sm" onclick="updateStatus('<%= app.getId() %>', 'Accepted')">Accept</button>
                <button class="btn btn-danger btn-sm" onclick="updateStatus('<%= app.getId() %>', 'Rejected')">Reject</button>
            </td>
            
        </tr>
<%
        }
%>
                </tbody>
            </table>
<%
        }
%>
        </td>
    </tr>
<%
    }
    hibSession.close();
%>
        </tbody>
    </table>
<%
        }
    }
%>

</body>
</html>
