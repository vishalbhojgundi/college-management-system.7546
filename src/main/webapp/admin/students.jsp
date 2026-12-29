
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.Student" %>
<%@ page import="com.college.model.Course" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Management | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">
          <link rel="stylesheet"
                href="${pageContext.request.contextPath}/css/module-backgrounds.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">
    <script src="${pageContext.request.contextPath}/js/script.js" defer></script>

    <style>
        .students-page {
            max-width: 1320px;
        }

        .student-page-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 24px;
        }

        .student-page-heading h2 {
            margin: 0 0 6px;
            color: var(--navy);
            font-size: 28px;
            font-weight: 750;
        }

        .student-page-heading p {
            margin: 0;
            color: var(--muted);
        }

        .role-badge {
            display: inline-flex;
            align-items: center;
            padding: 8px 13px;
            border-radius: 30px;
            background: #eaf1ff;
            color: #214f9b;
            font-size: 12px;
            font-weight: 800;
        }

        /* Summary cards */

        .student-summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 18px;
            margin-bottom: 24px;
        }

        .student-summary-card {
            display: flex;
            align-items: center;
            gap: 15px;
            min-width: 0;
            padding: 20px;
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 12px;
            box-shadow: var(--shadow);
        }

        .summary-icon {
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #eaf1ff;
            font-size: 23px;
        }

        .summary-label {
            margin: 0 0 3px;
            color: var(--muted);
            font-size: 12px;
            font-weight: 600;
        }

        .summary-value {
            margin: 0;
            color: var(--navy);
            font-size: 25px;
            font-weight: 800;
            line-height: 1.3;
        }

        /* General panels */

        .student-panel {
            min-width: 0;
            margin-bottom: 24px;
            padding: 24px;
            background: #fff;
            border: 1px solid var(--border);
            border-radius: 14px;
            box-shadow: var(--shadow);
        }

        .student-panel-heading {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 20px;
        }

        .student-panel-heading h3 {
            margin: 0 0 7px;
            color: #142b4a;
            font-size: 20px;
            font-weight: 750;
        }

        .student-panel-heading p {
            margin: 0;
            color: var(--muted);
            font-size: 13px;
            line-height: 1.6;
        }

        /* Professional student form */

        .student-form-panel {
            padding: 30px;
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            box-shadow: 0 8px 28px rgba(15, 35, 70, 0.07);
        }

        .student-form-panel .student-panel-heading {
            align-items: center;
            padding-bottom: 22px;
            margin-bottom: 26px;
            border-bottom: 1px solid #e8edf5;
        }

        .student-form-panel .student-panel-heading h3 {
            margin: 0 0 8px;
            color: #142b4a;
            font-size: 23px;
            font-weight: 750;
            letter-spacing: -0.4px;
        }

        .student-form-panel .student-panel-heading p {
            margin: 0;
            color: #718096;
            font-size: 14px;
            line-height: 1.6;
        }

        .student-form-panel .class-badge {
            padding: 8px 12px;
            border: 1px solid #d5e3ff;
            background: #eff5ff;
            color: #2458a6;
            letter-spacing: 0.4px;
        }

        .student-form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 23px 26px;
            margin-bottom: 28px;
        }

        .student-form-grid > div {
            min-width: 0;
        }

        .student-form-grid label {
            display: block;
            margin-bottom: 9px;
            color: #263b55;
            font-size: 13px;
            font-weight: 700;
        }

        .student-form-grid input,
        .student-form-grid select {
            box-sizing: border-box;
            display: block;
            width: 100%;
            min-height: 48px;
            padding: 12px 14px;
            border: 1px solid #d5deea;
            border-radius: 9px;
            outline: none;
            background: #fff;
            color: #1e293b;
            font-family: inherit;
            font-size: 14px;
            transition: border-color .2s ease,
                        box-shadow .2s ease,
                        background-color .2s ease;
        }

        .student-form-grid input::placeholder {
            color: #9aa8ba;
        }

        .student-form-grid input:hover,
        .student-form-grid select:hover {
            border-color: #a8bad4;
        }

        .student-form-grid input:focus,
        .student-form-grid select:focus {
            border-color: #2868d7;
            box-shadow: 0 0 0 4px rgba(40, 104, 215, .11);
        }

        .student-form-grid input[readonly] {
            background: #f1f5f9;
            color: #64748b;
            cursor: not-allowed;
        }

        .student-form-actions {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 12px;
            padding-top: 22px;
            border-top: 1px solid #e8edf5;
        }

        .student-form-actions .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            box-sizing: border-box;
            min-height: 46px;
            padding: 12px 21px;
            border: 1px solid transparent;
            border-radius: 9px;
            font-family: inherit;
            font-size: 14px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: background-color .2s ease,
                        transform .2s ease,
                        box-shadow .2s ease;
        }

        .student-form-actions .btn:not(.btn-secondary) {
            background: #2868d7;
            color: #fff;
            box-shadow: 0 4px 10px rgba(40, 104, 215, .18);
        }

        .student-form-actions .btn:not(.btn-secondary):hover {
            background: #1e54b5;
            box-shadow: 0 6px 14px rgba(40, 104, 215, .25);
            transform: translateY(-1px);
        }

        .student-form-actions .btn-secondary {
            border-color: #d9e2ee;
            background: #fff;
            color: #263b55;
        }

        .student-form-actions .btn-secondary:hover {
            background: #f1f5f9;
            border-color: #bdcadd;
        }

        /* Records panel and class filter */

        .records-panel {
            padding: 0;
            overflow: hidden;
        }

        .records-panel-heading {
            padding: 24px 24px 16px;
        }

        .records-panel-heading .student-panel-heading {
            margin-bottom: 0;
        }

        .records-count {
            display: inline-flex;
            align-items: center;
            padding: 7px 11px;
            border-radius: 7px;
            background: #edf2f9;
            color: var(--navy);
            font-size: 12px;
            font-weight: 750;
            white-space: nowrap;
        }

        .student-filter-panel {
            margin: 0 24px 20px;
            padding: 17px;
            border: 1px solid var(--border);
            border-radius: 9px;
            background: #f8faff;
        }

        .student-filter-form {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .student-filter-form label {
            margin: 0;
            color: var(--navy);
            font-weight: 750;
        }

        .student-filter-form select {
            box-sizing: border-box;
            width: min(280px, 100%);
            min-height: 40px;
            padding: 9px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            background: #fff;
            color: var(--text);
            font: inherit;
        }

        .filter-hint {
            margin-left: auto;
            color: var(--muted);
            font-size: 12px;
        }

        /* Responsive student table */

        .student-table-wrapper {
            width: 100%;
            overflow-x: auto;
            border-top: 1px solid var(--border);
        }

        .student-table {
            width: 100%;
            min-width: 1050px;
            border-collapse: collapse;
            background: #fff;
            font-size: 13px;
        }

        .student-table thead {
            background: #edf2f9;
        }

        .student-table th {
            padding: 14px 13px;
            color: var(--navy);
            text-align: left;
            white-space: nowrap;
            font-weight: 750;
        }

        .student-table td {
            padding: 13px;
            border-top: 1px solid #eaf0f6;
            vertical-align: middle;
        }

        .student-table tbody tr:hover {
            background: #f8faff;
        }

        .student-regno {
            color: var(--navy);
            font-weight: 750;
            white-space: nowrap;
        }

        .student-name {
            color: #243247;
            font-weight: 650;
        }

        .class-badge {
            display: inline-block;
            padding: 5px 9px;
            border-radius: 20px;
            background: #eaf1ff;
            color: #214f9b;
            font-size: 11px;
            font-weight: 800;
            white-space: nowrap;
        }

        .student-actions {
            display: flex;
            align-items: center;
            flex-wrap: wrap;
            gap: 6px;
        }

        .student-actions form {
            display: inline;
            margin: 0;
        }

        .student-actions .btn {
            min-height: 32px;
            padding: 6px 10px;
            font-size: 12px;
            white-space: nowrap;
            cursor: pointer;
        }

        .empty-students {
            padding: 42px 20px !important;
            text-align: center;
            color: var(--muted);
        }

        .empty-students strong {
            display: block;
            margin-bottom: 6px;
            color: var(--navy);
            font-size: 16px;
        }

        .records-footer {
            padding: 14px 24px;
            border-top: 1px solid var(--border);
            background: #fafcff;
            color: var(--muted);
            font-size: 12px;
        }

        /* Responsive layout */

        @media (max-width: 850px) {
            .student-summary-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }

        @media (max-width: 650px) {
            .student-form-panel {
                padding: 20px;
                border-radius: 12px;
            }

            .student-form-panel .student-panel-heading h3 {
                font-size: 20px;
            }

            .student-form-grid {
                grid-template-columns: minmax(0, 1fr);
                gap: 19px;
            }

            .student-form-actions {
                align-items: stretch;
                flex-direction: column;
            }

            .student-form-actions .btn {
                width: 100%;
            }
        }

        @media (max-width: 600px) {
            .students-page {
                width: calc(100% - 24px);
                margin-top: 18px;
            }

            .student-page-heading h2 {
                font-size: 23px;
            }

            .student-summary-grid {
                grid-template-columns: 1fr;
            }

            .student-panel {
                padding: 17px;
            }

            .student-form-panel {
                padding: 20px;
            }

            .records-panel {
                padding: 0;
            }

            .records-panel-heading {
                padding: 18px 17px 14px;
            }

            .student-filter-panel {
                margin: 0 17px 16px;
                padding: 14px;
            }

            .student-filter-form {
                align-items: stretch;
                flex-direction: column;
            }

            .student-filter-form select {
                width: 100%;
            }

            .filter-hint {
                margin-left: 0;
            }

            .records-footer {
                padding: 13px 17px;
            }
        }

        @media print {
            header,
            .student-form-panel,
            .student-filter-panel,
            .student-actions,
            .no-print {
                display: none !important;
            }

            body {
                background: #fff;
            }

            .student-panel {
                box-shadow: none;
            }

            .records-panel {
                border: 0;
            }

            .student-table {
                min-width: 0;
                font-size: 10px;
            }
        }

        /* Student management notifications */
        .student-notification {
            display: flex; align-items: flex-start; justify-content: space-between;
            gap: 14px; margin: 0 0 22px; padding: 16px 18px;
            border: 1px solid transparent; border-radius: 11px;
            box-shadow: 0 4px 14px rgba(15, 35, 70, 0.05);
            transition: opacity .25s ease, transform .25s ease;
        }
        .student-notification-success { color: #17633a; background: #effaf3; border-color: #b9e7c9; }
        .student-notification-error { color: #9f2525; background: #fff1f1; border-color: #f2c2c2; }
        .student-notification-warning { color: #80530b; background: #fff8e8; border-color: #f1dda9; }
        .student-notification strong { display: block; margin-bottom: 3px; font-size: 14px; }
        .student-notification p { margin: 0; font-size: 13px; }
        .student-notification-close {
            flex: 0 0 auto; border: 0; padding: 0 3px; background: transparent;
            color: inherit; font-size: 21px; line-height: 1; cursor: pointer;
        }
        .student-notification.is-hiding { opacity: 0; transform: translateY(-6px); }

    </style>
</head>

<body class="app-shell student-management-page">

<%
    User user = (session != null)
            ? (User) session.getAttribute("user")
            : null;

    if (user == null
            || !("ADMIN".equals(user.getRole())
            || "STAFF".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Student> students =
            (List<Student>) request.getAttribute("students");

    List<Course> courses =
            (List<Course>) request.getAttribute("courses");

    Student editStudent =
            (Student) request.getAttribute("editStudent");

    boolean isEdit = editStudent != null;

    String selectedClass = request.getParameter("classNo");

    if (selectedClass == null || selectedClass.trim().isEmpty()) {
        Object selected = request.getAttribute("selectedClass");
        selectedClass = selected == null ? "all" : selected.toString();
    }

    int studentCount = students == null ? 0 : students.size();
    int courseCount = courses == null ? 0 : courses.size();

    String roleLabel = "ADMIN".equals(user.getRole()) ? "ADMIN" : "STAFF";
    String dashboardPath = "ADMIN".equals(user.getRole()) ? "admin" : "staff";

    String csrfToken = (String) request.getAttribute("csrfToken");
    if (csrfToken == null) {
        csrfToken = "";
    }

    String notificationStatus = request.getParameter("status");
    String notificationTitle = null;
    String notificationMessage = null;
    String notificationClass = "student-notification-success";

    if ("added".equals(notificationStatus)) {
        notificationTitle = "Success!";
        notificationMessage = "Student added successfully!";
    } else if ("duplicate".equals(notificationStatus)) {
        notificationTitle = "Duplicate Registration Number";
        notificationMessage = "Registration number already exists!";
        notificationClass = "student-notification-error";
    } else if ("deleted".equals(notificationStatus)) {
        notificationTitle = "Success!";
        notificationMessage = "Student deleted successfully!";
    } else if ("deleteFailed".equals(notificationStatus)) {
        notificationTitle = "Delete Failed";
        notificationMessage = "Student could not be deleted. The record may no longer exist.";
        notificationClass = "student-notification-error";
    } else if ("invalid".equals(notificationStatus)) {
        notificationTitle = "Invalid Details";
        notificationMessage = "Please check the entered details.";
        notificationClass = "student-notification-warning";
    } else if ("updated".equals(notificationStatus)) {
        notificationTitle = "Success!";
        notificationMessage = "Student details updated successfully!";
    }
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container students-page">

    <!-- PAGE TITLE -->
    <section class="student-page-heading">
        <div>
            <h2>Student Management</h2>
            <p>Manage student profiles, academic details and class-wise records.</p>
        </div>

        <span class="role-badge">● <%= roleLabel %> ACCESS</span>
    </section>

    <% if (notificationMessage != null) { %>
        <div id="studentNotification"
             class="student-notification <%= notificationClass %>"
             role="status" aria-live="polite">
            <div>
                <strong><%= notificationTitle %></strong>
                <p><%= notificationMessage %></p>
            </div>
            <button type="button" class="student-notification-close"
                    aria-label="Close notification"
                    onclick="dismissStudentNotification()">×</button>
        </div>
    <% } %>

    <!-- SUMMARY CARDS -->
    <section class="student-summary-grid">

        <div class="student-summary-card">
            <div class="summary-icon">👨‍🎓</div>
            <div>
                <p class="summary-label">Students Displayed</p>
                <p class="summary-value"><%= studentCount %></p>
            </div>
        </div>

        <div class="student-summary-card">
            <div class="summary-icon">📚</div>
            <div>
                <p class="summary-label">Available Courses</p>
                <p class="summary-value"><%= courseCount %></p>
            </div>
        </div>

        <div class="student-summary-card">
            <div class="summary-icon">🏫</div>
            <div>
                <p class="summary-label">Classes Managed</p>
                <p class="summary-value">4</p>
            </div>
        </div>

    </section>

    <!-- ADD / EDIT STUDENT FORM -->
    <section class="student-panel student-form-panel">

        <div class="student-panel-heading">
            <div>
                <h3>
                    <%= isEdit ? "✏️ Edit Student Details" : "＋ Add New Student" %>
                </h3>

                <p>
                    <%= isEdit
                            ? "Update the selected student's information."
                            : "Enter the student's academic and personal information." %>
                </p>
            </div>

            <% if (isEdit) { %>
                <span class="class-badge">EDITING RECORD</span>
            <% } %>
        </div>

        <form action="${pageContext.request.contextPath}/student"
              method="post">

            <input type="hidden"
                   name="action"
                   value="<%= isEdit ? "update" : "add" %>">

            <div class="student-form-grid">

                <div>
                    <label for="regNo">Registration Number *</label>
                    <input id="regNo"
                           type="text"
                           name="regNo"
                           value="<%= isEdit ? editStudent.getRegNo() : "" %>"
                           <%= isEdit ? "readonly" : "" %>
                           placeholder="e.g. BTVP2026STD01"
                           maxlength="20"
                           required>
                </div>

                <div>
                    <label for="name">Student Name *</label>
                    <input id="name"
                           type="text"
                           name="name"
                           value="<%= isEdit ? editStudent.getName() : "" %>"
                           placeholder="Enter full name"
                           maxlength="20"
                           required>
                </div>

                <div>
                    <label for="studentClass">Class *</label>
                    <select id="studentClass" name="classNo" required>
                        <option value="">Select class</option>

                        <% for (int c = 7; c <= 10; c++) { %>
                            <option value="<%= c %>"
                                <%= isEdit && editStudent.getClassNo() == c
                                        ? "selected" : "" %>>
                                Class <%= c %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div>
                    <label for="courseId">Course *</label>
                    <select id="courseId" name="courseId" required>
                        <option value="">Select course</option>

                        <% if (courses != null) {
                            for (Course c : courses) { %>
                                <option value="<%= c.getCourseId() %>"
                                    <%= isEdit
                                            && c.getCourseId() != null
                                            && c.getCourseId().equals(editStudent.getCourseId())
                                            ? "selected" : "" %>>
                                    <%= c.getCourseName() %>
                                    (<%= c.getCourseId() %>)
                                </option>
                        <%  }
                        } %>
                    </select>
                </div>

                <div>
                    <label for="gender">Gender *</label>
                    <select id="gender" name="gender" required>
                        <option value="">Select gender</option>

                        <option value="Male"
                            <%= isEdit && "Male".equals(editStudent.getGender())
                                    ? "selected" : "" %>>
                            Male
                        </option>

                        <option value="Female"
                            <%= isEdit && "Female".equals(editStudent.getGender())
                                    ? "selected" : "" %>>
                            Female
                        </option>

                        <option value="Other"
                            <%= isEdit && "Other".equals(editStudent.getGender())
                                    ? "selected" : "" %>>
                            Other
                        </option>
                    </select>
                </div>

                <div>
                    <label for="villege">Village *</label>
                    <input id="villege"
                           type="text"
                           name="villege"
                           value="<%= isEdit ? editStudent.getVillege() : "" %>"
                           placeholder="Enter village"
                           maxlength="20"
                           required>
                </div>

                <div>
                    <label for="pincode">Pincode *</label>
                    <input id="pincode"
                           type="number"
                           name="pincode"
                           value="<%= isEdit ? editStudent.getPincode() : "" %>"
                           placeholder="Enter 6-digit pincode"
                           min="100000"
                           max="999999"
                           required>
                </div>

                <div>
                    <label for="state">State *</label>
                    <input id="state"
                           type="text"
                           name="state"
                           value="<%= isEdit ? editStudent.getState() : "Karnataka" %>"
                           placeholder="Enter state"
                           maxlength="20"
                           required>
                </div>

            </div>

            <div class="student-form-actions">

                <button type="submit" class="btn">
                    <%= isEdit ? "Save Student Changes" : "＋ Add Student" %>
                </button>

                <% if (isEdit) { %>
                    <a class="btn btn-secondary"
                       href="${pageContext.request.contextPath}/student">
                        Cancel
                    </a>
                <% } else { %>
                    <button type="reset" class="btn btn-secondary">
                        Clear Form
                    </button>
                <% } %>

            </div>
        </form>
    </section>

    <!-- STUDENT RECORDS -->
    <section class="student-panel records-panel">

        <div class="records-panel-heading">
            <div class="student-panel-heading">
                <div>
                    <h3>Student Records</h3>
                    <p>View and manage student details by class.</p>
                </div>

                <span class="records-count">
                    <%= studentCount %> record(s)
                </span>
            </div>
        </div>

        <!-- CLASS FILTER -->
        <div class="student-filter-panel">
            <form action="${pageContext.request.contextPath}/student"
                  method="get"
                  class="student-filter-form">

                <label for="classFilter">Filter by class</label>

                <select name="classNo"
                        id="classFilter"
                        onchange="this.form.submit()">

                    <option value="all"
                        <%= "all".equals(selectedClass) ? "selected" : "" %>>
                        All Classes
                    </option>

                    <% for (int c = 7; c <= 10; c++) { %>
                        <option value="<%= c %>"
                            <%= String.valueOf(c).equals(selectedClass)
                                    ? "selected" : "" %>>
                            Class <%= c %>
                        </option>
                    <% } %>
                </select>

                <noscript>
                    <button type="submit" class="btn">Apply Filter</button>
                </noscript>

                <span class="filter-hint">
                    Classes 7–10 · Student directory
                </span>
            </form>
        </div>

        <!-- RESPONSIVE STUDENT TABLE -->
        <div class="student-table-wrapper">
            <table class="student-table">

                <thead>
                    <tr>
                        <th>Registration No.</th>
                        <th>Student Name</th>
                        <th>Class</th>
                        <th>Course</th>
                        <th>Gender</th>
                        <th>Village</th>
                        <th>Pincode</th>
                        <th>State</th>
                        <th>Actions</th>
                    </tr>
                </thead>

                <tbody>

                <% if (students == null || students.isEmpty()) { %>
                    <tr>
                        <td colspan="9" class="empty-students">
                            <strong>No students found</strong>
                            Try selecting another class or add a student using
                            the form above.
                        </td>
                    </tr>

                <% } else {
                    for (Student s : students) { %>

                        <tr>
                            <td class="student-regno">
                                <%= s.getRegNo() %>
                            </td>

                            <td class="student-name">
                                <%= s.getName() %>
                            </td>

                            <td>
                                <span class="class-badge">
                                    Class <%= s.getClassNo() %>
                                </span>
                            </td>

                            <td>
                                <%= s.getCourseName() == null
                                        ? s.getCourseId()
                                        : s.getCourseName() %>
                            </td>

                            <td><%= s.getGender() %></td>
                            <td><%= s.getVillege() %></td>
                            <td><%= s.getPincode() %></td>
                            <td><%= s.getState() %></td>

                            <td>
                                <div class="student-actions">

                                    <a class="btn btn-secondary"
                                       href="${pageContext.request.contextPath}/student?action=edit&amp;regNo=<%= URLEncoder.encode(s.getRegNo(), "UTF-8") %>">
                                        Edit
                                    </a>

                                    <!-- Secure deletion form -->
                                    <form action="${pageContext.request.contextPath}/student"
                                          method="post"
                                          onsubmit="return confirm('Are you sure you want to delete this student? This action cannot be undone.');">

                                        <input type="hidden"
                                               name="action"
                                               value="delete">

                                        <input type="hidden"
                                               name="regNo"
                                               value="<%= s.getRegNo() == null ? "" : s.getRegNo().replace("&", "&amp;").replace("\"", "&quot;").replace("<", "&lt;").replace(">", "&gt;") %>">

                                        <input type="hidden"
                                               name="csrfToken"
                                               value="<%= csrfToken %>">

                                        <button type="submit"
                                                class="btn btn-danger">
                                            Delete
                                        </button>
                                    </form>

                                </div>
                            </td>
                        </tr>

                    <% }
                } %>

                </tbody>
            </table>
        </div>

        <div class="records-footer">
            BTVP HIGH SCHOOL · Student Management
            <span style="float:right;">Role: <%= roleLabel %></span>
        </div>

    </section>
</main>


<script>
    function dismissStudentNotification() {
        const notification = document.getElementById("studentNotification");
        if (!notification) return;
        notification.classList.add("is-hiding");
        window.setTimeout(function () {
            notification.remove();
        }, 250);
    }

    window.addEventListener("DOMContentLoaded", function () {
        if (document.getElementById("studentNotification")) {
            window.setTimeout(dismissStudentNotification, 5000);
        }
    });
</script>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
