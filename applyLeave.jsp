<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Apply Leave - E-Leave System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%); min-height: 100vh; color: #333; }
        .navbar { background: #3f37c9; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand { font-size: 1.5rem; font-weight: 600; color: white; text-decoration: none; }
        .nav-links { display: flex; gap: 1.5rem; }
        .nav-links a { color: white; text-decoration: none; transition: all 0.3s; padding: 0.5rem 1rem; border-radius: 5px; }
        .nav-links a:hover { background: rgba(255,255,255,0.1); }
        .container { max-width: 600px; margin: 2rem auto; padding: 0 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 2rem; }
        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; font-weight: 500; }
        .form-control { width: 100%; padding: 0.8rem; border: 1px solid #ddd; border-radius: 5px; font-size: 1rem; }
        textarea.form-control { min-height: 120px; resize: vertical; }
        .btn { padding: 0.8rem 1.5rem; border: none; border-radius: 5px; cursor: pointer; font-size: 1rem; transition: all 0.3s; }
        .btn-primary { background: #4361ee; color: white; }
        .btn-primary:hover { background: #3a56d4; }
        h2 { margin-bottom: 1.5rem; text-align: center; }
        .success { color: #2ecc71; margin-top: 1rem; text-align: center; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand">E-Leave System</a>
        <div class="nav-links">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="myLeaves.jsp">My Leaves</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2>Apply for Leave</h2>
            <form action="processLeave.jsp?action=apply" method="post">
                <input type="hidden" name="student_id" value="<%= session.getAttribute("user_id") %>">
                <input type="hidden" name="student_name" value="<%= session.getAttribute("fullname") %>">
                <input type="hidden" name="year" value="<%= session.getAttribute("year") %>">
                <input type="hidden" name="department" value="<%= session.getAttribute("department") %>">
                
                <div class="form-group">
                    <label>Start Date</label>
                    <input type="date" name="start_date" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>End Date</label>
                    <input type="date" name="end_date" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Reason</label>
                    <textarea name="reason" class="form-control" rows="4" required></textarea>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">Submit Application</button>
            </form>
            <% if(request.getParameter("success") != null) { %>
                <p class="success"><%= request.getParameter("success") %></p>
            <% } %>
        </div>
    </div>
</body>
</html>