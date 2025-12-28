create database session02_bai02;
use session02_bai02;

drop table Student;
drop table Class;

-- TAO BANG CLASS
create table Class (
    class_id char(10),
    class_name varchar(100) not null,
    school_year varchar(20) not null,

    constraint pk_class primary key (class_id)
);
create table Student (
    student_id char(10),
    full_name varchar(100) not null,
    birthday date not null,
    class_id char(10) not null,

    constraint pk_student primary key (student_id),

    constraint fk_student_class foreign key (class_id)
        references Class(class_id)
);
