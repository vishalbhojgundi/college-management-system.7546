
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Staff Management | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app-shell.css">

    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
</head>

<body class="app-shell">

<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"ADMIN".equals(admin.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<User> staffList =
        (List<User>) request.getAttribute("staffList");

    if (staffList == null) {
        staffList = new ArrayList<>();
    }
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <section class="dashboard-heading">
        <div>
            <h2>👨‍🏫 Staff Management</h2>
            <p>Create and manage staff login accounts.</p>
        </div>

        <span class="badge badge-primary">ADMIN ONLY</span>
    </section>

    <!-- ADD STAFF -->

    <section class="card">

        <h2>➕ Add Staff Account</h2>

        <p>Create a username and password for a staff member.</p>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error" role="alert">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <form action="${pageContext.request.contextPath}/staff-management"
              method="post">

            <div class="form-grid">

                <div class="form-group">
                    <label for="username">Staff Username</label>
                    <input type="text"
                           id="username"
                           name="username"
                           placeholder="Enter username"
                           autocomplete="off"
                           required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Enter password"
                           required>
                </div>

            </div>

            <button type="submit" class="btn">
                👨‍🏫 Create Staff Account
            </button>

        </form>

    </section>

    <!-- STAFF LIST -->

    <section class="card">

        <h2>📋 Staff Accounts</h2>

        <p>Staff members currently registered in the system.</p>

        <div class="table-wrapper">

            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Username</th>
                        <th>Role</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                <% if (staffList.isEmpty()) { %>

                    <tr>
                        <td colspan="4" style="text-align:center;">
                            No staff accounts found.
                        </td>
                    </tr>

                <% } else {
                    for (User staff : staffList) { %>

                    <tr>
                        <td><%= staff.getUserId() %></td>

                        <td>
                            <strong><%= staff.getUsername() %></strong>
                        </td>

                        <td>
                            <span class="badge badge-success">
                                <%= staff.getRole() %>
                            </span>
                        </td>

                        <td>
                            <a class="btn btn-danger delete-btn"
                               data-confirm="Are you sure you want to delete this staff account?"
                               href="${pageContext.request.contextPath}/staff-management?action=delete&amp;userId=<%= staff.getUserId() %>">
                                Delete
                            </a>
                        </td>
                    </tr>

                <%  }
                   } %>

                </tbody>
            </table>

        </div>

    </section>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
