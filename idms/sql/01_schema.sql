-- ============================================================
-- Internship Defence Management System (IDMS)
-- Oracle SQL: sequences and tables
-- Table design follows the "Final Table" list in the project report.
-- Run this whole script once in Oracle SQL Developer / SQL*Plus
-- or in APEX SQL Scripts.
-- ============================================================

-- ---------- Sequences ----------
CREATE SEQUENCE seq_faculty_supervisor START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_company_supervisor START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_company            START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_admin              START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_registration       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_report             START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_attendance_record  START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_internship_defence START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_evaluation         START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;

-- ---------- Supervisors, company, admin ----------
CREATE TABLE FacultySupervisor (
  f_supervisorID NUMBER,
  f_name         VARCHAR2(100) NOT NULL,
  f_department   VARCHAR2(50)  NOT NULL,
  f_phoneNumber  VARCHAR2(20),
  f_email        VARCHAR2(100),
  CONSTRAINT pk_faculty_supervisor PRIMARY KEY (f_supervisorID),
  CONSTRAINT uq_faculty_email UNIQUE (f_email)
);

CREATE TABLE CompanySupervisor (
  c_supervisorID NUMBER,
  c_name         VARCHAR2(100) NOT NULL,
  c_designation  VARCHAR2(50),
  c_phoneNumber  VARCHAR2(20),
  c_email        VARCHAR2(100),
  CONSTRAINT pk_company_supervisor PRIMARY KEY (c_supervisorID),
  CONSTRAINT uq_comp_sup_email UNIQUE (c_email)
);

CREATE TABLE Company (
  companyID         NUMBER,
  companyName       VARCHAR2(100) NOT NULL,
  com_address       VARCHAR2(200),
  com_email         VARCHAR2(100),
  com_contactNumber VARCHAR2(20),
  CONSTRAINT pk_company PRIMARY KEY (companyID),
  CONSTRAINT uq_company_email UNIQUE (com_email)
);

CREATE TABLE Admin (
  adminID NUMBER,
  a_name  VARCHAR2(100) NOT NULL,
  a_email VARCHAR2(100),
  CONSTRAINT pk_admin PRIMARY KEY (adminID),
  CONSTRAINT uq_admin_email UNIQUE (a_email)
);

-- ---------- Student ----------
CREATE TABLE Student (
  studentID        VARCHAR2(20),
  s_name           VARCHAR2(100) NOT NULL,
  s_email          VARCHAR2(100),
  s_phoneNumber    VARCHAR2(15),
  s_department     VARCHAR2(50) DEFAULT 'Computer Science and Engineering' NOT NULL,
  cgpa             NUMBER(3,2),
  completedCredits NUMBER(3) DEFAULT 0,
  f_supervisorID   NUMBER,
  c_supervisorID   NUMBER,
  companyID        NUMBER,
  CONSTRAINT pk_student PRIMARY KEY (studentID),
  CONSTRAINT uq_student_email UNIQUE (s_email),
  CONSTRAINT chk_student_phone CHECK (LENGTH(s_phoneNumber) >= 11),
  CONSTRAINT chk_student_cgpa CHECK (cgpa BETWEEN 0.00 AND 4.00),
  CONSTRAINT fk_student_faculty FOREIGN KEY (f_supervisorID) REFERENCES FacultySupervisor(f_supervisorID),
  CONSTRAINT fk_student_compsup FOREIGN KEY (c_supervisorID) REFERENCES CompanySupervisor(c_supervisorID),
  CONSTRAINT fk_student_company FOREIGN KEY (companyID)      REFERENCES Company(companyID)
);

-- ---------- Registration and report ----------
CREATE TABLE InternshipRegistration (
  registrationID     NUMBER,
  academicYear       VARCHAR2(9),
  semester           VARCHAR2(20),
  registrationDate   DATE DEFAULT SYSDATE,
  registrationStatus VARCHAR2(20) DEFAULT 'Pending',
  appointmentLetter  VARCHAR2(200),
  studentID          VARCHAR2(20) NOT NULL,
  adminID            NUMBER,
  CONSTRAINT pk_registration PRIMARY KEY (registrationID),
  CONSTRAINT chk_registration_status CHECK (registrationStatus IN ('Pending','Approved','Rejected','Completed')),
  CONSTRAINT fk_reg_student FOREIGN KEY (studentID) REFERENCES Student(studentID),
  CONSTRAINT fk_reg_admin   FOREIGN KEY (adminID)   REFERENCES Admin(adminID)
);

