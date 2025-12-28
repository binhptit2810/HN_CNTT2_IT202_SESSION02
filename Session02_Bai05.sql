create database if not exists session02_bai05;
use session02_bai05;

drop table Subject5;
drop table Teacher;

create table Teacher (
    teacher_id char(10),
    full_name varchar(100) not null,
    email varchar(100) not null,

    constraint pk_teacher primary key (teacher_id),
    constraint uq_teacher_email unique (email)
);
create table Subject5 (
    subject_id char(10),
    subject_name varchar(100) not null,
    credit int not null,
    teacher_id char(10) not null,

    constraint pk_subject primary key (subject_id),
    constraint chk_subject_credit check (credit > 0),

    constraint fk_subject_teacher foreign key (teacher_id)
        references Teacher(teacher_id)
        on update cascade
        on delete restrict
);
