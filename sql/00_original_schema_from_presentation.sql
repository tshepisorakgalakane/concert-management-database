/*
  Music Concert / Concert Management Database
  Original academic schema transcribed from the SQL supplied by the contributor.

  This file preserves the original table definitions and naming.
  The separate 01_create_tables.sql file contains the refined Oracle implementation.
*/

CREATE TABLE Venue (
    Venue_ID VARCHAR(10) PRIMARY KEY,
    Venue_name VARCHAR(150) NOT NULL,
    Venue_address VARCHAR(150) NOT NULL
);

CREATE TABLE Paramedic_team (
    Paramedic_team_ID VARCHAR(20) PRIMARY KEY,
    Company VARCHAR(150) NOT NULL,
    Specialization VARCHAR(150),
    Cell_No VARCHAR(10) NOT NULL,
    Venue_ID VARCHAR(10),
    CONSTRAINT Paramedic_team_Venue_FK FOREIGN KEY (Venue_ID)
        REFERENCES Venue (Venue_ID)
);

CREATE TABLE Stage (
    Stage_No VARCHAR(10) PRIMARY KEY,
    Stage_name VARCHAR(150) NOT NULL,
    Stage_location VARCHAR(150),
    Stage_type VARCHAR(150) NOT NULL,
    Venue_ID VARCHAR(10),
    CONSTRAINT Stage_Venue_FK FOREIGN KEY (Venue_ID)
        REFERENCES Venue (Venue_ID)
);

CREATE TABLE Artist (
    Artist_ID VARCHAR(13) PRIMARY KEY,
    Artist_name VARCHAR(150) NOT NULL,
    Timeslot VARCHAR(150),
    Genre VARCHAR(150),
    Email VARCHAR(150) UNIQUE,
    Phone_No VARCHAR(10) NOT NULL,
    Stage_No VARCHAR(10),
    CONSTRAINT Artist_Stage_FK FOREIGN KEY (Stage_No)
        REFERENCES Stage (Stage_No)
);

CREATE TABLE Security_team (
    Security_team_ID VARCHAR(10) PRIMARY KEY,
    Station VARCHAR(150),
    Company VARCHAR(150) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Venue_ID VARCHAR(10),
    Stage_No VARCHAR(10),
    Artist_ID VARCHAR(13),
    CONSTRAINT Security_team_Venue_FK FOREIGN KEY (Venue_ID)
        REFERENCES Venue (Venue_ID),
    CONSTRAINT Security_team_Stage_FK FOREIGN KEY (Stage_No)
        REFERENCES Stage (Stage_No),
    CONSTRAINT Security_team_Artist_FK FOREIGN KEY (Artist_ID)
        REFERENCES Artist (Artist_ID)
);

CREATE TABLE Stall (
    Stall_No VARCHAR(50) PRIMARY KEY,
    Stall_name VARCHAR(150) NOT NULL,
    Stall_location VARCHAR(150),
    Stall_type VARCHAR(150) NOT NULL,
    Venue_ID VARCHAR(10),
    CONSTRAINT Stall_Venue_FK FOREIGN KEY (Venue_ID)
        REFERENCES Venue (Venue_ID)
);

CREATE TABLE Attendee (
    Attendee_ID VARCHAR(13) PRIMARY KEY,
    Firstname VARCHAR(150) NOT NULL,
    Lastname VARCHAR(150),
    Email VARCHAR(150) UNIQUE,
    Cell_No VARCHAR(150) NOT NULL,
    Venue_ID VARCHAR(10),
    Paramedic_team_ID VARCHAR(20),
    CONSTRAINT Attendee_Venue_FK FOREIGN KEY (Venue_ID)
        REFERENCES Venue (Venue_ID),
    CONSTRAINT Attendee_Paramedic_team_FK FOREIGN KEY (Paramedic_team_ID)
        REFERENCES Paramedic_team (Paramedic_team_ID)
);

CREATE TABLE Ticket (
    Ticket_code VARCHAR(20) PRIMARY KEY,
    Price VARCHAR(10) NOT NULL,
    Phase VARCHAR(150),
    Venue_address VARCHAR(150) NOT NULL,
    Ticket_type VARCHAR(150) NOT NULL,
    Attendee_ID VARCHAR(13),
    CONSTRAINT Ticket_Attendee_FK FOREIGN KEY (Attendee_ID)
        REFERENCES Attendee (Attendee_ID)
);

CREATE TABLE Stalls_Attendee (
    Purchased_item VARCHAR(100) NOT NULL,
    Stall_No VARCHAR(50),
    Attendee_ID VARCHAR(13),
    PRIMARY KEY (Stall_No, Attendee_ID),
    FOREIGN KEY (Stall_No) REFERENCES Stall (Stall_No),
    FOREIGN KEY (Attendee_ID) REFERENCES Attendee (Attendee_ID)
);
