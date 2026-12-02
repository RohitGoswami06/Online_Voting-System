 use admin_login;

-- Admin Table
CREATE TABLE admin (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
-- Candidates Table
CREATE TABLE candidates (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    party VARCHAR(255),
    dob DATE DEFAULT (CURRENT_TIMESTAMP),
    votes INT DEFAULT 0
);

-- Voters Table
CREATE TABLE voters (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    dob DATE,
    voter_id VARCHAR(255) NOT NULL UNIQUE
);

-- Votes Table
CREATE TABLE votes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    voter_id VARCHAR(255) NOT NULL,
    candidate_id INT NOT NULL,
    vote_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    voting_session_id INT,
    UNIQUE KEY unique_vote_per_session (voter_id, voting_session_id),
    FOREIGN KEY (candidate_id) REFERENCES candidates(id)
);

-- Voting Status Table
CREATE TABLE voting_status (
    id INT PRIMARY KEY AUTO_INCREMENT,
    is_active TINYINT(1) DEFAULT 0,
    start_time DATETIME,
    end_time DATETIME,
    voting_name VARCHAR(255)
);

INSERT INTO admin (email, password) VALUES 
('rohit@gmail.com', 'rohit@123');

INSERT INTO candidates (name, party, dob, votes) VALUES 
('Rahul Gandhi', 'Congress', '1970-06-19', 0),
('Narendra Modi', 'BJP', '1950-09-17', 0),
('Arvind Kejriwal', 'AAP', '1968-08-16', 0),
('Mamata Banerjee', 'TMC', '1955-01-05', 0);

INSERT INTO voters (name, dob, voter_id) VALUES 
('Amit Kumar', '1995-05-15', 'V001'),
('Priya Sharma', '1998-08-22', 'V002'),
('Rajesh Singh', '1992-12-10', 'V003'),
('Sneha Patel', '2000-03-18', 'V004'),
('Vikram Rao', '1997-07-25', 'V005');

INSERT INTO voting_status (id, is_active, start_time, end_time, voting_name) VALUES (1, 0, NULL, NULL, NULL);

CREATE TABLE IF NOT EXISTS votes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    voter_id VARCHAR(255) NOT NULL,
    candidate_id INT NOT NULL,
    vote_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    voting_session_id INT,
    UNIQUE KEY unique_vote_per_session (voter_id, voting_session_id),
    FOREIGN KEY (candidate_id) REFERENCES candidates(id)
);

INSERT IGNORE INTO voting_status (id, is_active, start_time, end_time, voting_name) VALUES (1, 0, NULL, NULL, NULL);


