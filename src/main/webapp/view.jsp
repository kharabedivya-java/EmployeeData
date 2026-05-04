<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Employee Details View</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        padding: 20px;
    }

    .card-container {
        background: rgba(255, 255, 255, 0.95);
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 20px 60px rgba(0,0,0,0.3);
        width: 100%;
        max-width: 500px;
        backdrop-filter: blur(10px);
        animation: fadeInUp 0.6s ease-out;
    }

    h2 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
        font-size: 28px;
        font-weight: 600;
    }

    .detail-row {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #eee;
    }

    .detail-row:last-child {
        border-bottom: none;
    }

    .detail-label {
        color: #666;
        font-weight: 500;
        font-size: 15px;
    }

    .detail-value {
        color: #333;
        font-weight: 600;
        font-size: 16px;
    }

    .back-btn {
        display: block;
        width: 100%;
        padding: 14px;
        margin-top: 30px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        text-align: center;
        text-decoration: none;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .back-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
    }

    .icon {
        display: inline-block;
        width: 30px;
        height: 30px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        color: white;
        text-align: center;
        line-height: 30px;
        margin-right: 10px;
        font-size: 14px;
    }

    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    @media (max-width: 600px) {
        .card-container {
            padding: 25px;
            margin: 10px;
        }
        h2 { font-size: 24px; }
    }

    @media (max-width: 400px) {
        body { padding: 10px; }
        .card-container { padding: 20px; }
        h2 { font-size: 20px; }
    }
</style>
</head>
<body>

    <div class="card-container">
        <h2>Employee Details</h2>
        
        <div class="detail-row">
            <span class="detail-label"><span class="icon">👤</span>Emp Name</span>
            <span class="detail-value"><%= request.getParameter("Ename") != null ? request.getParameter("Ename") : "N/A" %></span>
        </div>
        
        <div class="detail-row">
            <span class="detail-label"><span class="icon">🆔</span>Emp ID</span>
            <span class="detail-value"><%= request.getParameter("EId") != null ? request.getParameter("EId") : "N/A" %></span>
        </div>
        
        <div class="detail-row">
            <span class="detail-label"><span class="icon">💰</span>Emp Salary</span>
            <span class="detail-value">₹ <%= request.getParameter("ESal") != null ? request.getParameter("ESal") : "N/A" %></span>
        </div>
        
        <div class="detail-row">
            <span class="detail-label"><span class="icon">⭐</span>Emp Experience</span>
            <span class="detail-value"><%= request.getParameter("EmpExp") != null ? request.getParameter("EmpExp") : "N/A" %> Years</span>
        </div>

        <a href="input.html" class="back-btn">← Back to Form</a>
    </div>

</body>
</html>