package DTO;

import java.sql.Date;

public class CandidateDTO {

    private int id;
    private String name;
    private String party;
    private Date dob;
    private int votes;

    // 🔹 Constructor for ADD (no id, no votes)
    public CandidateDTO(String name, String party, Date dob) {
        this.name = name;
        this.party = party;
        this.dob = dob;
    }

    // 🔹 Constructor for UPDATE (with id)
    public CandidateDTO(int id, String name, String party, Date dob) {
        this.id = id;
        this.name = name;
        this.party = party;
        this.dob = dob;
    }

    // 🔹 Constructor for FETCH from database (with votes)
    public CandidateDTO(int id, String name, String party, Date dob, int votes) {
        this.id = id;
        this.name = name;
        this.party = party;
        this.dob = dob;
        this.votes = votes;
    }

    // ✅ Getters
    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public String getParty() {
        return party;
    }

    public Date getDob() {
        return dob;
    }

    public int getVotes() {
        return votes;
    }

    // ✅ Setters
    public void setId(int id) {
        this.id = id;
    }

    public void setVotes(int votes) {
        this.votes = votes;
    }
}
