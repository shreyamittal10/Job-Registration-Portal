<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Apply for Job</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 40px;
            background: #fdfdff;
        }
        .form-container {
            max-width: 500px;
            margin: 0 auto;
            background: #fff;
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
        input, textarea {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #ddd;
            margin-bottom: 16px;
            font-size: 14px;
        }
        button {
            background: #9271f4;
            color: white;
            font-weight: bold;
            border: none;
            padding: 12px;
            width: 100%;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }
        button:hover {
            background: #6d28d9;
        }

        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }
        .modal-content {
            background: white;
            margin: 15% auto;
            padding: 20px;
            border-radius: 12px;
            text-align: center;
            width: 300px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.3);
        }
        .modal-content h3 {
            margin: 0;
            color: #6d28d9;
        }
    </style>
</head>
<body>
    <div class="form-container">
        <h2>Apply for Job</h2>
        <form action="applyJob" method="post"> 
            <input type="hidden" name="jobId" value="<%= request.getParameter("jobId") %>">

            <label for="applicantName">Name</label>
            <input type="text" id="applicantName" name="applicantName" required>

            <label for="applicantEmail">Email</label>
            <input type="email" id="applicantEmail" name="applicantEmail" required>

            <label for="resume">Resume (text or link)</label>
            <textarea id="resume" name="resume" rows="4" required></textarea>

            <button type="submit">Submit Application</button>
        </form>
    </div>

    <div id="successModal" class="modal">
        <div class="modal-content">
            <h3>✅ Application Submitted Successfully!</h3>
        </div>
    </div>

    <script>

        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get("applied") === "true") {
            document.getElementById("successModal").style.display = "block";
            setTimeout(() => {
                document.getElementById("successModal").style.display = "none";
                window.location.href = "viewJobs.jsp";
            }, 2000);
        }
    </script>
</body>
</html>