CREATE TABLE InternshipReport (
  reportID       NUMBER,
  reportTitle    VARCHAR2(100) NOT NULL,
  reportFile     VARCHAR2(200),
  submissionDate DATE DEFAULT SYSDATE,
  studentID      VARCHAR2(20) NOT NULL,
  CONSTRAINT pk_report PRIMARY KEY (reportID),
  CONSTRAINT fk_report_student FOREIGN KEY (studentID) REFERENCES Student(studentID)
);

-- ---------- Daily attendance ----------
CREATE TABLE AttendanceRecord (
  attendanceID       NUMBER,
  attendanceDate     DATE NOT NULL,
  checkInTime        VARCHAR2(10),
  checkOutTime       VARCHAR2(10),
  attendanceStatus   VARCHAR2(20),
  verificationStatus VARCHAR2(20) DEFAULT 'Pending',
  studentID          VARCHAR2(20) NOT NULL,
  c_supervisorID     NUMBER NOT NULL,
  CONSTRAINT pk_attendance PRIMARY KEY (attendanceID),
  CONSTRAINT chk_att_status CHECK (attendanceStatus IN ('Present','Late','Absent')),
  CONSTRAINT chk_att_verification CHECK (verificationStatus IN ('Pending','Verified','Rejected')),
  CONSTRAINT fk_att_student FOREIGN KEY (studentID)      REFERENCES Student(studentID) ON DELETE CASCADE,
  CONSTRAINT fk_att_compsup FOREIGN KEY (c_supervisorID) REFERENCES CompanySupervisor(c_supervisorID)
);

-- ---------- Defence and evaluation ----------
CREATE TABLE InternshipDefence (
  defenceID      NUMBER,
  defenceDate    DATE NOT NULL,
  defenceTime    VARCHAR2(20),
  defenceRoom    VARCHAR2(30),
  defenceStatus  VARCHAR2(20) DEFAULT 'Scheduled',
  f_supervisorID NUMBER NOT NULL,
  studentID      VARCHAR2(20) NOT NULL,
  CONSTRAINT pk_defence PRIMARY KEY (defenceID),
  CONSTRAINT chk_defence_status CHECK (defenceStatus IN ('Scheduled','Completed','Cancelled')),
  CONSTRAINT fk_defence_faculty FOREIGN KEY (f_supervisorID) REFERENCES FacultySupervisor(f_supervisorID),
  CONSTRAINT fk_defence_student FOREIGN KEY (studentID)      REFERENCES Student(studentID)
);

CREATE TABLE Evaluation (
  evaluationID   NUMBER,
  reportMarks    NUMBER(5,2),
  vivaMarks      NUMBER(5,2),
  finalMarks     NUMBER(5,2),
  finalGrade     VARCHAR2(2),
  evaluationDate DATE DEFAULT SYSDATE,
  defenceID      NUMBER NOT NULL,
  f_supervisorID NUMBER NOT NULL,
  CONSTRAINT pk_evaluation PRIMARY KEY (evaluationID),
  CONSTRAINT chk_eval_marks CHECK (reportMarks BETWEEN 0 AND 100 AND vivaMarks BETWEEN 0 AND 100 AND finalMarks BETWEEN 0 AND 100),
  CONSTRAINT chk_eval_grade CHECK (finalGrade IN ('A+','A','A-','B+','B','B-','C+','C','D','F')),
  CONSTRAINT uq_eval_defence UNIQUE (defenceID),
  CONSTRAINT fk_eval_defence FOREIGN KEY (defenceID)      REFERENCES InternshipDefence(defenceID),
  CONSTRAINT fk_eval_faculty FOREIGN KEY (f_supervisorID) REFERENCES FacultySupervisor(f_supervisorID)
);
