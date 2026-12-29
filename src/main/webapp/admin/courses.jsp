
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
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/module-backgrounds.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app-shell.css">

    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>
</head>

<body class="app-shell course-management-page">

<%
    User user = (User) session.getAttribute("user");

    if (user == null ||
        !("ADMIN".equals(user.getRole()) || "STAFF".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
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
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <section class="dashboard-heading">
        <div>
            <h2>📚 Course Management</h2>
            <p>Add and manage school courses.</p>
        </div>
        <span class="badge badge-primary">COURSE MANAGEMENT</span>
    </section>

    <% if (courseMessage != null) { %>
        <div class="alert alert-<%= courseMessageType %>" role="alert">
            <strong><%= courseMessage %></strong>
        </div>
    <% } %>

    <section class="card">
        <h2>➕ Add Course</h2>
        <p>Add a new course to the school database.</p>

        <form action="${pageContext.request.contextPath}/course" method="post">

            <input type="hidden" name="action" value="add">

            <div class="form-grid">

                <div class="form-group">
                    <label for="courseId">Course ID</label>
                    <input type="text"
                           id="courseId"
                           name="courseId"
                           placeholder="Example: CS01"
                           required>
                </div>

                <div class="form-group">
                    <label for="courseName">Course Name</label>
                    <input type="text"
                           id="courseName"
                           name="courseName"
                           placeholder="Example: Computer Science"
                           required>
                </div>

            </div>

            <button type="submit" class="btn">➕ Add Course</button>

        </form>
    </section>

    <section class="card">
        <h2>📋 All Courses</h2>
        <p>Available courses in the school.</p>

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
                        <td><strong><%= c.getCourseId() %></strong></td>
                        <td><%= c.getCourseName() %></td>
                        <td>
                            <a class="btn btn-danger delete-btn"
                               data-confirm="Delete this course?"
                               href="${pageContext.request.contextPath}/course?action=delete&amp;courseId=<%= java.net.URLEncoder.encode(c.getCourseId(), "UTF-8") %>">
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
