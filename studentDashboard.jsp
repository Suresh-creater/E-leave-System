<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard - E-Leave System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%); min-height: 100vh; color: #333; }
        .navbar { background: #3f37c9; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand { font-size: 1.5rem; font-weight: 600; color: white; text-decoration: none; }
        .nav-links { display: flex; gap: 1.5rem; align-items: center; }
        .nav-links a { color: white; text-decoration: none; transition: all 0.3s; padding: 0.5rem 1rem; border-radius: 5px; }
        .nav-links a:hover { background: rgba(255,255,255,0.1); }
        .container { max-width: 1200px; margin: 2rem auto; padding: 0 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 2rem; margin-bottom: 2rem; }
        .quick-stats { display: flex; gap: 1rem; margin: 2rem 0; }
        .stat-card { background: white; padding: 1.5rem; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); flex: 1; text-align: center; }
        .stat-card h3 { color: #3f37c9; margin-bottom: 0.5rem; }
        .stat-card p { font-size: 2rem; font-weight: bold; color: #4361ee; }
        h2 { margin-bottom: 1rem; }
        p { margin-bottom: 0.5rem; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand">E-Leave System</a>
        <div class="nav-links">
            <span>Welcome, <%= session.getAttribute("fullname") %></span>
            <a href="applyLeave.jsp">Apply Leave</a>
            <a href="myLeaves.jsp">My Leaves</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2>Student Dashboard</h2>
            <p>Welcome to your leave management portal. You can apply for new leaves or check the status of existing applications.</p>
            
            <div class="quick-stats">
                <div class="stat-card">
                    <h3>Pending Leaves</h3>
                    <%
                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
                            
                            PreparedStatement ps = con.prepareStatement(
                                "SELECT COUNT(*) FROM leaves WHERE student_id=? AND status='Pending'");
                            ps.setInt(1, (Integer)session.getAttribute("user_id"));
                            
                            ResultSet rs = ps.executeQuery();
                            if(rs.next()) {
                                out.print("<p>" + rs.getInt(1) + "</p>");
                            }
                        } catch(Exception e) {
                            out.println(e);
                        }
                    %>
                </div>
                <div class="stat-card">
                    <h3>Approved Leaves</h3>
                    <%
                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
                            
                            PreparedStatement ps = con.prepareStatement(
                                "SELECT COUNT(*) FROM leaves WHERE student_id=? AND status='Approved'");
                            ps.setInt(1, (Integer)session.getAttribute("user_id"));
                            
                            ResultSet rs = ps.executeQuery();
                            if(rs.next()) {
                                out.print("<p>" + rs.getInt(1) + "</p>");
                            }
                        } catch(Exception e) {
                            out.println(e);
                        }
                    %>
                </div>
            </div>
        </div>
    </div>
</body>
</html>