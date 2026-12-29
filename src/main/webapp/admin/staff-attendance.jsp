
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.college.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String qrToken = (String) request.getAttribute("qrToken");
    String message = (String) request.getAttribute("message");

    List<String[]> attendanceList =
        (List<String[]>) request.getAttribute("attendanceList");

    // Use your computer's LAN IP, not localhost.
    String serverHost = "10.170.63.210";

    String attendanceUrl = "";

    if (qrToken != null && !qrToken.trim().isEmpty()) {
        attendanceUrl = "http://" + serverHost
            + ":7546" + request.getContextPath()
            + "/staff-attendance?token=" + qrToken;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Staff Attendance Management | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/style.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/module-backgrounds.css">
    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/admin-ui.css">

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/css/app-shell.css">

    <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

    <style>
        .attendance-page {
            max-width: 1100px;
            margin: 30px auto;
            padding: 20px;
        }

        .attendance-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.07);
        }

        .qr-container {
            text-align: center;
            margin: 25px auto;
        }

        #qrcode {
            display: flex;
            justify-content: center;
            margin: 20px auto;
        }

        .qr-url {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 6px;
            margin-top: 10px;
            word-break: break-all;
        }

        .message {
            padding: 13px;
            margin-bottom: 20px;
            border-radius: 6px;
            background: #eaf3ff;
            color: #183b70;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .attendance-table {
            width: 100%;
            border-collapse: collapse;
        }

        .attendance-table th,
        .attendance-table td {
            padding: 12px;
            border-bottom: 1px solid #e5e7eb;
            text-align: left;
        }

        .attendance-table th {
            background: #f3f6fa;
        }

        .generate-btn {
            border: none;
            cursor: pointer;
        }

        .empty-message {
            text-align: center;
            padding: 20px;
            color: #777;
        }
    </style>
</head>

<body class="app-shell attendance-management-page">

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="attendance-page">

    <h2>Staff Attendance Management</h2>

    <p>Generate today's QR code and manage staff attendance records.</p>

    <% if (message != null) { %>
        <div class="message">
            <%= message %>
        </div>
    <% } %>

    <section class="attendance-card">

        <h3>Generate Staff Attendance QR Code</h3>

        <p>
            Staff members can scan this QR code using their mobile camera
            and enter their login credentials.
        </p>

        <form method="post"
              action="<%= request.getContextPath() %>/staff-attendance">

            <input type="hidden" name="action" value="generate">

            <button type="submit" class="btn generate-btn">
                Generate New QR Code
            </button>

        </form>

        <% if (qrToken != null && !qrToken.trim().isEmpty()) { %>

            <div class="qr-container">

                <h3>Today's Attendance QR Code</h3>

                <div id="qrcode"></div>

                <p>
                    <strong>QR validity: 5 minutes</strong>
                </p>

                <input type="text"
                       class="qr-url"
                       id="attendanceUrl"
                       value="<%= attendanceUrl %>"
                       readonly>

                <button type="button"
                        class="btn"
                        onclick="copyAttendanceUrl()">
                    Copy Attendance URL
                </button>

            </div>

            <script>
               const attendanceUrl =
                   "http://10.250.82.210:7546/college_management_system/staff-attendance?token=<%= qrToken %>";
                new QRCode(document.getElementById("qrcode"), {
                    text: attendanceUrl,
                    width: 220,
                    height: 220,
                    correctLevel: QRCode.CorrectLevel.H
                });

                function copyAttendanceUrl() {
                    const input =
                        document.getElementById("attendanceUrl");

                    input.select();
                    input.setSelectionRange(0, 99999);

                    navigator.clipboard.writeText(input.value)
                        .then(() => alert("Attendance URL copied!"))
                        .catch(() => alert("Please copy the URL manually."));
                }
            </script>

        <% } %>

    </section>

    <section class="attendance-card">

        <h3>Staff Attendance Records</h3>

        <div class="table-wrapper">

            <table class="attendance-table">

                <thead>
                    <tr>
                        <th>Sl. No.</th>
                        <th>Staff Username</th>
                        <th>Attendance Date</th>
                        <th>Check-in Time</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>

                <%
                    if (attendanceList != null && !attendanceList.isEmpty()) {

                        int count = 1;

                        for (String[] record : attendanceList) {
                %>

                    <tr>
                        <td><%= count++ %></td>
                        <td><%= record[0] %></td>
                        <td><%= record[1] %></td>
                        <td><%= record[2] %></td>
                        <td><%= record[3] %></td>
                    </tr>

                <%
                        }

                    } else {
                %>

                    <tr>
                        <td colspan="5" class="empty-message">
                            No staff attendance records found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </section>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
