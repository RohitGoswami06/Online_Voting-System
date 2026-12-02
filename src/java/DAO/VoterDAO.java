package DAO;

import DTO.VoterDTO;
import connection.createConnection;
import java.sql.*;
import java.util.*;

public class VoterDAO {

    createConnection db = new createConnection();

    // 🔹 Insert Voter
    public boolean insertVoter(VoterDTO voter) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "INSERT INTO voters(name, dob, voter_id) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, voter.getName());
            ps.setString(2, voter.getDob());
            ps.setString(3, voter.getVoterId());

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

    // 🔹 Get All Voters
    public List<VoterDTO> getAllVoters() {
        List<VoterDTO> list = new ArrayList<>();

        try {
            Connection con = db.getCon();
            String sql = "SELECT * FROM voters";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                VoterDTO voter = new VoterDTO();
                voter.setId(rs.getInt("id"));
                voter.setName(rs.getString("name"));
                voter.setDob(rs.getString("dob"));
                voter.setVoterId(rs.getString("voter_id"));

                list.add(voter);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // 🔹 Delete Voter
    public boolean deleteVoter(int id) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "DELETE FROM voters WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            int rows = ps.executeUpdate();
            if (rows > 0) {
                status = true;
                
                // Reset AUTO_INCREMENT
                Statement stmt = con.createStatement();
                stmt.executeUpdate("ALTER TABLE voters AUTO_INCREMENT = 1");
                stmt.executeUpdate("SET @count = 0");
                stmt.executeUpdate("UPDATE voters SET id = @count:= @count + 1");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
    // 🔹 Update Voter

    public boolean updateVoter(VoterDTO voter) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "UPDATE voters SET name=?, dob=?, voter_id=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, voter.getName());
            ps.setString(2, voter.getDob());
            ps.setString(3, voter.getVoterId());
            ps.setInt(4, voter.getId());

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

    // 🔹 Validate Voter Login
    public boolean validateVoter(String voterId, String dob) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "SELECT * FROM voters WHERE voter_id=? AND dob=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, voterId);
            ps.setString(2, dob);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = true;
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 🔹 Get Voter Name by Voter ID
    public String getVoterName(String voterId) {
        String name = null;

        try {
            Connection con = db.getCon();
            String sql = "SELECT name FROM voters WHERE voter_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, voterId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                name = rs.getString("name");
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return name;
    }

    // 🔹 Check if voter has already voted in current session
    public boolean hasVoted(String voterId, int sessionId) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "SELECT * FROM votes WHERE voter_id=? AND voting_session_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, voterId);
            ps.setInt(2, sessionId);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = true;
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // 🔹 Cast Vote with session tracking
    public boolean castVote(String voterId, int candidateId, int sessionId) {
        boolean status = false;

        try {
            Connection con = db.getCon();
            String sql = "INSERT INTO votes(voter_id, candidate_id, voting_session_id) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, voterId);
            ps.setInt(2, candidateId);
            ps.setInt(3, sessionId);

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

    // 🔹 Get Vote History for current session only
    public List<Map<String, Object>> getVoteHistory(int sessionId) {
        List<Map<String, Object>> history = new ArrayList<>();

        try {
            Connection con = db.getCon();
            String sql = "SELECT v.voter_id, vo.name as voter_name, c.name as candidate_name, " +
                        "c.party, v.vote_time " +
                        "FROM votes v " +
                        "JOIN voters vo ON v.voter_id = vo.voter_id " +
                        "JOIN candidates c ON v.candidate_id = c.id " +
                        "WHERE v.voting_session_id = ? " +
                        "ORDER BY v.vote_time DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, sessionId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> record = new HashMap<>();
                record.put("voter_id", rs.getString("voter_id"));
                record.put("voter_name", rs.getString("voter_name"));
                record.put("candidate_name", rs.getString("candidate_name"));
                record.put("party", rs.getString("party"));
                record.put("vote_time", rs.getTimestamp("vote_time"));
                history.add(record);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return history;
    }

}
