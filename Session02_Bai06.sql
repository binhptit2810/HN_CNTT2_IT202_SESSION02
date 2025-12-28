create database session02_Bai06;
use session02_Bai06;

drop table Score;
drop table Student;
drop table  Subject6;

create table Student (
    student_id char(10),
    full_name varchar(100) not null,
    constraint pk_student primary key (student_id)
);
create table Subject (
    subject_id char(10),
    subject_name varchar(100) not null,
    credit int not null,
    constraint pk_subject primary key (subject_id),
    constraint chk_subject_credit check (credit > 0)
);
create table Score (
    student_id char(10),
    subject_id char(10),
    process_score decimal(4,2) not null,
    final_score decimal(4,2) not null,
    constraint pk_score primary key (student_id, subject_id),
    constraint chk_process_score check (process_score >= 0 and process_score <= 10),
    constraint chk_final_score check (final_score >= 0 and final_score <= 10),
    constraint fk_score_student foreign key (student_id)
        references Student(student_id)
        on update cascade
        on delete cascade,
    constraint fk_score_subject foreign key (subject_id)
        references Subject(subject_id)
        on update cascade
        on delete cascade
);
