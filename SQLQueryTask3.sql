create database UniversityDB

use UniversityDB

create table Faculties(
FacultyId int primary key identity,
FacultyName varchar(100) not null ,
DeanName varchar(100) 
)

create table Students(
StudentId int primary key identity,
FirstName varchar(50) not null,
LastName varchar(50) not null,
FacultyId int Foreign key references Faculties(FacultyId),
EnrollmentYear int
)

create table courses ( 
CourseId int primary key identity,
CourseName varchar(100) not null,
Credits int,
FacultyId int foreign key references Faculties(FacultyId)
)

create table Grades (
GradeId int primary key identity,
StudentId int foreign key references Students(StudentId),
CourseId int foreign key references courses(CourseId),
Grade decimal(4,2),
Semester varchar(20)
)

insert into Faculties(FacultyName , DeanName)
values('Komp elmleri' , 'Sabir Mammedov'),
('Riyaziyyat' , 'Said Mammadov'),
('Fizika' , 'Emrah Akhmedzade'),
('Kimya' , 'Fidan Teymurova')

insert into Students(FirstName , LastName , FacultyId , EnrollmentYear)
values ('Amin' , 'Guliyev' , 1, 2023),
('Fexri' , 'Bayramzade' , 1,	2023),
('Zahide' , 'Mecidova' , 2, 2022),
('Inqilab' , 'InqilabSoyd' , 3,2021),
('Terlan' , 'Shirinov' , 4, 2019),
('Nurlan' , 'Nurlanov' , null , 2020)

update Students set EnrollmentYear = 2022
where FirstName = 'Fexri'

insert into courses(CourseName , Credits , FacultyId)
values ('c# Proqramlasdirma' , 9 , 1),
('backend Proqramlasdirma' , 8 , 1),
('Kesr ededler' , 5 , 3),
('Fizika esaslka esaslari' , 5 , 2),
('Kimya esaslari ' , 7 , 4)


insert into Grades(StudentId, CourseId , Grade , Semester)
values(1,1,85,'semester-1'),
(2,2,95,'semester-1'),
(3,1,75,'semester-1'),
(4,4,65,'semester-1'),
(5,5,80,'semester-1'),
(1,2,82,'semester-1'),
(3,3,81,'semester-1')

update Grades set CourseId = 3
where StudentId = 5

SELECT s.FirstName, s.LastName, c.CourseName, g.Grade
FROM Grades g
JOIN Students s ON g.StudentID = s.StudentID
JOIN Courses c ON g.CourseID = c.CourseID
WHERE g.Grade > 80 

select * from Students
where EnrollmentYear=2022 and FacultyId=1


select s.FirstName, s.LastName , c.CourseName , g.Grade , f.FacultyName from Grades as g
join Students as s on g.StudentId = s.StudentId
join courses as c on g.CourseId = c.CourseId
join Faculties as f on s.FacultyId = f.FacultyId


SELECT s.FirstName, s.LastName, c.CourseName , g.Grade , f.FacultyName 
FROM Students s
LEFT JOIN Faculties f ON s.FacultyID = f.FacultyID
Left JOIN Grades g ON s.StudentID = g.StudentID
LEFT JOIN Courses c ON g.CourseID = c.CourseID;


SELECT c.CourseName, s.FirstName, s.LastName, g.Grade
FROM Courses c
LEFT JOIN Grades g ON c.CourseID = g.CourseID
LEFT JOIN Students s ON g.StudentID = s.StudentID;
