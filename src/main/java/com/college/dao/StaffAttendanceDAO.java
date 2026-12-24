
package com.college.dao;

import com.college.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

public class StaffAttendanceDAO {

    /**
     * Generate or update today's QR code.
     * QR code expires after 5 minutes.
     */
    public String createQrSession(int adminId) {

        String token = UUID.randomUUID().toString();

        String sql =
                "INSERT INTO staff_attendance_qr "
                        + "(attendance_date, qr_token, valid_from, "
                        + "expires_at, created_by) "
                        + "VALUES (CURDATE(), ?, NOW(), "
                        + "DATE_ADD(NOW(), INTERVAL 5 MINUTE), ?) "
                        + "ON DUPLICATE KEY UPDATE "
                        + "qr_token = VALUES(qr_token), "
                        + "valid_from = NOW(), "
                        + "expires_at = DATE_ADD(NOW(), INTERVAL 5 MINUTE), "
                        + "created_by = VALUES(created_by)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, token);
            ps.setInt(2, adminId);

            if (ps.executeUpdate() > 0) {
                return token;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    /**
     * Validate QR code and mark staff attendance.
     */
    public String markAttendance(int userId, String token) {

        String staffSql =
                "SELECT user_id FROM users "
                        + "WHERE user_id = ? AND role = 'STAFF'";

        String qrSql =
                "SELECT qr_id FROM staff_attendance_qr "
                        + "WHERE qr_token = ? "
                        + "AND attendance_date = CURDATE() "
                        + "AND valid_from <= NOW() "
                        + "AND expires_at > NOW()";

        String checkSql =
                "SELECT attendance_id FROM staff_attendance "
                        + "WHERE user_id = ? AND attendance_date = CURDATE()";

        String insertSql =
                "INSERT INTO staff_attendance "
                        + "(user_id, attendance_date, check_in_time, status) "
                        + "VALUES (?, CURDATE(), NOW(), 'PRESENT')";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try {

                // 1. Verify staff account.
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

                // 2. Verify QR token.
                try (PreparedStatement ps =
                             con.prepareStatement(qrSql)) {

                    ps.setString(1, token);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (!rs.next()) {
                            con.rollback();
                            return "INVALID";
                        }
                    }
                }

                // 3. Check existing attendance.
                try (PreparedStatement ps =
                             con.prepareStatement(checkSql)) {

                    ps.setInt(1, userId);

                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            con.rollback();
                            return "ALREADY_MARKED";
                        }
                    }
                }

                // 4. Insert attendance.
                try (PreparedStatement ps =
                             con.prepareStatement(insertSql)) {

                    ps.setInt(1, userId);
                    ps.executeUpdate();
                }

                con.commit();

                return "SUCCESS";

            } catch (SQLException e) {

                con.rollback();
                e.printStackTrace();

                if ("23000".equals(e.getSQLState())) {
                    return "ALREADY_MARKED";
                }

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
     * Retrieve all staff attendance records.
     */
    public List<String[]> getAllAttendance() {

        List<String[]> attendanceList = new ArrayList<>();

        String sql =
                "SELECT u.username, "
                        + "a.attendance_date, "
                        + "a.check_in_time, "
                        + "a.status "
                        + "FROM staff_attendance a "
                        + "INNER JOIN users u "
                        + "ON a.user_id = u.user_id "
                        + "WHERE u.role = 'STAFF' "
                        + "ORDER BY a.attendance_date DESC, "
                        + "a.check_in_time DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] attendance = new String[4];

                attendance[0] = rs.getString("username");
                attendance[1] = rs.getString("attendance_date");
                attendance[2] = rs.getString("check_in_time");
                attendance[3] = rs.getString("status");

                attendanceList.add(attendance);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return attendanceList;
    }
}
