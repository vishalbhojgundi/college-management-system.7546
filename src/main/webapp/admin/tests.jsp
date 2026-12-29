
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.college.model.WeeklyTest" %>
<%@ page import="com.college.model.Student" %>
<%@ page import="com.college.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Set" %>
<%@ page import="java.util.TreeSet" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Weekly Tests | BTVP HIGH SCHOOL</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/admin-ui.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/module-backgrounds.css">
    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/app-shell.css">
</head>

<body class="app-shell weekly-test-page">

<%
    User user = (session != null)
            ? (User) session.getAttribute("user")
            : null;

    if (user == null ||
            !("ADMIN".equals(user.getRole()) ||
              "STAFF".equals(user.getRole()))) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<WeeklyTest> tests =
            (List<WeeklyTest>) request.getAttribute("tests");

    List<WeeklyTest> allTests =
            (List<WeeklyTest>) request.getAttribute("allTests");

    List<Student> students =
            (List<Student>) request.getAttribute("students");

    Set<String> availableTests =
            (Set<String>) request.getAttribute("availableTests");

    String selectedClass =
            (String) request.getAttribute("selectedClass");

    String testIdValue =
            (String) request.getAttribute("testId");

    String filterClass =
            (String) request.getAttribute("filterClass");

    String filterTestId =
            (String) request.getAttribute("filterTestId");

    String status = request.getParameter("status");

    if (selectedClass == null) selectedClass = "";
    if (testIdValue == null) testIdValue = "";

    if (filterClass == null || filterClass.trim().isEmpty()) {
        filterClass = "all";
    }

    if (filterTestId == null || filterTestId.trim().isEmpty()) {
        filterTestId = "all";
    }

    if (availableTests == null) {
        availableTests = new TreeSet<>();

        if (allTests != null) {
            for (WeeklyTest t : allTests) {
                if ("all".equals(filterClass)
                        || String.valueOf(t.getClassNo()).equals(filterClass)) {
                    if (t.getTestId() != null) {
                        availableTests.add(t.getTestId());
                    }
                }
            }
        }
    }

    int selectedClassNo = 0;
    boolean validSelectedClass = false;

    try {
        selectedClassNo = Integer.parseInt(selectedClass);
        validSelectedClass =
                selectedClassNo >= 7 && selectedClassNo <= 10;
    } catch (Exception ignored) {
        validSelectedClass = false;
    }

    String safeTestId = testIdValue
            .replace("&", "&amp;")
            .replace("\"", "&quot;")
            .replace("<", "&lt;")
            .replace(">", "&gt;");

    int recordCount = tests == null ? 0 : tests.size();
%>

<%@ include file="/WEB-INF/jspf/app-header.jspf" %>

