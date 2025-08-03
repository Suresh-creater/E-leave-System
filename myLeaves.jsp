<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>My Leaves - E-Leave System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%); min-height: 100vh; color: #333; }
        .navbar { background: #3f37c9; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand { font-size: 1.5rem; font-weight: 600; color: white; text-decoration: none; }
        .nav-links { display: flex; gap: 1.5rem; }
        .nav-links a { color: white; text-decoration: none; transition: all 0.3s; padding: 0.5rem 1rem; border-radius: 5px; }
        .nav-links a:hover { background: rgba(255,255,255,0.1); }
        .container { max-width: 1200px; margin: 2rem auto; padding: 0 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 2rem; }
        .table { width: 100%; border-collapse: collapse; margin: 1rem 0; }
        .table th, .table td { padding: 1rem; text-align: left; border-bottom: 1px solid #ddd; }
        .table th { background: #3f37c9; color: white; font-weight: 600; }
        .table tr:nth-child(even) { background: rgba(0,0,0,0.02); }
        .table tr:hover { background: rgba(0,0,0,0.05); }
        .status { display: inline-block; padding: 0.3rem 0.8rem; border-radius: 20px; font-size: 0.85rem; font-weight: 500; }
        .status-pending { background: #f8961e; color: white; }
        .status-approved { background: #4cc9f0; color: white; }
        .status-rejected { background: #f72585; color: white; }
        h2 { margin-bottom: 1.5rem; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand">E-Leave System</a>
        <div class="nav-links">
            <a href="studentDashboard.jsp">Dashboard</a>
            <a href="applyLeave.jsp">Apply Leave</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2>My Leave Applications</h2>
            <table class="table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Start Date</th>
                        <th>End Date</th>
                        <th>Reason</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.jdbc.Driver");
                            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
                            
                            PreparedStatement ps = con.prepareStatement(
                                "SELECT * FROM leaves WHERE student_id=? ORDER BY start_date DESC");
                            ps.setInt(1, (Integer)session.getAttribute("user_id"));
                            
                            ResultSet rs = ps.executeQuery();
                            while(rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getDate("start_date") %></td>
                        <td><%= rs.getDate("end_date") %></td>
                        <td><%= rs.getString("reason") %></td>
                        <td>
                            <span class="status status-<%= rs.getString("status").toLowerCase() %>">
                                <%= rs.getString("status") %>
                            </span>
                        </td>
                    </tr>
                    <%
                            }
                        } catch(Exception e) {
                            out.println(e);
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>