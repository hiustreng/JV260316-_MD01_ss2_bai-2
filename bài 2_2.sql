create table university.students(
                                 students_id  serial primary key,
                                 first_name  varchar(50) not null,
                                 last_name varchar(50)not null ,
                                 birth_date date,
                                 email text not null unique
);
create table university.courses(
                                courses_id serial PRIMARY KEY ,
                                courses_name varchar(100) not null ,
                                credits int check ( credits>0 )
);
create table university.Enrollments(
                                    Enrollments_id serial primary key ,
                                    students_id int,
                                    foreign key (students_id) references university.students(students_id),
                                    courses_id int,
                                    foreign key (courses_id) references  university.courses(courses_id),
                                    enroll_date date
);
