
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="com.college.model.Student" %>
<%@ page import="com.college.model.WeeklyTest" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Search Student | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/app-shell.css">

    <style>
        .student-detail-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 15px;
            margin-top: 18px;
        }

        .detail-item {
            padding: 13px 15px;
            border: 1px solid #e0e7f1;
            border-radius: 9px;
            background: #f8faff;
        }

        .detail-item strong {
            display: block;
            margin-bottom: 4px;
            color: #718198;
            font-size: 11px;
            text-transform: uppercase;
        }

        .detail-item span {
            color: #17365d;
            font-weight: 650;
        }

        .result-pass {
            padding: 5px 11px;
            border-radius: 20px;
            background: #e5f7eb;
            color: #18743b;
            font-weight: 750;
        }

        .result-fail {
            padding: 5px 11px;
            border-radius: 20px;
            background: #ffebeb;
            color: #b42323;
            font-weight: 750;
        }

        @media(max-width:600px) {
            .student-detail-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body class="app-shell">

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="container">

    <section class="dashboard-heading">

        <div>
            <h2>🔍 Search Student</h2>
            <p>Find student details and view academic performance.</p>
        </div>

        <span class="badge badge-primary">STUDENT SEARCH</span>

    </section>

    <!-- SEARCH FORM -->

    <section class="card">

        <h2>Search Student Records</h2>

        <form action="${pageContext.request.contextPath}/searchStudent"
              method="get">

            <div class="form-group">

                <label for="keyword">
                    Registration Number or Student Name
                </label>

                <input id="keyword"
                       type="text"
                       name="keyword"
                       placeholder="Enter registration number or name">

            </div>

            <button type="submit" class="btn">
                🔍 Search
            </button>

        </form>

    </section>

    <%
        List<Student> results =
            (List<Student>) request.getAttribute("results");

        Student student =
            (Student) request.getAttribute("student");

        List<WeeklyTest> tests =
            (List<WeeklyTest>) request.getAttribute("tests");
    %>

    <!-- SEARCH RESULTS -->

    <% if (results != null) { %>

        <section class="card">

            <h2>📋 Search Results</h2>

            <% if (results.isEmpty()) { %>

                <p>No students found.</p>

            <% } else { %>

                <div class="table-wrapper">

                    <table>

                        <thead>
                            <tr>
                                <th>Registration No.</th>
                                <th>Name</th>
                                <th>Course</th>
                                <th>Class</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody>

                        <% for (Student s : results) { %>

                            <tr>

                                <td><%= s.getRegNo() %></td>

                                <td><%= s.getName() %></td>

                                <td><%= s.getCourseName() %></td>

                                <td><%= s.getClassNo() %></td>

                                <td>
                                    <a class="btn"
                                       href="${pageContext.request.contextPath}/searchStudent?regNo=<%= URLEncoder.encode(s.getRegNo(), "UTF-8") %>">
                                        View Details
                                    </a>
                                </td>

                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

            <% } %>

        </section>

    <% } %>

    <!-- STUDENT DETAILS -->

    <% if (student != null) { %>

        <section class="card">

            <h2>👨‍🎓 Student Details</h2>

            <div class="student-detail-grid">

                <div class="detail-item">
                    <strong>Registration Number</strong>
                    <span><%= student.getRegNo() %></span>
                </div>

                <div class="detail-item">
                    <strong>Student Name</strong>
                    <span><%= student.getName() %></span>
                </div>

                <div class="detail-item">
                    <strong>Course</strong>
                    <span><%= student.getCourseName() %></span>
                </div>

                <div class="detail-item">
                    <strong>Class</strong>
                    <span><%= student.getClassNo() %></span>
                </div>

                <div class="detail-item">
                    <strong>Gender</strong>
                    <span><%= student.getGender() %></span>
                </div>

                <div class="detail-item">
                    <strong>Village</strong>
                    <span><%= student.getVillege() %></span>
                </div>

                <div class="detail-item">
                    <strong>Pincode</strong>
                    <span><%= student.getPincode() %></span>
                </div>

                <div class="detail-item">
                    <strong>State</strong>
                    <span><%= student.getState() %></span>
                </div>

            </div>

        </section>

        <!-- WEEKLY TEST RESULTS -->

        <section class="card">

            <h2>📝 Weekly Test Results</h2>

            <% if (tests == null || tests.isEmpty()) { %>

                <p>No test records yet.</p>

            <% } else { %>

                <div class="table-wrapper">

                    <table>

                        <thead>
                            <tr>
                                <th>Test ID</th>
                                <th>Marks</th>
                                <th>Result</th>
                            </tr>
                        </thead>

                        <tbody>

                        <% for (WeeklyTest t : tests) { %>

                            <tr>

                                <td><%= t.getTestId() %></td>

                                <td><%= t.getMarks() %> / 100</td>

                                <td>
                                    <% if (t.getMarks() < 40) { %>
                                        <span class="result-fail">FAIL</span>
                                    <% } else { %>
                                        <span class="result-pass">PASS</span>
                                    <% } %>
                                </td>

                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

            <% } %>

        </section>

    <% } else if (request.getParameter("regNo") != null) { %>

        <section class="card">
            <p>Student not found.</p>
        </section>

    <% } %>

</main>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
