<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
    <title>Job Registration Portal</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9f7fc;
            color: #333;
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

        .container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 60px 80px;
        }
        .left {
            flex: 1;
            padding-right: 40px;
        }
        .left h1 {
            font-size: 40px;
            color: #5a189a;
        }
        .left p {
            font-size: 18px;
            margin: 20px 0;
            color: #555;
        }
        .buttons {
            margin-top: 30px;
        }
        .buttons a {
            background-color: #9d4edd;
            color: white;
            padding: 12px 25px;
            text-decoration: none;
            margin-right: 15px;
            border-radius: 6px;
            font-size: 16px;
        }
        .buttons a:hover {
            background-color: #7b2cbf;
        }

        .right {
            flex: 1;
            text-align: center;
        }
        .right img {
            width: 80%;
            max-width: 400px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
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

    <div class="container">
        <div class="left">
            <h1>Find Jobs. Post Jobs.</h1>
            <p>
                Welcome to the Job Registration Portal.  
                Post freelance or full-time jobs, explore opportunities,  
                and apply with just a few clicks.
            </p>
            <div class="buttons">
                <a href="postJob.jsp">Post a Job</a>
                <a href="viewJobs.jsp">Apply for Jobs</a>
            </div>
        </div>
        <div class="right">
            <img src="images/jobs.jpg" alt="Jobs illustration"/>
        </div>
    </div>
</body>
</html>
