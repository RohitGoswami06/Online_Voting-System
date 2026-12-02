package DAO;

import connection.createConnection;
import DTO.CandidateDTO;
import java.sql.*;
import java.util.*;

public class CandidateDAO {

    public boolean addCandidate(CandidateDTO candidate) {
        boolean status = false;

        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();

            String sql = "INSERT INTO candidates (name, party, dob, votes) VALUES (?, ?, ?, 0)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, candidate.getName());
            ps.setString(2, candidate.getParty());
            ps.setDate(3, candidate.getDob());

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

    public List<CandidateDTO> getAllCandidates() {
        List<CandidateDTO> list = new ArrayList<>();

        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();

            String sql = "SELECT * FROM candidates";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                CandidateDTO c = new CandidateDTO(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("party"),
                        rs.getDate("dob"),
                        rs.getInt("votes")
                );
                list.add(c);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public int getCandidateCount() {
        int count = 0;

        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();

            String sql = "SELECT COUNT(*) FROM candidates";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }

    public boolean updateCandidate(CandidateDTO candidate) {
        boolean status = false;

        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();

            String sql = "UPDATE candidates SET name=?, party=?, dob=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, candidate.getName());
            ps.setString(2, candidate.getParty());
            ps.setDate(3, candidate.getDob());
            ps.setInt(4, candidate.getId());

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

    // Get vote results with count for current session
    public List<Map<String, Object>> getVoteResults(int sessionId) {
        List<Map<String, Object>> results = new ArrayList<>();

        try {
            createConnection db = new createConnection();
            Connection con = db.getCon();

            String sql = "SELECT c.id, c.name, c.party, COUNT(v.id) as vote_count " +
                        "FROM candidates c LEFT JOIN votes v ON c.id = v.candidate_id AND v.voting_session_id = ? " +
                        "GROUP BY c.id, c.name, c.party ORDER BY vote_count DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, sessionId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Map<String, Object> result = new HashMap<>();
                result.put("id", rs.getInt("id"));
                result.put("name", rs.getString("name"));
                result.put("party", rs.getString("party"));
                result.put("votes", rs.getInt("vote_count"));
                results.add(result);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return results;
    }

}
