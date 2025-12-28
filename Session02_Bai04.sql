create database session02_bai04;
use session02_bai04;
drop table Enrollment;
drop table  Student2;
drop table  Subject2;
create table Student2 (
    student_id char(10),
    full_name varchar(100) not null,
    constraint pk_student primary key (student_id)
);
create table Subject2 (
    subject_id char(10),
    subject_name varchar(100) not null,
    credit int not null,

    constraint pk_subject primary key (subject_id),
    constraint chk_subject_credit check (credit > 0)
);
create table Enrollment (
    student_id char(10),
    subject_id char(10),
    enroll_date date not null,
    constraint pk_enrollment primary key (student_id, subject_id),
    constraint fk_enroll_student foreign key (student_id)
        references Student(student_id)
        on update cascade
        on delete cascade,
    constraint fk_enroll_subject foreign key (subject_id)
        references Subject(subject_id)
        on update cascade
        on delete cascade
);
