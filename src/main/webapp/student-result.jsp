
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.Student" %>
<%@ page import="com.college.model.WeeklyTest" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Student Academic Report | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            background: #f1f5fb;
            color: #26364b;
            font-family: "Segoe UI", Arial, sans-serif;
        }

        .report-container {
            max-width: 1050px;
            margin: 35px auto;
            padding: 0 20px;
        }

        /* Header */
        .report-header {
            background: linear-gradient(135deg, #12345a, #2563a6);
            color: white;
            padding: 25px 35px;
            border-radius: 16px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            box-shadow: 0 8px 25px rgba(20, 50, 90, 0.15);
        }

        .school-name {
            font-size: 23px;
            font-weight: 800;
            letter-spacing: 1px;
        }

        .school-subtitle {
            margin-top: 5px;
            color: #dbeafe;
            font-size: 13px;
        }

        .report-tag {
            background: rgba(255,255,255,0.15);
            border: 1px solid rgba(255,255,255,0.3);
            padding: 9px 16px;
            border-radius: 30px;
            font-size: 12px;
            font-weight: 700;
        }

        /* Title */
        .report-title {
            margin: 30px 0 20px;
        }

        .report-title h1 {
            margin: 0;
            font-size: 27px;
            color: #183b63;
        }

        .report-title p {
            color: #718096;
            margin-top: 8px;
        }

        /* Common cards */
        .report-card {
            background: white;
            border: 1px solid #e2eaf3;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 18px rgba(30, 55, 90, 0.05);
        }

        .section-heading {
            font-size: 19px;
            color: #183b63;
            margin: 0 0 20px;
            padding-bottom: 13px;
            border-bottom: 1px solid #edf1f6;
        }

        /* Student profile */
        .student-profile {
            display: flex;
            align-items: center;
            gap: 20px;
            background: linear-gradient(135deg, #eef5ff, #f8fbff);
            border: 1px solid #dce9fa;
            border-radius: 14px;
            padding: 22px;
        }

        .student-avatar {
            width: 75px;
            height: 75px;
            min-width: 75px;
            border-radius: 50%;
            background: #dbeafe;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 38px;
        }

        .student-profile h2 {
            margin: 0 0 8px;
            color: #173b65;
            font-size: 23px;
        }

        .student-profile p {
            margin: 0;
            color: #64748b;
            font-size: 14px;
        }

        /* Student information */
        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 15px;
        }

        .info-box {
            padding: 15px;
            background: #f8fafc;
            border: 1px solid #e8eef5;
            border-radius: 10px;
        }

        .info-label {
            display: block;
            color: #718096;
            font-size: 12px;
            margin-bottom: 7px;
        }

        .info-value {
            color: #243b53;
            font-size: 15px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        /* Performance summary */
        .summary-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 15px;
            margin-bottom: 22px;
        }

        .summary-box {
            background: #f8fafc;
            border: 1px solid #e5edf6;
            border-radius: 12px;
            padding: 18px;
            text-align: center;
        }

        .summary-label {
            color: #718096;
            font-size: 12px;
            margin-bottom: 8px;
        }

        .summary-value {
            color: #174779;
            font-size: 25px;
            font-weight: 800;
        }

        /* Marks table */
        .table-wrapper {
            width: 100%;
            overflow-x: auto;
        }

        .result-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 450px;
        }

        .result-table th {
            background: #173e68;
            color: white;
            padding: 15px;
            text-align: left;
            font-size: 13px;
        }

        .result-table td {
            padding: 15px;
            border-bottom: 1px solid #e9eef5;
            font-size: 14px;
        }

        .result-table tbody tr:hover {
            background: #f7faff;
        }

        .marks-value {
            font-weight: 800;
            color: #183b63;
        }

        .status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 30px;
            font-size: 11px;
            font-weight: 800;
        }

        .pass {
            background: #dcfce7;
            color: #15803d;
        }

        .fail {
            background: #fee2e2;
            color: #b91c1c;
        }

        /* Empty state */
        .empty-state {
            text-align: center;
            padding: 35px 15px;
            background: #f8fafc;
            border-radius: 12px;
        }

        .empty-icon {
            font-size: 42px;
            margin-bottom: 10px;
        }

        .empty-state h3 {
            color: #183b63;
        }

        .empty-state p {
            color: #718096;
        }

        /* Buttons */
        .report-actions {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 12px;
            margin: 25px 0 35px;
        }

        .report-btn {
            display: inline-block;
            padding: 12px 22px;
            border: none;
            border-radius: 9px;
            background: #2563a6;
            color: white;
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            cursor: pointer;
            transition: 0.2s;
        }

        .report-btn:hover {
            background: #174779;
            color: white;
            transform: translateY(-2px);
        }

        .secondary-btn {
            background: #64748b;
        }

        .secondary-btn:hover {
            background: #475569;
        }

        /* Footer */
        .report-footer {
            text-align: center;
            color: #8290a3;
            font-size: 13px;
            padding: 15px;
        }

        /* Student not found */
        .not-found {
            text-align: center;
            padding: 55px 20px;
        }

        .not-found-icon {
            font-size: 55px;
        }

        /* Print */
        .print-header {
            display: none;
        }

        @media print {
            @page {
                size: A4;
                margin: 15mm;
            }

            body {
                background: white !important;
                color: black !important;
                font-size: 12px;
            }

            .no-print,
            .report-actions {
                display: none !important;
            }

            .report-container {
                max-width: 100%;
                margin: 0;
                padding: 0;
            }

            .print-header {
                display: block !important;
                text-align: center;
                margin-bottom: 20px;
            }

            .report-header {
                background: white !important;
                color: black !important;
                border: 1px solid #ccc;
                box-shadow: none;
            }

            .school-subtitle {
                color: #555 !important;
            }

            .report-card,
            .student-profile {
                box-shadow: none;
                break-inside: avoid;
                page-break-inside: avoid;
            }

            .result-table th {
                background: #e8edf4 !important;
                color: black !important;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }

            .status {
                border: 1px solid #aaa;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }

            .report-footer {
                display: none;
            }
        }

        @media (max-width: 600px) {
            .report-container {
                margin: 18px auto;
                padding: 0 12px;
            }

            .report-header {
                padding: 20px;
            }

            .school-name {
                font-size: 19px;
            }

            .report-title h1 {
                font-size: 22px;
            }

            .report-card {
                padding: 17px;
            }

            .student-profile {
                align-items: flex-start;
                padding: 16px;
            }

            .student-avatar {
                width: 55px;
                height: 55px;
                min-width: 55px;
                font-size: 28px;
            }

            .student-profile h2 {
                font-size: 19px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .summary-grid {
                gap: 8px;
            }

            .summary-box {
                padding: 12px 5px;
            }

            .summary-value {
                font-size: 20px;
            }
        }
    </style>
</head>

<body class="app-shell">

<header class="app-header">
    <a class="app-brand"
       href="${pageContext.request.contextPath}/index.jsp">
        <span class="brand-logo">B</span>
        <span>BTVP HIGH SCHOOL</span>
    </a>

    <nav class="app-navigation" aria-label="Main navigation">
        <a href="${pageContext.request.contextPath}/index.jsp">Home</a>
        <a href="${pageContext.request.contextPath}/index.jsp#student-search">Search Student</a>
        <a href="${pageContext.request.contextPath}/login.jsp">Admin / Staff Login</a>
    </nav>
</header>


<%
    Student student =
            (Student) request.getAttribute("student");

    List<WeeklyTest> tests =
            (List<WeeklyTest>) request.getAttribute("tests");
%>

<main class="report-container">

<%
    if (student == null) {
%>

    <div class="report-card not-found">
        <div class="not-found-icon">🔍</div>
        <h2>Student Not Found</h2>
        <p>No student record was found for the registration number you entered.</p>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="report-btn">
            ← Search Again
        </a>
    </div>

<%
    } else {
%>

    <!-- Print heading -->
    <div class="print-header">
        <h1>BTVP HIGH SCHOOL</h1>
        <h2>Student Academic Report</h2>
        <p>Registration Number: <strong><%= student.getRegNo() %></strong></p>
    </div>

    <!-- School header -->
    <header class="report-header no-print">
        <div>
            <div class="school-name">🎓 BTVP HIGH SCHOOL</div>
            <div class="school-subtitle">Student Academic Performance Report</div>
        </div>

        <div class="report-tag">OFFICIAL STUDENT REPORT</div>
    </header>

    <!-- Report title -->
    <div class="report-title">
        <h1>🎓 Student Academic Report</h1>
        <p>Complete academic information and weekly test performance.</p>
    </div>

    <!-- Student profile -->
    <section class="report-card">
        <div class="student-profile">
            <div class="student-avatar">👨‍🎓</div>

            <div>
                <h2><%= student.getName() %></h2>
                <p>
                    Registration Number:
                    <strong><%= student.getRegNo() %></strong>
                </p>
            </div>
        </div>
    </section>

    <!-- Student information -->
    <section class="report-card">

        <h2 class="section-heading">📋 Student Information</h2>

        <div class="info-grid">

            <div class="info-box">
                <span class="info-label">Registration Number</span>
                <span class="info-value"><%= student.getRegNo() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Student Name</span>
                <span class="info-value"><%= student.getName() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Class</span>
                <span class="info-value"><%= student.getClassNo() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Course</span>
                <span class="info-value"><%= student.getCourseName() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Gender</span>
                <span class="info-value"><%= student.getGender() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Village</span>
                <span class="info-value"><%= student.getVillege() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">Pincode</span>
                <span class="info-value"><%= student.getPincode() %></span>
            </div>

            <div class="info-box">
                <span class="info-label">State</span>
                <span class="info-value"><%= student.getState() %></span>
            </div>

        </div>
    </section>

    <!-- Weekly test results -->
    <section class="report-card">

        <h2 class="section-heading">📊 Weekly Test Results</h2>

<%
        if (tests == null || tests.isEmpty()) {
%>

        <div class="empty-state">
            <div class="empty-icon">📝</div>
            <h3>No Test Records</h3>
            <p>No weekly test records are available for this student.</p>
        </div>

<%
        } else {

            int totalMarks = 0;
            int passCount = 0;
            int failCount = 0;

            for (WeeklyTest test : tests) {
                totalMarks += test.getMarks();

                if (test.getMarks() < 40) {
                    failCount++;
                } else {
                    passCount++;
                }
            }

            int totalTests = tests.size();
            double average = (double) totalMarks / totalTests;
%>

        <!-- Performance summary -->
        <div class="summary-grid">

            <div class="summary-box">
                <div class="summary-label">Total Tests</div>
                <div class="summary-value"><%= totalTests %></div>
            </div>

            <div class="summary-box">
                <div class="summary-label">Average Marks</div>
                <div class="summary-value"><%= String.format("%.1f", average) %>%</div>
            </div>

            <div class="summary-box">
                <div class="summary-label">Passed Tests</div>
                <div class="summary-value"><%= passCount %></div>
            </div>

        </div>

        <!-- Marks table -->
        <div class="table-wrapper">
            <table class="result-table">

                <thead>
                    <tr>
                        <th>Test ID</th>
                        <th>Marks</th>
                        <th>Result</th>
                    </tr>
                </thead>

                <tbody>

<%
            for (WeeklyTest test : tests) {
%>

                    <tr>
                        <td>
                            <strong><%= test.getTestId() %></strong>
                        </td>

                        <td>
                            <span class="marks-value">
                                <%= test.getMarks() %> / 100
                            </span>
                        </td>

                        <td>
<%
                if (test.getMarks() < 40) {
%>
                            <span class="status fail">❌ FAIL</span>
<%
                } else {
%>
                            <span class="status pass">✅ PASS</span>
<%
                }
%>
                        </td>
                    </tr>

<%
            }
%>

                </tbody>
            </table>
        </div>

        <p style="margin-top:18px; color:#718096; font-size:13px;">
            <strong>Total Marks:</strong>
            <%= totalMarks %> / <%= totalTests * 100 %>
            &nbsp; | &nbsp;
            <strong>Failed Tests:</strong>
            <%= failCount %>
        </p>

<%
        }
%>

    </section>

    <!-- Actions -->
    <div class="report-actions no-print">

        <button type="button"
                class="report-btn"
                onclick="window.print();">
            🖨 Print / Save PDF
        </button>

        <a href="${pageContext.request.contextPath}/index.jsp"
           class="report-btn secondary-btn">
            ← Search Another Student
        </a>

    </div>

<%
    }
%>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