<main class="weekly-page">

    <!-- PAGE HEADING -->
    <section class="weekly-page-header">
        <div>
            <h2>Weekly Test Management</h2>
            <p>Manage class-wise marks and review saved test records.</p>
        </div>

        <span class="grading-info">
            PASS: 40–100 &nbsp;·&nbsp; FAIL: 0–39
        </span>
    </section>

    <!-- STATUS MESSAGES -->
    <% if ("saved".equals(status)) { %>

        <div class="status-message status-success">
            Marks saved successfully. Existing marks were updated and blank marks were skipped.
        </div>

    <% } else if ("saveFailed".equals(status)) { %>

        <div class="status-message status-error">
            Marks could not be saved. Please check the server console and database connection.
        </div>

    <% } else if ("invalidClass".equals(status)
            || "invalidInput".equals(status)
            || "invalidMarks".equals(status)) { %>

        <div class="status-message status-error">
            Invalid input. Select a class from 7 to 10 and enter marks between 0 and 100.
        </div>

    <% } else if ("noStudents".equals(status) || "noMarks".equals(status)) { %>

        <div class="status-message">
            Select a class and enter at least one student's marks before saving.
        </div>

    <% } %>

    <!-- CLASS-WISE MARKS ENTRY -->
    <section class="weekly-card entry-card">

        <h2 class="weekly-card-title">
            Class-wise Marks Entry
        </h2>

        <p class="weekly-card-description">
            Enter a test name and select a class to load students for marks entry.
        </p>

        <form action="${pageContext.request.contextPath}/weeklytest"
              method="get">

            <div class="entry-grid">

                <div class="field">
                    <label for="testId">Test Name / Test ID</label>

                    <input type="text"
                           id="testId"
                           name="testId"
                           maxlength="20"
                           value="<%= safeTestId %>"
                           placeholder="Example: Class7-First week Test"
                           required>
                </div>

                <div class="field">
                    <label for="classNo">Select Class</label>

                    <select id="classNo" name="classNo" required>
                        <option value="">Select class</option>

                        <% for (int c = 7; c <= 10; c++) { %>
                            <option value="<%= c %>"
                                <%= String.valueOf(c).equals(selectedClass)
                                        ? "selected" : "" %>>
                                Class <%= c %>
                            </option>
                        <% } %>
                    </select>
                </div>

                <div>
                    <button type="submit" class="weekly-btn">
                        Load Students
                    </button>
                </div>

            </div>
        </form>
    </section>

    <!-- BULK MARKS ENTRY -->
    <% if (validSelectedClass && !testIdValue.trim().isEmpty()) { %>

        <section class="weekly-card">

            <h2 class="weekly-card-title">
                Enter Marks — Class <%= selectedClassNo %>
            </h2>

            <p class="weekly-card-description">
                Test: <strong><%= safeTestId %></strong>.
                Leave a mark blank if it is not available yet.
            </p>

            <form action="${pageContext.request.contextPath}/weeklytest"
                  method="post">

                <input type="hidden" name="action" value="bulkSave">
                <input type="hidden" name="testId" value="<%= safeTestId %>">
                <input type="hidden" name="classNo" value="<%= selectedClassNo %>">

                <div class="table-scroll">
                    <table class="weekly-table bulk-table">

                        <thead>
                        <tr>
                            <th>No.</th>
                            <th>Registration Number</th>
                            <th>Student Name</th>
                            <th>Marks / 100</th>
                            <th>Result</th>
                        </tr>
                        </thead>

                        <tbody>
                        <%
                            int serial = 0;

                            if (students != null) {
                                for (Student s : students) {

                                    if (s.getClassNo() != selectedClassNo) {
                                        continue;
                                    }

                                    serial++;
                                    String currentMarks = "";

                                    if (allTests != null) {
                                        for (WeeklyTest existing : allTests) {

                                            if (testIdValue.equals(existing.getTestId())
                                                    && s.getRegNo().equals(existing.getRegNo())
                                                    && existing.getClassNo() == selectedClassNo) {

                                                currentMarks =
                                                        String.valueOf(existing.getMarks());
                                                break;
                                            }
                                        }
                                    }
                        %>

                            <tr>
                                <td><%= serial %></td>

                                <td>
                                    <strong><%= s.getRegNo() %></strong>

                                    <input type="hidden"
                                           name="regNos"
                                           value="<%= s.getRegNo() %>">
                                </td>

                                <td><%= s.getName() %></td>

                                <td>
                                    <input type="number"
                                           name="marks_<%= s.getRegNo() %>"
                                           class="student-mark"
                                           min="0"
                                           max="100"
                                           step="1"
                                           value="<%= currentMarks %>"
                                           placeholder="0–100"
                                           aria-label="Marks for <%= s.getRegNo() %>">
                                </td>

                                <td class="result-cell">
                                    <% if (!currentMarks.isEmpty()) {
                                        int mark = Integer.parseInt(currentMarks); %>

                                        <span class="result-pill <%= mark < 40
                                                ? "result-fail" : "result-pass" %>">
                                            <%= mark < 40 ? "FAIL" : "PASS" %>
                                        </span>

                                    <% } else { %>
                                        —
                                    <% } %>
                                </td>
                            </tr>

                        <%
                                }
                            }

                            if (serial == 0) {
                        %>

                            <tr>
                                <td colspan="5" class="empty-records">
                                    <strong>No students found</strong>
                                    There are no students in this class.
                                </td>
                            </tr>

                        <% } %>
                        </tbody>
                    </table>
                </div>

                <% if (serial > 0) { %>

                    <div class="bulk-actions">

                        <p>
                            <strong>Total students:</strong> <%= serial %>
                        </p>

                        <button type="submit"
                                class="weekly-btn save-btn"
                                onclick="return confirm('Save marks for Class <%= selectedClassNo %>?');">
                            Save All Marks
                        </button>
                        <a href="<%= request.getContextPath() %>/weeklytest"
                           class="btn btn-secondary"
                           onclick="return confirm('Are you sure you want to cancel this weekly test entry? All unsaved marks will be lost.');">
                            Cancel
                        </a>

                    </div>

                <% } %>

            </form>
        </section>

    <% } %>

    <!-- SAVED WEEKLY-TEST RECORDS -->
    <section class="weekly-card">

        <h2 class="weekly-card-title">
            Saved Weekly-Test Records
        </h2>

        <p class="weekly-card-description">
            Select a class first, then choose a test to display only matching student records.
        </p>

        <!-- CLASS AND TEST FILTERS -->
        <form action="${pageContext.request.contextPath}/weeklytest"
              method="get"
              class="weekly-filter"
              id="savedRecordsFilter">

            <div class="filter-field">

                <label for="filterClass">Filter by class</label>

                <select name="filterClass" id="filterClass">

                    <option value="all"
                        <%= "all".equals(filterClass) ? "selected" : "" %>>
                        All Classes
                    </option>

                    <% for (int c = 7; c <= 10; c++) { %>

                        <option value="<%= c %>"
                            <%= String.valueOf(c).equals(filterClass)
                                    ? "selected" : "" %>>
                            Class <%= c %>
                        </option>

                    <% } %>

                </select>
            </div>

            <div class="filter-field">

                <label for="filterTestId">Filter by test</label>

                <select name="filterTestId" id="filterTestId">

                    <option value="all"
                        <%= "all".equals(filterTestId) ? "selected" : "" %>>
                        All Tests
                    </option>

                    <% if (availableTests != null) {

                        for (String availableTest : availableTests) {

                            String safeAvailableTest = availableTest
                                    .replace("&", "&amp;")
                                    .replace("\"", "&quot;")
                                    .replace("<", "&lt;")
                                    .replace(">", "&gt;");
                    %>

                        <option value="<%= safeAvailableTest %>"
                            <%= availableTest.equals(filterTestId)
                                    ? "selected" : "" %>>
                            <%= safeAvailableTest %>
                        </option>

                    <%  }
                    } %>

                </select>
            </div>

            <div>
                <button type="submit" class="weekly-btn">
                    Apply Filters
                </button>
            </div>

        </form>

        <p class="record-count">
            Displaying <strong><%= recordCount %></strong> matching record(s).
        </p>

        <!-- SAVED RECORDS TABLE -->
        <div class="table-scroll">

            <table class="weekly-table">

                <thead>
                <tr>
                    <th>Test Name</th>
                    <th>Class</th>
                    <th>Student</th>
                    <th>Registration No.</th>
                    <th>Marks</th>
                    <th>Result</th>
                    <th>Action</th>
                </tr>
                </thead>

                <tbody>

                <% if (tests != null && !tests.isEmpty()) {

                    for (WeeklyTest t : tests) {
                %>

                    <tr>

                        <td class="test-name">
                            <%= t.getTestId() %>
                        </td>

                        <td>
                            <span class="class-pill">
                                Class <%= t.getClassNo() %>
                            </span>
                        </td>

                        <td class="student-name">
                            <%= t.getStudentName() %>
                        </td>

                        <td>
                            <%= t.getRegNo() %>
                        </td>

                        <td>
                            <strong><%= t.getMarks() %></strong> / 100
                        </td>

                        <td>

                            <span class="result-pill <%= t.getMarks() < 40
                                    ? "result-fail" : "result-pass" %>">

                                <%= t.getMarks() < 40 ? "FAIL" : "PASS" %>

                            </span>

                        </td>

                        <td>

                            <% if ("ADMIN".equals(user.getRole())) { %>

                                <form action="${pageContext.request.contextPath}/weeklytest"
                                      method="post"
                                      class="delete-form"
                                      onsubmit="return confirm('Are you sure you want to delete this test record?');">

                                    <input type="hidden"
                                           name="action"
                                           value="delete">

                                    <input type="hidden"
                                           name="id"
                                           value="<%= t.getId() %>">

                                    <input type="hidden"
                                           name="filterClass"
                                           value="<%= filterClass %>">

                                    <input type="hidden"
                                           name="filterTestId"
                                           value="<%= filterTestId %>">

                                    <button type="submit" class="delete-btn">
                                        Delete
                                    </button>

                                </form>

                            <% } else { %>

                                <span class="admin-only">
                                    Admin only
                                </span>

                            <% } %>

                        </td>

                    </tr>

                <%  }

                } else { %>

                    <tr>
                        <td colspan="7" class="empty-records">

                            <strong>No weekly-test records found</strong>

                            Try selecting another class or test.

                        </td>
                    </tr>

                <% } %>

                </tbody>
            </table>
        </div>

    </section>

