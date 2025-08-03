<%@page import="java.sql.*"%>
<%
    String action = request.getParameter("action");
    
    if("apply".equals(action)) {
        // Handle leave application
        int student_id = Integer.parseInt(request.getParameter("student_id"));
        String student_name = request.getParameter("student_name");
        int year = Integer.parseInt(request.getParameter("year"));
        String department = request.getParameter("department");
        String start_date = request.getParameter("start_date");
        String end_date = request.getParameter("end_date");
        String reason = request.getParameter("reason");
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
            
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO leaves(student_id, student_name, year, department, start_date, end_date, reason) " +
                "VALUES (?,?,?,?,?,?,?)");
            ps.setInt(1, student_id);
            ps.setString(2, student_name);
            ps.setInt(3, year);
            ps.setString(4, department);
            ps.setString(5, start_date);
            ps.setString(6, end_date);
            ps.setString(7, reason);
            
            ps.executeUpdate();
            response.sendRedirect("applyLeave.jsp?success=Leave application submitted successfully");
        } catch(Exception e) {
            response.sendRedirect("applyLeave.jsp?error=Database error: " + e.getMessage());
        }
    } else if("approve".equals(action) || "reject".equals(action)) {
        // Handle approval/rejection
        int leave_id = Integer.parseInt(request.getParameter("id"));
        String status = "approve".equals(action) ? "Approved" : "Rejected";
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
            
            PreparedStatement ps = con.prepareStatement(
                "UPDATE leaves SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setInt(2, leave_id);
            
            ps.executeUpdate();
            response.sendRedirect("adminDashboard.jsp?success=Leave "+status.toLowerCase()+" successfully");
        } catch(Exception e) {
            response.sendRedirect("adminDashboard.jsp?error=Database error: " + e.getMessage());
        }
    }
%>