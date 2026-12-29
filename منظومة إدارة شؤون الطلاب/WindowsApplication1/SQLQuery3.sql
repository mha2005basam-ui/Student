use Database1
go
CREATE TABLE [dbo].[Users]
(
    user_id INT IDENTITY(1,1) PRIMARY KEY,

    username NVARCHAR(50) NOT NULL UNIQUE,

    password_hash NVARCHAR(50) NOT NULL,

    email NVARCHAR(50),

    account_type NVARCHAR(30) NOT NULL,

    is_active BIT NOT NULL,

    created_at DATETIME NOT NULL,

    last_login DATETIME
)

CREATE TABLE [dbo].[Permissions]
(
    permission_id INT IDENTITY(1,1) PRIMARY KEY,

    permission_code NVARCHAR(50) NOT NULL UNIQUE,

    permission_name NVARCHAR(50) NOT NULL
)

CREATE TABLE [dbo].[Student]
(
    student_id INT IDENTITY(1,1) PRIMARY KEY,

    user_id INT NOT NULL UNIQUE
        REFERENCES [dbo].[Users](user_id),

    student_number NVARCHAR(50) NOT NULL UNIQUE,

    first_name NVARCHAR(50) NOT NULL,

    last_name NVARCHAR(50) NOT NULL,

    phone NVARCHAR(50),

    enrollment_date DATE NOT NULL,

    status NVARCHAR(50) NOT NULL
)

CREATE TABLE [dbo].[STUDENT_AFFAIRS_EMPLOYEE]
(
    employee_id INT IDENTITY(1,1) PRIMARY KEY,

    user_id INT NOT NULL UNIQUE
        REFERENCES [dbo].[Users](user_id),

    employee_number NVARCHAR(50) NOT NULL UNIQUE,

    first_name NVARCHAR(50) NOT NULL,

    last_name NVARCHAR(50) NOT NULL,

    job_title NVARCHAR(50) NOT NULL,

    phone NVARCHAR(50),

    hire_date DATE NOT NULL
)

CREATE TABLE [dbo].[USER_PERMISSION]
(
    user_permission_id INT IDENTITY(1,1) PRIMARY KEY,

    user_id INT NOT NULL
        REFERENCES [dbo].[Users](user_id),

    permission_id INT NOT NULL
        REFERENCES [dbo].[Permissions](permission_id),

    granted_by INT
        REFERENCES [dbo].[Users](user_id),

    granted_at DATETIME NOT NULL,

    is_active BIT NOT NULL
)

CREATE TABLE [dbo].[LOGIN_LOG]
(
    login_log_id INT IDENTITY(1,1) PRIMARY KEY,

    user_id INT
        REFERENCES [dbo].[Users](user_id),

    ip_address NVARCHAR(50),

    attempted_at DATETIME NOT NULL,

    success BIT NOT NULL
)

CREATE TABLE [dbo].[Course]
(
    course_code NVARCHAR(50) PRIMARY KEY,

    course_name NVARCHAR(50) NOT NULL,

    description NVARCHAR(50),

    credit_units INT NOT NULL
)

CREATE TABLE [dbo].[Semester]
(
    semester_id INT IDENTITY(1,1) PRIMARY KEY,

    semester_name NVARCHAR(50) NOT NULL,

    academic_year NVARCHAR(50) NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    status NVARCHAR(50) NOT NULL
)

CREATE TABLE [dbo].[COURSE_OFFERING]
(
    offering_id INT IDENTITY(1,1) PRIMARY KEY,

    course_code NVARCHAR(50) NOT NULL
        REFERENCES [dbo].[Course](course_code),

    semester_id INT NOT NULL
        REFERENCES [dbo].[Semester](semester_id),

    employee_id INT NOT NULL
        REFERENCES [dbo].[STUDENT_AFFAIRS_EMPLOYEE](employee_id),

    section_number NVARCHAR(50) NOT NULL,

    capacity INT NOT NULL,

    schedule NVARCHAR(50)
)

CREATE TABLE [dbo].[Enrollment]
(
    enrollment_id INT IDENTITY(1,1) PRIMARY KEY,

    student_id INT NOT NULL
        REFERENCES [dbo].[Student](student_id),

    offering_id INT NOT NULL
        REFERENCES [dbo].[COURSE_OFFERING](offering_id),

    enrollment_date DATETIME NOT NULL,

    status NVARCHAR(50) NOT NULL
)

CREATE TABLE [dbo].[Grade]
(
    grade_id INT IDENTITY(1,1) PRIMARY KEY,

    enrollment_id INT NOT NULL UNIQUE
        REFERENCES [dbo].[Enrollment](enrollment_id),

    score DECIMAL(5,2) NOT NULL,

    letter_grade NVARCHAR(50),

    graded_at DATETIME NOT NULL,

    graded_by INT
        REFERENCES [dbo].[STUDENT_AFFAIRS_EMPLOYEE](employee_id)
)

CREATE TABLE [dbo].[DATA_CHANGE_REQUEST]
(
    request_id INT IDENTITY(1,1) PRIMARY KEY,

    user_id INT NOT NULL
        REFERENCES [dbo].[Users](user_id),

    submitted_at DATETIME NOT NULL,

    status NVARCHAR(50) NOT NULL,

    reviewed_by INT
        REFERENCES [dbo].[Users](user_id),

    reviewed_at DATETIME,

    review_notes NVARCHAR(50)
)

CREATE TABLE [dbo].[CHANGE_REQUEST_DETAIL]
(
    detail_id INT IDENTITY(1,1) PRIMARY KEY,

    request_id INT NOT NULL
        REFERENCES [dbo].[DATA_CHANGE_REQUEST](request_id),

    field_name NVARCHAR(50) NOT NULL,

    old_value NVARCHAR(50),

    new_value NVARCHAR(50) NOT NULL
)