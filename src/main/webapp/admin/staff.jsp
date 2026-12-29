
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

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/module-backgrounds.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">

    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>

    <style>
        .staff-notification {
            display: flex;
            align-items: flex-start;
            gap: 14px;
            padding: 16px 20px;
            margin: 18px 0;
            border: 1px solid;
            border-radius: 10px;
            animation: staffNotificationIn 0.3s ease;
        }

        .staff-notification-icon {
            width: 30px;
            height: 30px;
            min-width: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
            color: white;
            font-size: 17px;
            font-weight: bold;
        }

        .staff-notification-content {
            flex: 1;
        }

        .staff-notification-content strong {
            display: block;
            margin-bottom: 5px;
            font-size: 14px;
        }

        .staff-notification-content p {
            margin: 0;
            font-size: 13px;
            line-height: 1.5;
        }

        .staff-notification-error {
            background: #fff1f1;
            border-color: #efbcbc;
            color: #a52222;
        }

        .staff-notification-error .staff-notification-icon {
            background: #d93636;
        }

        .staff-notification-success {
            background: #edfaf2;
            border-color: #b8e5c8;
            color: #176b3a;
        }

        .staff-notification-success .staff-notification-icon {
            background: #239653;
        }

        .staff-notification-close {
            margin-left: auto;
            border: none;
            background: transparent;
            color: inherit;
            font-size: 20px;
            cursor: pointer;
            padding: 0 4px;
        }

        @keyframes staffNotificationIn {
            from {
                opacity: 0;
                transform: translateY(-8px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>

<body class="app-shell staff-management-page">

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

    String status = request.getParameter("status");

    String errorMessage =
            (String) request.getAttribute("error");

    boolean staffCreated = "created".equals(status);
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <section class="dashboard-heading">

        <div>
            <h2>Staff Management</h2>
            <p>Create and manage staff login accounts.</p>
        </div>

        <span class="badge badge-primary">ADMIN ONLY</span>

    </section>

    <!-- SUCCESS NOTIFICATION -->

    <% if (staffCreated) { %>

        <div class="staff-notification staff-notification-success"
             role="status">

            <span class="staff-notification-icon">&#10003;</span>

            <div class="staff-notification-content">

                <strong>Staff Account Created Successfully!</strong>

                <p>
                    The new staff account has been added successfully.
                </p>

            </div>

            <button type="button"
                    class="staff-notification-close"
                    onclick="this.parentElement.remove()"
                    aria-label="Close notification">

                &times;

            </button>

        </div>

    <% } %>

    <!-- ERROR NOTIFICATION -->

    <% if (errorMessage != null && !errorMessage.trim().isEmpty()) { %>

        <div class="staff-notification staff-notification-error"
             role="alert">

            <span class="staff-notification-icon">!</span>

            <div class="staff-notification-content">

                <strong>Unable to Create Staff Account</strong>

                <p><%= errorMessage %></p>

            </div>

            <button type="button"
                    class="staff-notification-close"
                    onclick="this.parentElement.remove()"
                    aria-label="Close notification">

                &times;

            </button>

        </div>

    <% } %>

    <!-- ADD STAFF -->

    <section class="card">

        <h2>Add Staff Account</h2>

        <p>Create a username and password for a staff member.</p>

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
                Create Staff Account
            </button>

        </form>

    </section>

    <!-- STAFF LIST -->

    <section class="card">

        <h2>Staff Accounts</h2>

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

                        <td>
                            <%= staff.getUserId() %>
                        </td>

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
