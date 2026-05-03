-- CS_CLUB Table
CREATE TABLE CS_CLUB (
    ClubID TEXT(20) PRIMARY KEY,
    ClubName TEXT(100),
    Description LONGTEXT,
    EstablishedDate DATETIME,
    Email TEXT(100),
    Location TEXT(100)
);

-- STAFF Table
CREATE TABLE STAFF (
    StaffID TEXT(20) PRIMARY KEY,
    FirstName TEXT(50),
    LastName TEXT(50),
    Email TEXT(100),
    Phone TEXT(20),
    Department TEXT(100),
    Position TEXT(50)
);

-- STUDENT Table
CREATE TABLE STUDENT (
    StudentID TEXT(20) PRIMARY KEY,
    FirstName TEXT(50),
    LastName TEXT(50),
    Email TEXT(100),
    Phone TEXT(20),
    AcademicProgram TEXT(100),
    YearOfStudy INTEGER
);

-- CLUB_ADVISOR Table
CREATE TABLE CLUB_ADVISOR (
    AdvisorID TEXT(20) PRIMARY KEY,
    ClubID TEXT(20),
    StaffID TEXT(20),
    HireDate DATETIME,
    Role TEXT(50),
    Status TEXT(20),
    CONSTRAINT FK_Advisor_Club FOREIGN KEY (ClubID) REFERENCES CS_CLUB(ClubID),
    CONSTRAINT FK_Advisor_Staff FOREIGN KEY (StaffID) REFERENCES STAFF(StaffID)
);

-- MEMBER Table
CREATE TABLE MEMBER (
    MemberID TEXT(20) PRIMARY KEY,
    ClubID TEXT(20),
    StudentID TEXT(20),
    DateJoined DATETIME,
    MembershipStatus TEXT(20),
    Position TEXT(50),
    CONSTRAINT FK_Member_Club FOREIGN KEY (ClubID) REFERENCES CS_CLUB(ClubID),
    CONSTRAINT FK_Member_Student FOREIGN KEY (StudentID) REFERENCES STUDENT(StudentID)
);

-- ACTIVITY Table
CREATE TABLE ACTIVITY (
    ActivityID TEXT(20) PRIMARY KEY,
    ClubID TEXT(20),
    OrganizerID TEXT(20),
    ActivityName TEXT(100),
    ActivityType TEXT(50),
    Description LONGTEXT,
    ActivityDate DATETIME,
    Location TEXT(100),
    Duration TEXT(50),
    CONSTRAINT FK_Activity_Club FOREIGN KEY (ClubID) REFERENCES CS_CLUB(ClubID),
    CONSTRAINT FK_Activity_Organizer FOREIGN KEY (OrganizerID) REFERENCES MEMBER(MemberID)
);

-- EVENT Table
CREATE TABLE EVENT (
    EventID TEXT(20) PRIMARY KEY,
    ClubID TEXT(20),
    EventName TEXT(100),
    EventDate DATETIME,
    EventTime TEXT(50),
    Location TEXT(100),
    EventType TEXT(50),
    MaxParticipants INTEGER,
    Description LONGTEXT,
    CONSTRAINT FK_Event_Club FOREIGN KEY (ClubID) REFERENCES CS_CLUB(ClubID)
);

-- PROJECT Table
CREATE TABLE PROJECT (
    ProjectID TEXT(20) PRIMARY KEY,
    ClubID TEXT(20),
    ProjectLeadID TEXT(20),
    ProjectName TEXT(100),
    Description LONGTEXT,
    StartDate DATETIME,
    EndDate DATETIME,
    Status TEXT(20),
    Budget CURRENCY,
    CONSTRAINT FK_Project_Club FOREIGN KEY (ClubID) REFERENCES CS_CLUB(ClubID),
    CONSTRAINT FK_Project_Lead FOREIGN KEY (ProjectLeadID) REFERENCES MEMBER(MemberID)
);

-- PARTICIPATION Table
CREATE TABLE PARTICIPATION (
    ParticipationID TEXT(20) PRIMARY KEY,
    EventID TEXT(20),
    MemberID TEXT(20),
    RegistrationDate DATETIME,
    AttendanceStatus TEXT(20),
    Remarks TEXT(200),
    CONSTRAINT FK_Participation_Event FOREIGN KEY (EventID) REFERENCES EVENT(EventID),
    CONSTRAINT FK_Participation_Member FOREIGN KEY (MemberID) REFERENCES MEMBER(MemberID)
);

-- VERIFICATION Table
CREATE TABLE VERIFICATION (
    VerificationID TEXT(20) PRIMARY KEY,
    ActivityID TEXT(20),
    AdvisorID TEXT(20),
    VerificationDate DATETIME,
    Status TEXT(20),
    Comments LONGTEXT,
    CONSTRAINT FK_Verification_Activity FOREIGN KEY (ActivityID) REFERENCES ACTIVITY(ActivityID),
    CONSTRAINT FK_Verification_Advisor FOREIGN KEY (AdvisorID) REFERENCES CLUB_ADVISOR(AdvisorID)
);

-- ACHIEVEMENT Table
CREATE TABLE ACHIEVEMENT (
    AchievementID TEXT(20) PRIMARY KEY,
    MemberID TEXT(20),
    ActivityID TEXT(20),
    ProjectID TEXT(20),
    EventID TEXT(20),
    AchievementName TEXT(100),
    AchievementDate DATETIME,
    Category TEXT(50),
    Description LONGTEXT,
    IssuedBy TEXT(100),
    CONSTRAINT FK_Achievement_Member FOREIGN KEY (MemberID) REFERENCES MEMBER(MemberID),
    CONSTRAINT FK_Achievement_Activity FOREIGN KEY (ActivityID) REFERENCES ACTIVITY(ActivityID),
    CONSTRAINT FK_Achievement_Project FOREIGN KEY (ProjectID) REFERENCES PROJECT(ProjectID),
    CONSTRAINT FK_Achievement_Event FOREIGN KEY (EventID) REFERENCES EVENT(EventID)
);