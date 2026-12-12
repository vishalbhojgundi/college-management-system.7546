
package com.college.controller;

import com.college.dao.CourseDAO;
import com.college.model.Course;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Handles:
 * 1. View courses
 * 2. Add course
 * 3. Update course
 * 4. Delete course
 *
 * Only ADMIN and STAFF can access this servlet.
 */
@WebServlet("/course")
public class CourseServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final CourseDAO courseDAO = new CourseDAO();

    private boolean isAuthorized(HttpServletRequest req) {

        HttpSession session = req.getSession(false);

        if (session == null) {
            return false;
        }

        String role = (String) session.getAttribute("role");

        return "ADMIN".equals(role) || "STAFF".equals(role);
    }

    // Store notification messages
    private void setMessage(HttpServletRequest req,
                            String message,
                            String type) {

        HttpSession session = req.getSession();

        session.setAttribute("courseMessage", message);
        session.setAttribute("courseMessageType", type);
    }

    // GET REQUEST
    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAuthorized(req)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");

        // DELETE COURSE
        if ("delete".equals(action)) {

            String courseId = req.getParameter("courseId");

            if (courseId != null && !courseId.trim().isEmpty()) {

                boolean deleted = courseDAO.deleteCourse(courseId);

                if (deleted) {
                    setMessage(req, "Course deleted successfully!", "success");
                } else {
                    setMessage(req, "Unable to delete course.", "danger");
                }
            }

            resp.sendRedirect(req.getContextPath() + "/course");
            return;
        }

        // LOAD ALL COURSES
        req.setAttribute("courses", courseDAO.getAllCourses());

        req.getRequestDispatcher("/admin/courses.jsp")
                .forward(req, resp);
    }

    // POST REQUEST
    @Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp)
            throws ServletException, IOException {

        if (!isAuthorized(req)) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");

        // ADD COURSE
        if ("add".equals(action)) {

            String courseId = req.getParameter("courseId");
            String courseName = req.getParameter("courseName");

            if (courseId == null || courseName == null ||
                    courseId.trim().isEmpty() ||
                    courseName.trim().isEmpty()) {

                setMessage(req,
                        "Please enter Course ID and Course Name.",
                        "danger");

            } else {

                courseId = courseId.trim();
                courseName = courseName.trim();

                // Check duplicate Course ID
                if (courseDAO.courseExists(courseId)) {

                    setMessage(req,
                            "Course ID " + courseId + " already exists!",
                            "danger");

                } else {

                    Course course = new Course(courseId, courseName);

                    boolean added = courseDAO.addCourse(course);

                    if (added) {

                        setMessage(req,
                                "Course added successfully!",
                                "success");

                    } else {

                        setMessage(req,
                                "Unable to add course. Please try again.",
                                "danger");
                    }
                }
            }
        }

        // UPDATE COURSE
        else if ("update".equals(action)) {

            String courseId = req.getParameter("courseId");
            String courseName = req.getParameter("courseName");

            if (courseId == null || courseName == null ||
                    courseId.trim().isEmpty() ||
                    courseName.trim().isEmpty()) {

                setMessage(req,
                        "Please enter valid course details.",
                        "danger");

            } else {

                Course course = new Course(
                        courseId.trim(),
                        courseName.trim()
                );

                boolean updated = courseDAO.updateCourse(course);

                if (updated) {

                    setMessage(req,
                            "Course updated successfully!",
                            "success");

                } else {

                    setMessage(req,
                            "Unable to update course.",
                            "danger");
                }
            }
        }

        // INVALID ACTION
        else {

            resp.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid course action"
            );

            return;
        }

        // REDIRECT TO COURSE PAGE
        resp.sendRedirect(req.getContextPath() + "/course");
    }
}
