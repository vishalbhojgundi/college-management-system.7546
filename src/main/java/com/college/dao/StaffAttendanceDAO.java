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
     * Generate a new QR token.
     * The token expires after 5 minutes.
     */
    public String createQrSession(int adminId) {

        String token = UUID.randomUUID().toString();

        String sql =
                "INSERT INTO staff_attendance_qr " +
                        "(token, created_by, expires_at, is_active) " +
                        "VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 5 MINUTE), TRUE)";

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
     * A staff member can mark attendance only once per day.
     */
    public String markAttendance(int userId, String token) {

        String findSql =
                "SELECT id FROM staff_attendance_qr " +
                        "WHERE token = ? " +
                        "AND is_active = TRUE " +
                        "AND expires_at > NOW()";

        String insertSql =
                "INSERT INTO staff_attendance " +
                        "(user_id, attendance_date, status, qr_session_id) " +
                        "VALUES (?, CURDATE(), 'PRESENT', ?)";

        try (Connection con = DBConnection.getConnection()) {

            con.setAutoCommit(false);

            try (PreparedStatement findPs =
                         con.prepareStatement(findSql)) {

                findPs.setString(1, token);

                int qrSessionId;

                try (ResultSet rs = findPs.executeQuery()) {

                    if (!rs.next()) {
                        con.rollback();
                        return "INVALID";
                    }

                    qrSessionId = rs.getInt("id");
                }

                try (PreparedStatement insertPs =
                             con.prepareStatement(insertSql)) {

                    insertPs.setInt(1, userId);
                    insertPs.setInt(2, qrSessionId);

                    insertPs.executeUpdate();
                }

                con.commit();

                return "SUCCESS";

            } catch (SQLException e) {

                con.rollback();

                // MySQL duplicate-key error.
                if (e.getErrorCode() == 1062) {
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
     * Get attendance records for Admin.
     */
    public List<String[]> getAllAttendance() {

        List<String[]> records = new ArrayList<>();

        String sql =
                "SELECT u.user_id, u.username, " +
                        "a.attendance_date, a.attendance_time, a.status " +
                        "FROM staff_attendance a " +
                        "JOIN users u ON a.user_id = u.user_id " +
                        "ORDER BY a.attendance_date DESC, u.username ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                String[] record = new String[5];

                record[0] = String.valueOf(rs.getInt("user_id"));
                record[1] = rs.getString("username");
                record[2] = rs.getString("attendance_date");
                record[3] = rs.getString("attendance_time");
                record[4] = rs.getString("status");

                records.add(record);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return records;
    }
}