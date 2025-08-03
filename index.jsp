<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>E-Leave System - College Leave Management</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        body { 
            background: linear-gradient(135deg, #f5f9ff 0%, #e6f0ff 100%);
            min-height: 100vh;
            color: #2c3e50;
        }
        .navbar {
            background: #3a56d4;
            color: white;
            padding: 1rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 15px rgba(0,0,0,0.1);
        }
        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: 1px;
        }
        .nav-links {
            display: flex;
            gap: 2rem;
        }
        .nav-links a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 0.5rem 1rem;
            border-radius: 5px;
            transition: all 0.3s;
        }
        .nav-links a:hover {
            background: rgba(255,255,255,0.15);
        }
        .hero {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 2rem;
            text-align: center;
        }
        .hero h1 {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            color: #2c3e50;
            background: linear-gradient(90deg, #3a56d4, #4cc9f0);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        .hero p {
            font-size: 1.2rem;
            line-height: 1.6;
            max-width: 800px;
            margin: 0 auto 2rem;
            color: #4a5568;
        }
        .btn {
            display: inline-block;
            padding: 0.8rem 2rem;
            background: #3a56d4;
            color: white;
            border-radius: 50px;
            text-decoration: none;
            font-weight: 600;
            margin: 0 0.5rem;
            transition: all 0.3s;
            border: 2px solid #3a56d4;
        }
        .btn:hover {
            background: transparent;
            color: #3a56d4;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(58, 86, 212, 0.3);
        }
        .btn-outline {
            background: transparent;
            color: #3a56d4;
            border: 2px solid #3a56d4;
        }
        .btn-outline:hover {
            background: #3a56d4;
            color: white;
        }
        .features {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 2rem;
            max-width: 1200px;
            margin: 4rem auto;
            padding: 0 2rem;
        }
        .feature-card {
            background: white;
            border-radius: 10px;
            padding: 2rem;
            width: 300px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: all 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }
        .feature-icon {
            font-size: 2.5rem;
            color: #3a56d4;
            margin-bottom: 1rem;
        }
        .feature-card h3 {
            margin-bottom: 1rem;
            color: #2c3e50;
        }
        .feature-card p {
            color: #718096;
            line-height: 1.6;
        }
        footer {
            background: #2c3e50;
            color: white;
            text-align: center;
            padding: 2rem;
            margin-top: 3rem;
        }
        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                padding: 1rem;
            }
            .nav-links {
                margin-top: 1rem;
            }
            .hero h1 {
                font-size: 2.2rem;
            }
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="index.jsp" class="navbar-brand" style="color:white;">E-Leave System</a>
        <div class="nav-links">
            <a href="login.jsp">Student Login</a>
            <a href="login.jsp">Admin Login</a>
        </div>
    </nav>

    <div class="hero">
        <h1>Streamline Your College Leave Management</h1>
        <p>Our E-Leave System provides a modern, paperless solution for students to request leaves and administrators to manage approvals efficiently. Save time, reduce paperwork, and bring transparency to your institution's leave process.</p>
        <div>
            <a href="login.jsp" class="btn">Get Started</a>
            <a href="register.jsp" class="btn btn-outline">Register Now</a>
        </div>
    </div>

    <div class="features">
        <div class="feature-card">
            <div class="feature-icon">📅</div>
            <h3>Easy Leave Application</h3>
            <p>Students can submit leave requests in just a few clicks with all necessary details, eliminating paper forms and manual processes.</p>
        </div>
        
        <div class="feature-card">
            <div class="feature-icon">⚡</div>
            <h3>Quick Approval Process</h3>
            <p>Administrators can review and approve/reject leave applications instantly with justifications, reducing processing time by 70%.</p>
        </div>
        
        <div class="feature-card">
            <div class="feature-icon">📊</div>
            <h3>Real-time Tracking</h3>
            <p>Both students and faculty can track leave status in real-time, with automatic notifications for important updates.</p>
        </div>
    </div>

    <footer>
        <p>© 2023 College E-Leave System. All rights reserved.</p>
        <p>Designed to simplify academic leave management</p>
    </footer>
</body>
</html>