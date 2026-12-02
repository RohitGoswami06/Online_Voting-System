package DAO;

import connection.createConnection;
import java.sql.*;
import java.time.LocalDateTime;

public class VotingStatusDAO {

    createConnection db = new createConnection();

    // Get current voting session ID
    public int getCurrentSessionId() {
        int sessionId = 0;

        try {
            Connection con = db.getCon();
            String sql = "SELECT start_time FROM voting_status WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Timestamp startTime = rs.getTimestamp("start_time");
                if(startTime != null) {
                    // Use start_time as unique session identifier
                    sessionId = (int)(startTime.getTime() / 1000);
                }
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return sessionId;
    }

    // Get voting status based on current time
    public boolean isVotingActive() {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "SELECT start_time, end_time FROM voting_status WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Timestamp startTime = rs.getTimestamp("start_time");
                Timestamp endTime = rs.getTimestamp("end_time");
                
                if(startTime != null && endTime != null) {
                    Timestamp now = Timestamp.valueOf(LocalDateTime.now());
                    status = now.after(startTime) && now.before(endTime);
                }
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Set voting schedule
    public boolean setVotingSchedule(String startTime, String endTime, String votingName) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            
            if(con == null) {
                System.out.println("❌ Database connection is NULL");
                return false;
            }
            
            // Check if row exists
            String checkSql = "SELECT COUNT(*) as count FROM voting_status WHERE id=1";
            PreparedStatement checkPs = con.prepareStatement(checkSql);
            ResultSet rs = checkPs.executeQuery();
            
            int count = 0;
            if(rs.next()) {
                count = rs.getInt("count");
            }
            rs.close();
            checkPs.close();
            
            if(count == 0) {
                // Insert new row
                String insertSql = "INSERT INTO voting_status (id, start_time, end_time, voting_name, is_active) VALUES (1, ?, ?, ?, 1)";
                PreparedStatement insertPs = con.prepareStatement(insertSql);
                insertPs.setString(1, startTime);
                insertPs.setString(2, endTime);
                insertPs.setString(3, votingName);
                int rows = insertPs.executeUpdate();
                insertPs.close();
                status = (rows > 0);
            } else {
                // Update existing row
                String sql = "UPDATE voting_status SET start_time=?, end_time=?, voting_name=?, is_active=1 WHERE id=1";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, startTime);
                ps.setString(2, endTime);
                ps.setString(3, votingName);
                int rows = ps.executeUpdate();
                ps.close();
                status = (rows > 0);
            }

            con.close();
        } catch (Exception e) {
            System.out.println("❌ Error: " + e.getMessage());
            e.printStackTrace();
        }

        return status;
    }
    
    // Get voting times
    public String[] getVotingTimes() {
        String[] times = new String[3];

        try {
            Connection con = db.getCon();
            String sql = "SELECT start_time, end_time, voting_name FROM voting_status WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Timestamp startTime = rs.getTimestamp("start_time");
                Timestamp endTime = rs.getTimestamp("end_time");
                String votingName = rs.getString("voting_name");
                times[0] = startTime != null ? startTime.toString() : null;
                times[1] = endTime != null ? endTime.toString() : null;
                times[2] = votingName;
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return times;
    }

    // Get voting name
    public String getVotingName() {
        String votingName = null;

        try {
            Connection con = db.getCon();
            String sql = "SELECT voting_name FROM voting_status WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                votingName = rs.getString("voting_name");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return votingName;
    }

    // Start voting
    public boolean startVoting() {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "UPDATE voting_status SET is_active=1 WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // Stop voting
    public boolean stopVoting() {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "UPDATE voting_status SET is_active=0 WHERE id=1";
            PreparedStatement ps = con.prepareStatement(sql);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}
