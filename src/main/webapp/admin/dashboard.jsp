
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.User" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">
</head>

<body class="app-shell">

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="dashboard-container">

    <section class="dashboard-heading">

        <div>
            <h2>Welcome, <%= user.getUsername() %>!</h2>
            <p>
                Manage school records, academic activities and staff accounts.
            </p>
        </div>

        <span class="badge badge-primary">ADMINISTRATOR</span>

    </section>

    <section class="grid-2">

        <article class="action-card">
            <div class="icon">👨‍🎓</div>
            <h3>Student Management</h3>
            <p>
                Add students, update details, filter by class
                and manage student records.
            </p>
            <a class="btn"
               href="${pageContext.request.contextPath}/student">
                Manage Students
            </a>
        </article>

        <article class="action-card">
            <div class="icon">📚</div>
            <h3>Course Management</h3>
            <p>
                View and manage courses configured in the school database.
            </p>
            <a class="btn"
               href="${pageContext.request.contextPath}/course">
                Manage Courses
            </a>
        </article>

        <article class="action-card">
            <div class="icon">📝</div>
            <h3>Weekly Test Management</h3>
            <p>
                Enter class-wise marks, review test records
                and check PASS/FAIL results.
            </p>
            <a class="btn"
               href="${pageContext.request.contextPath}/weeklytest">
                Manage Weekly Tests
            </a>
        </article>

        <article class="action-card">
            <div class="icon">👨‍🏫</div>
            <h3>Staff Management</h3>
            <p>
                Create and manage staff login accounts and access.
            </p>
            <a class="btn"
               href="${pageContext.request.contextPath}/staff-management">
                Manage Staff
            </a>
        </article>

        <!-- NEW STAFF ATTENDANCE CARD -->
        <article class="action-card">
            <div class="icon">📷</div>
            <h3>Staff Attendance</h3>
            <p>
                Generate QR codes, record staff attendance
                and view daily attendance records.
            </p>
            <a class="btn"
               href="${pageContext.request.contextPath}/staff-attendance">
                Manage Attendance
            </a>
        </article>

    </section>

    <section class="card overview-card">

        <h2>School Management Overview</h2>

        <p>
            Use the modules above to manage student information,
            courses, assessments, staff accounts and attendance.
        </p>

        <div class="grid-3">

            <div>
                <span class="badge">Classes 7–10</span>
                <p>Organize student records by class.</p>
            </div>

            <div>
                <span class="badge">Weekly Assessments</span>
                <p>Record marks and review academic performance.</p>
            </div>

            <div>
                <span class="badge">Staff Attendance</span>
                <p>Manage staff attendance using QR codes.</p>
            </div>

        </div>

    </section>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
