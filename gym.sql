
CREATE TABLE MemberSType (
    Membership_TypeID SERIAL PRIMARY KEY,
    Type_Name VARCHAR(50),
    Price NUMERIC(10,2),
    Duration_Days INT
);

CREATE TABLE Branch (
    Branch_ID SERIAL PRIMARY KEY,
    B_Name VARCHAR(30),
    B_Location VARCHAR(100)
);

CREATE TABLE Trainer (
    Trainer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(50), 
    Phone VARCHAR(15),
    Specialty VARCHAR(50), 
    Email VARCHAR(100)
);

CREATE TABLE Staff (
    Staff_ID SERIAL PRIMARY KEY,
    S_Name VARCHAR(50),
    S_Role VARCHAR(30),
    S_Phone VARCHAR(15)
);

CREATE TABLE Equipment (
    Equipment_ID SERIAL PRIMARY KEY,
    Name_e VARCHAR(50),
    Type_e VARCHAR(30),
    Status VARCHAR(30)

);


CREATE TABLE Members (
    Memberid SERIAL PRIMARY KEY,
    Name VARCHAR(50),
    DateOfBirth DATE, 
    Gender VARCHAR(10),
    Phone_num VARCHAR(15),
    Join_Date DATE DEFAULT CURRENT_DATE,
    Membership_TypeID INT,
    FOREIGN KEY (Membership_TypeID) REFERENCES MemberSType(Membership_TypeID)
);


CREATE TABLE Payment (
    Payment_ID SERIAL PRIMARY KEY,
    PaymentM VARCHAR(50),
    Amount NUMERIC(10,2),
    PaymentD DATE DEFAULT CURRENT_DATE, 
    Memberid INT,
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE Class_t (
    Class_ID SERIAL PRIMARY KEY,
    ClassN VARCHAR(50),
    Schedule VARCHAR(30),
    Duration_Minutes INT, 
    Trainer_ID INT,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)

);


CREATE TABLE Class_Members (
    Class_ID INT,
    Memberid INT,
    PRIMARY KEY (Class_ID, Memberid),
    FOREIGN KEY (Class_ID) REFERENCES Class_t(Class_ID),
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE WorkoutSession (
    Session_ID SERIAL PRIMARY KEY,
    S_Date DATE DEFAULT CURRENT_DATE,
    S_Time TIME DEFAULT CURRENT_TIME,
    Trainer_ID INT,
    Memberid INT,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE Attendance (
    Attendance_ID SERIAL PRIMARY KEY,
    A_Date DATE DEFAULT CURRENT_DATE,
    CheckInTime TIME DEFAULT CURRENT_TIME,
    CheckOutTime TIME,
    Memberid INT,
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE DietPlan (
    DietPlan_ID SERIAL PRIMARY KEY,
    PlanDetails TEXT,
    Trainer_ID INT,
    Memberid INT,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE WorkoutPlan (
    WorkoutPlan_ID SERIAL PRIMARY KEY,
    PlanDetails TEXT,
    Trainer_ID INT,
    Memberid INT,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID),
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);

CREATE TABLE Locker (
    Locker_ID SERIAL PRIMARY KEY,
    L_Num VARCHAR(30),
    Branch_ID INT,
    Memberid INT,
    FOREIGN KEY (Branch_ID) REFERENCES Branch(Branch_ID),
    FOREIGN KEY (Memberid) REFERENCES Members(Memberid)
);