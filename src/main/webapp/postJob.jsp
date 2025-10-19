<%@ page contentType="text/html; charset=UTF-8" %>

<html>
<head>
    <title>Post a Job</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: #fdfdff;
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
            width: 50%;
            margin: 50px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #6d28d9;
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
            display: block;
            margin: 12px 0 6px;
            color: #333;
        }

        input, textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 8px;
            margin-bottom: 16px;
            font-size: 14px;
        }

        input[type="submit"] {
            background: #8b48c7;
            color: white;
            font-weight: bold;
            cursor: pointer;
            border: none;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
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

    <div class="container">
        <h2>Post a New Job</h2>
        <form action="saveJob" method="post">
            <label for="title">Job Title</label>
            <input type="text" name="title" required/>

            <label for="description">Description</label>
            <textarea name="description" rows="4" required></textarea>

            <label for="responsibilities">Responsibilities</label>
            <textarea name="responsibilities" rows="4" placeholder="List the key responsibilities..." required></textarea>

            <label for="category">Category</label>
            <select name="category" required>
                <option value="IT">IT</option>
                <option value="Marketing">Marketing</option>
                <option value="Design">Design</option>
                <option value="Finance">Finance</option>
            </select>

            <label for="location">Location</label>
            <input type="text" name="location" required/>

            <label for="salary">Salary</label>
            <input type="number" step="0.01" name="salary" required/>

            <label for="deadline">Application Deadline</label>
            <input type="date" name="deadline" required/>

            <label for="experience">Experience Required</label>
            <input type="text" name="experience" placeholder="e.g. 2 years"/>

            <label for="contactEmail">Contact Email</label>
            <input type="email" name="contactEmail" required/>

            <input type="submit" value="Post Job"/>
        </form>
    </div>

<div id="toast" style="
    visibility: hidden;
    opacity: 0;
    min-width: 320px;
    background-color: #28a745;
    color: #fff;
    text-align: center;
    border-radius: 8px;
    padding: 14px 20px;
    position: fixed;
    z-index: 9999;
    left: 50%;
    top: 20px;
    transform: translateX(-50%);
    font-size: 16px;
    box-shadow: 0px 6px 18px rgba(0,0,0,0.18);
    transition: opacity 0.25s ease, transform 0.25s ease;
">
    ✅ Job posted successfully!
</div>

<script>
    window.onload = function () {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get("posted") === "true") {
            const toast = document.getElementById('toast');
            toast.style.visibility = 'visible';
            toast.style.opacity = '1';
            toast.style.transform = 'translateX(-50%) translateY(0)';
            setTimeout(() => {
                toast.style.opacity = '0';
                toast.style.visibility = 'hidden';
            }, 2500);
        }
    }
</script>


</body>
    
</html>
