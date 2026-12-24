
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
import java.util.List;

@WebServlet("/staff-attendance")
public class StaffAttendanceServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final StaffAttendanceDAO attendanceDAO =
            new StaffAttendanceDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String role = user.getRole();

        if ("ADMIN".equalsIgnoreCase(role)) {

            List<String[]> attendanceList =
                    attendanceDAO.getAllAttendance();

            request.setAttribute("attendanceList", attendanceList);

            request.getRequestDispatcher(
                    "/admin/staff-attendance.jsp"
            ).forward(request, response);

        } else if ("STAFF".equalsIgnoreCase(role)) {

            request.getRequestDispatcher(
                    "/staff/attendance.jsp"
            ).forward(request, response);

        } else {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String action = request.getParameter("action");

        if ("generate".equals(action)) {

            if (!"ADMIN".equalsIgnoreCase(user.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            String token =
                    attendanceDAO.createQrSession(user.getUserId());

            if (token == null) {
                request.setAttribute("message",
                        "Unable to generate QR code. Please try again.");

            } else {
                request.setAttribute("qrToken", token);
            }

            request.setAttribute(
                    "attendanceList",
                    attendanceDAO.getAllAttendance()
            );

            request.getRequestDispatcher(
                    "/admin/staff-attendance.jsp"
            ).forward(request, response);

        } else if ("mark".equals(action)) {

            if (!"STAFF".equalsIgnoreCase(user.getRole())) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN);
                return;
            }

            String token = request.getParameter("token");

            if (token == null || token.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                response.setContentType("text/plain;charset=UTF-8");
                response.getWriter().write("INVALID");
                return;
            }

            String result = attendanceDAO.markAttendance(
                    user.getUserId(),
                    token.trim()
            );

            response.setContentType("text/plain;charset=UTF-8");
            response.getWriter().write(result);

        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }
}
