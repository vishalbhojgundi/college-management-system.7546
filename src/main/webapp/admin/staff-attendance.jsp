
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.User" %>

<%
    User loggedUser = (User) session.getAttribute("user");

    if (loggedUser == null ||
        !"ADMIN".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String qrToken = (String) request.getAttribute("qrToken");
    String message = (String) request.getAttribute("message");

    List<String[]> attendanceList =
        (List<String[]>) request.getAttribute("attendanceList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Staff Attendance</title>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 25px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
        }

        .card {
            background: white;
            padding: 22px;
            margin-bottom: 22px;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0,0,0,.08);
        }

        h2 {
            color: #183b70;
        }

        button {
            background: #1769aa;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #104d80;
        }

        #qrcode {
            margin-top: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background: #183b70;
            color: white;
        }

        .message {
            color: #c0392b;
            margin-top: 10px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="card">
        <h2>Staff QR Attendance</h2>

        <p>Generate a QR code for staff attendance.</p>

        <form method="post"
              action="<%= request.getContextPath() %>/staff-attendance">

            <input type="hidden" name="action" value="generate">

            <button type="submit">
                Generate QR Code
            </button>

        </form>

        <% if (message != null) { %>
            <p class="message"><%= message %></p>
        <% } %>

        <% if (qrToken != null) { %>

            <h3>Scan this QR code</h3>

            <div id="qrcode"></div>

            <p>QR code validity: 5 minutes.</p>

            <script>
                new QRCode(document.getElementById("qrcode"), {
                    text: "<%= qrToken %>",
                    width: 220,
                    height: 220
                });
            </script>

        <% } %>
    </div>

    <div class="card">

        <h2>Staff Attendance Records</h2>

        <table>
            <thead>
                <tr>
                    <th>Staff Username</th>
                    <th>Date</th>
                    <th>Time</th>
                    <th>Status</th>
                </tr>
            </thead>

            <tbody>

            <% if (attendanceList != null && !attendanceList.isEmpty()) { %>

                <% for (String[] attendance : attendanceList) { %>

                    <tr>
                        <td><%= attendance[0] %></td>
                        <td><%= attendance[1] %></td>
                        <td><%= attendance[2] %></td>
                        <td><%= attendance[3] %></td>
                    </tr>

                <% } %>

            <% } else { %>

                <tr>
                    <td colspan="4">No attendance records found.</td>
                </tr>

            <% } %>

            </tbody>
        </table>

    </div>

</div>

</body>
</html>
