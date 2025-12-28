create database session02_bai03;
use session02_bai03;

drop table Student;
drop table Subject1;

create table Student (
    student_id char(10),
    full_name varchar(100) not null,
    constraint pk_student primary key (student_id)
);
create table Subject1 (
    subject_id char(10),
    subject_name varchar(100) not null,
    credit int not null,
    constraint pk_subject primary key (subject_id),
    constraint chk_subject_credit check (credit > 0)
);
