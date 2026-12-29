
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
          href="${pageContext.request.contextPath}/css/module-backgrounds.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">

    <style>
        /* Admin dashboard background */
        body.admin-dashboard {
            min-height: 100vh;
            background:
                linear-gradient(
                    rgba(8, 24, 48, 0.48),
                    rgba(8, 24, 48, 0.48)
                ),
                url("${pageContext.request.contextPath}/images/login-background.webp");

            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
        }

        /* Keep dashboard content transparent */
        body.admin-dashboard .dashboard-container {
            background: transparent;
        }

        /* Keep management cards readable */
        body.admin-dashboard .action-card,
        body.admin-dashboard .overview-card {
            background: rgba(255, 255, 255, 0.95);
            border: 1px solid rgba(255, 255, 255, 0.65);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.12);
            backdrop-filter: blur(6px);
        }

        body.admin-dashboard .dashboard-heading {
            color: #ffffff;
        }

        body.admin-dashboard .dashboard-heading h2 {
            color: #ffffff;
        }

        body.admin-dashboard .dashboard-heading p {
            color: #e8eef7;
        }

        body.admin-dashboard .dashboard-heading .badge {
            background: #ffffff;
            color: #17365d;
        }

        @media (max-width: 600px) {
            body.admin-dashboard {
                background-attachment: scroll;
            }
        }
    </style>

</head>

<body class="app-shell admin-dashboard">

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="dashboard-container">

    <!-- Dashboard Heading -->
    <section class="dashboard-heading">

        <div>
            <h2>Welcome, <%= user.getUsername() %>!</h2>

            <p>
                Manage school records, academic activities and staff accounts.
            </p>
        </div>

        <span class="badge badge-primary">ADMINISTRATOR</span>

    </section>


    <!-- Management Modules -->
    <section class="grid-2">

        <!-- Student Management -->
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


        <!-- Course Management -->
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


        <!-- Weekly Test Management -->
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


        <!-- Staff Management -->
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


        <!-- Staff Attendance -->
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


    <!-- School Overview -->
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
