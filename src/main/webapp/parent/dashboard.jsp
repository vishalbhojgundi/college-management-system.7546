
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.User" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Parent Dashboard | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">
</head>

<body class="app-shell">

<%
    User user = (session != null)
            ? (User) session.getAttribute("user")
            : null;

    if (user == null || !"PARENT".equals(user.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <section class="dashboard-heading">
        <div>
            <h2>Welcome, <%= user.getUsername() %>!</h2>
            <p>Welcome to the BTVP High School Parent Portal.</p>
        </div>

        <span class="badge badge-primary">PARENT</span>
    </section>

    <section class="card">

        <div class="icon">👨‍👩‍👦</div>

        <h2>Student Academic Information</h2>

        <p>
            Search for your child's student records and weekly-test results.
            You can view information only; editing is not available
            for parent accounts.
        </p>

        <a class="btn"
           href="${pageContext.request.contextPath}/search-student.jsp">
            Search Student
        </a>

    </section>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
