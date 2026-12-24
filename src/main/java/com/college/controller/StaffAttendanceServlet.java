package com.college.controller;

import com.college.dao.StaffAttendanceDAO;
import com.college.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/staff-attendance")
public class StaffAttendanceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final StaffAttendanceDAO attendanceDAO =
            new StaffAttendanceDAO();

    private User getLoggedInUser(HttpServletRequest req) {

        HttpSession session = req.getSession(false);

        if (session == null) {
            return null;
        }

        return (User) session.getAttribute("user");
    }

    private boolean isAdmin(HttpServletRequest req) {

        User user = getLoggedInUser(req);

        return user != null && "ADMIN".equals(user.getRole());
    }

    private boolean isStaff(HttpServletRequest req) {

        User user = getLoggedInUser(req);

        return user != null && "STAFF".equals(user.getRole());
    }

    @Override
    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        User user = getLoggedInUser(req);

        if (user == null) {
            resp.sendRedirect(
                    req.getContextPath() + "/login.jsp");
            return;
        }

        if ("ADMIN".equals(user.getRole())) {

            req.setAttribute(
                    "attendanceList",
                    attendanceDAO.getAllAttendance());

            req.getRequestDispatcher(
                            "/admin/staff-attendance.jsp")
                    .forward(req, resp);

            return;
        }

        if ("STAFF".equals(user.getRole())) {

            req.getRequestDispatcher(
                            "/staff/attendance.jsp")
                    .forward(req, resp);

            return;
        }

        resp.sendRedirect(
                req.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(
            HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");

        /*
         * ADMIN: Generate QR code.
         */
        if ("generate".equals(action)) {

            if (!isAdmin(req)) {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            User admin = getLoggedInUser(req);

            String token =
                    attendanceDAO.createQrSession(
                            admin.getUserId());

            if (token == null) {
                resp.sendRedirect(
                        req.getContextPath()
                                + "/staff-attendance?status=error");
                return;
            }

            req.setAttribute("qrToken", token);

            req.setAttribute(
                    "attendanceList",
                    attendanceDAO.getAllAttendance());

            req.getRequestDispatcher(
                            "/admin/staff-attendance.jsp")
                    .forward(req, resp);

            return;
        }

        /*
         * STAFF: Mark attendance.
         */
        if ("mark".equals(action)) {

            if (!isStaff(req)) {
                resp.setStatus(
                        HttpServletResponse.SC_FORBIDDEN);
                resp.getWriter().write("UNAUTHORIZED");
                return;
            }

            User staff = getLoggedInUser(req);

            String token = req.getParameter("token");

            if (token == null || token.trim().isEmpty()) {
                resp.getWriter().write("INVALID");
                return;
            }

            String result =
                    attendanceDAO.markAttendance(
                            staff.getUserId(),
                            token.trim());

            resp.setContentType("text/plain");
            resp.setCharacterEncoding("UTF-8");

            resp.getWriter().write(result);

            return;
        }

        resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
    }
}