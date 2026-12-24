<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>

<%
User user = (User) session.getAttribute("user");

if (user == null || !"ADMIN".equals(user.getRole())) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
}

String qrToken = (String) request.getAttribute("qrToken");

List<String[]> attendanceList =
        (List<String[]>) request.getAttribute("attendanceList");

String status = request.getParameter("status");
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <div class="page-header">
        <div>
            <h2>Staff Attendance</h2>
            <p>Generate a QR code and manage staff attendance.</p>
        </div>
    </div>

    <% if ("error".equals(status)) { %>
        <div class="alert alert-danger">
            Unable to generate QR code. Please try again.
        </div>
    <% } %>

    <section class="card" style="padding:25px; margin-bottom:25px;">

        <h3>Generate Attendance QR Code</h3>

        <p>
            Click the button to generate a QR code.
            Staff members can scan it within 5 minutes.
        </p>

        <form method="post"
              action="<%= request.getContextPath() %>/staff-attendance">

            <input type="hidden" name="action" value="generate">

            <button type="submit" class="btn btn-primary">
                Generate QR Code
            </button>

        </form>

        <% if (qrToken != null && !qrToken.isEmpty()) { %>

            <hr>

            <h3>Scan this QR code</h3>

            <div id="attendanceQr"
                 style="width:250px; margin:20px auto;">
            </div>

            <p style="text-align:center;">
                <strong>QR code expires after 5 minutes.</strong>
            </p>

            <script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>

            <script>
                new QRCode(
                    document.getElementById("attendanceQr"),
                    {
                        text: "<%= qrToken %>",
                        width: 250,
                        height: 250
                    }
                );
            </script>

        <% } %>

    </section>

    <section class="card" style="padding:25px;">

        <h3>Attendance Records</h3>

        <div class="table-wrapper">

            <table>

                <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Staff Username</th>
                        <th>Date</th>
                        <th>Attendance Time</th>
                        <th>Status</th>
                    </tr>
                </thead>

                <tbody>

                <% if (attendanceList != null && !attendanceList.isEmpty()) { %>

                    <% for (String[] record : attendanceList) { %>

                        <tr>
                            <td><%= record[0] %></td>
                            <td><%= record[1] %></td>
                            <td><%= record[2] %></td>
                            <td><%= record[3] %></td>
                            <td><%= record[4] %></td>
                        </tr>

                    <% } %>

                <% } else { %>

                    <tr>
                        <td colspan="5" style="text-align:center;">
                            No attendance records found.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

    </section>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>