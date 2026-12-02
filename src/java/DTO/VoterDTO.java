package DTO;

public class VoterDTO {

    private int id;
    private String name;
    private String dob;
    private String voterId;

    public VoterDTO() {}

    public VoterDTO(String name, String dob, String voterId) {
        this.name = name;
        this.dob = dob;
        this.voterId = voterId;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDob() {
        return dob;
    }

    public void setDob(String dob) {
        this.dob = dob;
    }

    public String getVoterId() {
        return voterId;
    }

    public void setVoterId(String voterId) {
        this.voterId = voterId;
    }
}
