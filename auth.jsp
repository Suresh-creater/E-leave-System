<%@page import="java.sql.*"%>
<%
    String action = request.getParameter("action");
    
    if("register".equals(action)) {
        // Handle registration
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        int year = Integer.parseInt(request.getParameter("year"));
        String department = request.getParameter("department");
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
            
            // Check if email exists
            PreparedStatement check = con.prepareStatement("SELECT * FROM users WHERE email=?");
            check.setString(1, email);
            ResultSet rs = check.executeQuery();
            
            if(rs.next()) {
                response.sendRedirect("register.jsp?error=Email already exists");
            } else {
                // Insert new user
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO users(fullname, email, password, year, department, role) VALUES (?,?,?,?,?,'student')");
                ps.setString(1, fullname);
                ps.setString(2, email);
                ps.setString(3, password);
                ps.setInt(4, year);
                ps.setString(5, department);
                ps.executeUpdate();
                response.sendRedirect("login.jsp?success=Registration successful! Please login.");
            }
        } catch(Exception e) {
            response.sendRedirect("register.jsp?error=Database error: " + e.getMessage());
        }
    } else {
        // Handle login
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/eleave_system", "root", "2004");
            
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=? AND role=?");
            ps.setString(1, email);
            ps.setString(2, password);
            ps.setString(3, role);
            
            ResultSet rs = ps.executeQuery();
            
            if(rs.next()) {
                session.setAttribute("user_id", rs.getInt("id"));
                session.setAttribute("fullname", rs.getString("fullname"));
                session.setAttribute("email", email);
                session.setAttribute("year", rs.getInt("year"));
                session.setAttribute("department", rs.getString("department"));
                session.setAttribute("role", role);
                
                if("student".equals(role)) {
                    response.sendRedirect("studentDashboard.jsp");
                } else {
                    response.sendRedirect("adminDashboard.jsp");
                }
            } else {
                response.sendRedirect("login.jsp?error=1");
            }
        } catch(Exception e) {
            response.sendRedirect("login.jsp?error=2");
        }
    }
%>