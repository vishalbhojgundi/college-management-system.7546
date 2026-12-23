
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.Course" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Course Management | BTVP HIGH SCHOOL</title>

    <!-- Existing project styles -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">

    <!-- Common application design - MUST BE LAST -->
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">

    <script src="${pageContext.request.contextPath}/js/script.js"
            defer></script>
</head>

<body class="app-shell">

<%
    User user = (User) session.getAttribute("user");

    if (user == null ||
        !("ADMIN".equals(user.getRole()) ||
          "STAFF".equals(user.getRole()))) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );
        return;
    }

    List<Course> courses =
        (List<Course>) request.getAttribute("courses");

    String courseMessage =
        (String) session.getAttribute("courseMessage");

    String courseMessageType =
        (String) session.getAttribute("courseMessageType");

    session.removeAttribute("courseMessage");
    session.removeAttribute("courseMessageType");

    String dashboardPath =
        "ADMIN".equals(user.getRole())
        ? "/admin/dashboard.jsp"
        : "/staff/dashboard.jsp";
%>

<!-- ================= HEADER ================= -->

<header>

    <h1>BTVP HIGH SCHOOL</h1>

    <nav>

        <a href="${pageContext.request.contextPath}<%= dashboardPath %>">
            Dashboard
        </a>

        <a href="${pageContext.request.contextPath}/student">
            Students
        </a>

        <a href="${pageContext.request.contextPath}/course">
            Courses
        </a>

        <a href="${pageContext.request.contextPath}/weeklytest">
            Weekly Tests
        </a>

        <% if ("ADMIN".equals(user.getRole())) { %>

            <a href="${pageContext.request.contextPath}/staff-management">
                Staff
            </a>

        <% } %>

        <a href="${pageContext.request.contextPath}/logout">
            Logout
        </a>

    </nav>

</header>

<!-- ================= MAIN CONTENT ================= -->

<main class="container">

    <!-- PAGE HEADING -->

    <section class="dashboard-heading">

        <div>

            <h2>📚 Course Management</h2>

            <p>
                Add, view and manage courses configured in the school.
            </p>

        </div>

        <span class="badge badge-primary">
            <%= user.getRole() %>
        </span>

    </section>

    <!-- ================= NOTIFICATION ================= -->

    <% if (courseMessage != null) { %>

        <div class="alert alert-<%= courseMessageType %>">

            <strong>
                <%= courseMessage %>
            </strong>

        </div>

    <% } %>

    <!-- ================= ADD COURSE ================= -->

    <section class="card">

        <h2>➕ Add New Course</h2>

        <p>
            Enter the course ID and course name below.
        </p>

        <form action="${pageContext.request.contextPath}/course"
              method="post">

            <input type="hidden"
                   name="action"
                   value="add">

            <div class="form-grid">

                <div class="form-group">

                    <label for="courseId">
                        Course ID
                    </label>

                    <input
                        type="text"
                        id="courseId"
                        name="courseId"
                        placeholder="Example: CS01"
                        required>

                </div>

                <div class="form-group">

                    <label for="courseName">
                        Course Name
                    </label>

                    <input
                        type="text"
                        id="courseName"
                        name="courseName"
                        placeholder="Example: Computer Science"
                        required>

                </div>

            </div>

            <button type="submit" class="btn">
                ➕ Add Course
            </button>

        </form>

    </section>

    <!-- ================= COURSE LIST ================= -->

    <section class="card">

        <h2>📋 All Courses</h2>

        <p>
            Available courses in the school database.
        </p>

        <div class="table-wrapper">

            <table>

                <thead>

                    <tr>
                        <th>Course ID</th>
                        <th>Course Name</th>
                        <th>Action</th>
                    </tr>

                </thead>

                <tbody>

                <% if (courses == null || courses.isEmpty()) { %>

                    <tr>

                        <td colspan="3" style="text-align:center;">
                            No courses found.
                        </td>

                    </tr>

                <% } else {

                    for (Course c : courses) { %>

                    <tr>

                        <td>
                            <strong>
                                <%= c.getCourseId() %>
                            </strong>
                        </td>

                        <td>
                            <%= c.getCourseName() %>
                        </td>

                        <td>

                            <a
                                class="btn btn-danger delete-btn"
                                data-confirm="Delete this course?"
                                href="${pageContext.request.contextPath}/course?action=delete&courseId=<%= c.getCourseId() %>">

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

<!-- ================= COMMON FOOTER ================= -->

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
