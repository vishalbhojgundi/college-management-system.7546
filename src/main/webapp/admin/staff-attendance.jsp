
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String token = (String) request.getAttribute("token");

    if (token == null) {
        token = request.getParameter("token");
    }

    if (token == null) {
        token = "";
    }

    String message = (String) request.getAttribute("message");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Staff Attendance | BTVP HIGH SCHOOL</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f2f5fa;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 430px;
            margin: 55px auto;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 15px rgba(0,0,0,.10);
        }

        .logo {
            width: 55px;
            height: 55px;
            background: #183b70;
            color: white;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 26px;
            font-weight: bold;
            margin: 0 auto 15px;
        }

        h2 {
            color: #183b70;
            text-align: center;
            margin-bottom: 8px;
        }

        .subtitle {
            color: #718096;
            text-align: center;
            margin-bottom: 25px;
            font-size: 14px;
        }

        label {
            display: block;
            margin-top: 18px;
            font-weight: bold;
            color: #26364b;
        }

        input {
            width: 100%;
            padding: 13px;
            margin-top: 8px;
            border: 1px solid #ccd5e0;
            border-radius: 6px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #1769aa;
        }

        button {
            width: 100%;
            margin-top: 25px;
            padding: 14px;
            background: #1769aa;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #104d80;
        }

        .message {
            margin-top: 20px;
            padding: 12px;
            border-radius: 6px;
            text-align: center;
            background: #edf4ff;
            color: #183b70;
            font-weight: bold;
        }

        .footer {
            text-align: center;
            margin-top: 20px;
            color: #8995a5;
            font-size: 12px;
        }

    </style>

</head>

<body>

<div class="container">

    <div class="card">

        <div class="logo">B</div>

        <h2>Staff Attendance</h2>

        <p class="subtitle">
            Enter your staff login details to mark today's attendance.
        </p>

        <% if (token == null || token.trim().isEmpty()) { %>

            <div class="message">
                Invalid QR code. Please scan the Admin-generated QR code.
            </div>

        <% } else { %>

            <form method="post"
                  action="<%= request.getContextPath() %>/staff-attendance">

                <input type="hidden"
                       name="action"
                       value="mark">

                <input type="hidden"
                       name="token"
                       value="<%= token.replace("&", "&amp;")
                                       .replace("\"", "&quot;")
                                       .replace("<", "&lt;")
                                       .replace(">", "&gt;") %>">

                <label for="username">
                    Staff Username
                </label>

                <input type="text"
                       id="username"
                       name="username"
                       placeholder="Enter username"
                       autocomplete="username"
                       required>

                <label for="password">
                    Password
                </label>

                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter password"
                       autocomplete="current-password"
                       required>

                <button type="submit">
                    Submit Attendance
                </button>

            </form>

        <% } %>

        <% if (message != null) { %>

            <div class="message">
                <%= message %>
            </div>

        <% } %>

    </div>

    <div class="footer">
        BTVP HIGH SCHOOL<br>
        Staff Attendance Management System
    </div>

</div>

</body>
</html>
