
package com.college.controller;

import com.college.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/staff-management")
public class StaffServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final UserDAO userDAO = new UserDAO();

    private boolean isAdmin(HttpServletRequest req) {

        HttpSession session = req.getSession(false);

        if (session == null) {
            return false;
        }

        String role = (String) session.getAttribute("role");

        return "ADMIN".equals(role);
    }

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");

        // Delete staff
        if ("delete".equals(action)) {

            String userIdValue = req.getParameter("userId");

            try {
                int userId = Integer.parseInt(userIdValue);
                userDAO.deleteStaff(userId);

            } catch (Exception e) {
                e.printStackTrace();
            }

            resp.sendRedirect(
                    req.getContextPath() + "/staff-management"
            );
            return;
        }

        // Display staff list
        req.setAttribute("staffList", userDAO.getAllStaff());

        req.getRequestDispatcher("/admin/staff.jsp")
                .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAdmin(req)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        // Validate input
        if (username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            req.setAttribute(
                    "error",
                    "Username and password are required."
            );

            req.setAttribute("staffList", userDAO.getAllStaff());

            req.getRequestDispatcher("/admin/staff.jsp")
                    .forward(req, resp);

            return;
        }

        username = username.trim();

        // Save staff account
        boolean success = userDAO.addStaff(username, password);

        if (success) {

            // Redirect with success status
            resp.sendRedirect(
                    req.getContextPath()
                            + "/staff-management?status=created"
            );

            return;

        } else {

            // Display error message
            req.setAttribute(
                    "error",
                    "Unable to add staff. Username may already exist."
            );

            req.setAttribute("staffList", userDAO.getAllStaff());

            req.getRequestDispatcher("/admin/staff.jsp")
                    .forward(req, resp);

            return;
        }
    }
}
