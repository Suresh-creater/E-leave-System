<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - E-Leave System</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%); min-height: 100vh; color: #333; }
        .navbar { background: #3f37c9; color: white; padding: 1rem 2rem; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .navbar-brand { font-size: 1.5rem; font-weight: 600; color: white; text-decoration: none; }
        .nav-links { display: flex; gap: 1.5rem; }
        .nav-links a { color: white; text-decoration: none; transition: all 0.3s; padding: 0.5rem 1rem; border-radius: 5px; }
        .nav-links a:hover { background: rgba(255,255,255,0.1); }
        .container { max-width: 500px; margin: 2rem auto; padding: 0 1rem; }
        .card { background: white; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); padding: 2rem; }
        .form-group { margin-bottom: 1.5rem; }
        .form-group label { display: block; margin-bottom: 0.5rem; font-weight: 500; }
        .form-control { width: 100%; padding: 0.8rem; border: 1px solid #ddd; border-radius: 5px; font-size: 1rem; }
        .btn { padding: 0.8rem 1.5rem; border: none; border-radius: 5px; cursor: pointer; font-size: 1rem; transition: all 0.3s; }
        .btn-primary { background: #4361ee; color: white; }
        .btn-primary:hover { background: #3a56d4; }
        h2 { margin-bottom: 1.5rem; text-align: center; }
        .text-center { text-align: center; }
        .error { color: #e74c3c; margin-top: 1rem; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand">E-Leave System</a>
        <div class="nav-links">
            <a href="register.jsp">Register</a>
        </div>
    </nav>

    <div class="container">
        <div class="card">
            <h2>Login</h2>
            <form action="auth.jsp" method="post">
                <div class="form-group">
                    <label>Email</label>
                    <input type="email" name="email" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="form-group">
                    <label>Login as</label>
                    <select name="role" class="form-control" required>
                        <option value="student">Student</option>
                        <option value="admin">Admin</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-primary" style="width: 100%;">Login</button>
            </form>
            <p class="text-center" style="margin-top: 1rem;">Don't have an account? <a href="register.jsp">Register here</a></p>
            <% if(request.getParameter("error") != null) { %>
                <p class="error text-center">Invalid credentials!</p>
            <% } %>
        </div>
    </div>
</body>
</html>