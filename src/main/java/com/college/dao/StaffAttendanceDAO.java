
package com.college.dao;

import com.college.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class StaffAttendanceDAO {

    /**
     * Generate a QR token for staff attendance.
     * QR token expires after 5 minutes.
     */
    public String createQrSession(int adminId) {

        String token = UUID.randomUUID().toString();

        String sql = "INSERT INTO staff_attendance_qr "
                + "(token, created_by, expires_at) "
                + "VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 5 MINUTE))";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, token);
            ps.setInt(2, adminId);

            int result = ps.executeUpdate();

            if (result > 0) {
                return token;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Validate QR token and mark staff attendance.
     *
     * Returns:
     * SUCCESS         - Attendance marked successfully.
     * INVALID         - QR token is invalid or expired.
     * ALREADY_MARKED  - Attendance already marked today.
     * ERROR           - Database error.
     */
    public String markAttendance(int userId, String token) {

        String validateSql =
                "SELECT id FROM staff_attendance_qr "
                        + "WHERE token = ? "
                        + "AND is_active = TRUE "
                        + "AND expires_at > NOW()";

        String staffSql =
                "SELECT user_id FROM users "
                        + "WHERE user_id = ? AND role = 'STAFF'";

        String insertSql =
                "INSERT INTO staff_attendance "
                        + "(user_id, attendance_date, attendance_time, "
                        + "status, qr_session_id) "
                        + "VALUES (?, CURDATE(), NOW(), 'PRESENT', ?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                // Step 1: Verify staff account.
                try (PreparedStatement ps =
                             con.prepareStatement(staffSql)) {

                    ps.setInt(1, userId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return "ERROR";
                        }
                    }
                }

                // Step 2: Validate QR token.
                int qrSessionId;

                try (PreparedStatement ps =
                             con.prepareStatement(validateSql)) {

                    ps.setString(1, token);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            return "INVALID";
                        }

                        qrSessionId = rs.getInt("id");
                    }
                }

                // Step 3: Insert attendance.
                try (PreparedStatement ps =
                             con.prepareStatement(insertSql)) {

                    ps.setInt(1, userId);
                    ps.setInt(2, qrSessionId);

                    ps.executeUpdate();
                }

                con.commit();
                return "SUCCESS";

            } catch (SQLException e) {

                con.rollback();

                // Unique constraint prevents duplicate attendance.
                if ("23000".equals(e.getSQLState())) {
                    return "ALREADY_MARKED";
                }

                e.printStackTrace();
                return "ERROR";

            } finally {
                con.setAutoCommit(true);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            return "ERROR";
        }
    }

    /**
     * Get all staff attendance records for Admin.
     */
    public List<String[]> getAllAttendance() {

        List<String[]> attendanceList = new ArrayList<>();

        String sql =
                "SELECT u.username, "
                        + "a.attendance_date, "
                        + "a.attendance_time, "
                        + "a.status "
                        + "FROM staff_attendance a "
                        + "INNER JOIN users u "
                        + "ON a.user_id = u.user_id "
                        + "WHERE u.role = 'STAFF' "
                        + "ORDER BY a.attendance_date DESC, "
                        + "a.attendance_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] attendance = new String[4];

                attendance[0] = rs.getString("username");
                attendance[1] = rs.getString("attendance_date");
                attendance[2] = rs.getString("attendance_time");
                attendance[3] = rs.getString("status");

                attendanceList.add(attendance);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return attendanceList;
    }
}