</main>

<script>
(function () {

    const filterForm =
            document.getElementById("savedRecordsFilter");

    const classFilter =
            document.getElementById("filterClass");

    const testFilter =
            document.getElementById("filterTestId");

    if (filterForm && classFilter && testFilter) {

        classFilter.addEventListener("change", function () {
            testFilter.value = "all";
            filterForm.submit();
        });

        testFilter.addEventListener("change", function () {
            filterForm.submit();
        });
    }

    // Update PASS/FAIL preview while entering marks.
    document.querySelectorAll(".student-mark").forEach(function (input) {

        input.addEventListener("input", function () {

            const row = this.closest("tr");
            const cell = row.querySelector(".result-cell");
            const value = this.value;

            if (value === "") {
                cell.textContent = "—";
                return;
            }

            const marks = Number(value);

            if (marks < 0 || marks > 100) {
                cell.textContent = "Enter 0–100";
                return;
            }

            const badge = document.createElement("span");

            badge.className = "result-pill " +
                    (marks < 40 ? "result-fail" : "result-pass");

            badge.textContent =
                    marks < 40 ? "FAIL" : "PASS";

            cell.replaceChildren(badge);
        });
    });

})();
</script>

<%@ include file="/WEB-INF/jspf/app-footer.jspf" %>

</body>
</html>
