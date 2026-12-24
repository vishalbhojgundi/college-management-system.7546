
package com.college.controller;

import com.college.dao.StaffAttendanceDAO;
import com.college.dao.UserDAO;
import com.college.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/staff-attendance")
public class StaffAttendanceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final StaffAttendanceDAO attendanceDAO =
            new StaffAttendanceDAO();

    private final UserDAO userDAO = new UserDAO();

    // GET: Admin dashboard or public QR attendance form.
    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String token = request.getParameter("token");

        HttpSession session = request.getSession(false);

        User user = session == null
                ? null
                : (User) session.getAttribute("user");

        // Logged-in Admin always opens the Admin attendance dashboard.
        if (user != null &&
                "ADMIN".equalsIgnoreCase(user.getRole())) {

            loadAdminAttendance(request, response);
            return;
        }

        // A valid QR link opens the public staff login form.
        if (token != null && !token.trim().isEmpty()) {

            request.setAttribute("token", token.trim());

            request.getRequestDispatcher(
                    "/staff/attendance.jsp"
            ).forward(request, response);

            return;
        }

        // Do not open the staff form without a QR token.
        if (user == null) {
            response.sendRedirect(
                    request.getContextPath() + "/login.jsp"
            );
            return;
        }

        // STAFF without a QR token cannot mark attendance.
        if ("STAFF".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect(
                    request.getContextPath() + "/staff/dashboard.jsp"
            );
            return;
        }

        response.sendError(HttpServletResponse.SC_FORBIDDEN);
    }

    // POST: Generate QR or mark attendance.
    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // ADMIN: Generate QR.
        if ("generate".equals(action)) {

            HttpSession session = request.getSession(false);

            User admin = session == null
                    ? null
                    : (User) session.getAttribute("user");

            if (admin == null ||
                    !"ADMIN".equalsIgnoreCase(admin.getRole())) {

                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            String token =
                    attendanceDAO.createQrSession(admin.getUserId());

            if (token == null) {
                request.setAttribute(
                        "message",
                        "Unable to generate QR code. Please try again."
                );
            } else {
                request.setAttribute("qrToken", token);
            }

            loadAdminAttendance(request, response);
            return;
        }

        // STAFF: Verify username and password.
        if ("mark".equals(action)) {

            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String token = request.getParameter("token");

            if (username == null || username.trim().isEmpty()
                    || password == null || password.isEmpty()
                    || token == null || token.trim().isEmpty()) {

                showAttendanceForm(
                        request,
                        response,
                        token,
                        "Please enter username and password and scan a valid QR code."
                );
                return;
            }

            User staff = userDAO.authenticate(
                    username.trim(),
                    password
            );

            if (staff == null ||
                    !"STAFF".equalsIgnoreCase(staff.getRole())) {

                showAttendanceForm(
                        request,
                        response,
                        token,
                        "Invalid staff username or password."
                );
                return;
            }

            String result = attendanceDAO.markAttendance(
                    staff.getUserId(),
                    token.trim()
            );

            String message;

            switch (result) {
                case "SUCCESS":
                    message = "Attendance marked successfully!";
                    break;

                case "ALREADY_MARKED":
                    message = "Your attendance is already marked today.";
                    break;

                case "INVALID":
                    message = "QR code is invalid or expired. Please scan a new QR code.";
                    break;

                default:
                    message = "Unable to mark attendance. Please try again.";
                    break;
            }

            showAttendanceForm(
                    request,
                    response,
                    token,
                    message
            );
            return;
        }

        response.sendError(
                HttpServletResponse.SC_BAD_REQUEST,
                "Invalid attendance action."
        );
    }

    // Load Admin attendance dashboard.
    private void loadAdminAttendance(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> attendanceList =
                attendanceDAO.getAllAttendance();

        request.setAttribute("attendanceList", attendanceList);

        request.getRequestDispatcher(
                "/admin/staff-attendance.jsp"
        ).forward(request, response);
    }

    // Display staff attendance form and result.
    private void showAttendanceForm(
            HttpServletRequest request,
            HttpServletResponse response,
            String token,
            String message)
            throws ServletException, IOException {

        request.setAttribute("token", token);
        request.setAttribute("message", message);

        request.getRequestDispatcher(
                "/staff/attendance.jsp"
        ).forward(request, response);
    }
}
