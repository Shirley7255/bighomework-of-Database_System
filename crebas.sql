/*==============================================================*/
/* DBMS name:      MySQL 5.0                                    */
/* Created on:     2025/4/14 15:57:29                           */
/*==============================================================*/


drop table if exists 学生;

drop table if exists 开课记录;

drop table if exists 教师;

drop table if exists 用户;

drop table if exists 管理员;

drop table if exists 课程;

drop table if exists 选课;

drop table if exists 选课记录;

/*==============================================================*/
/* Table: 学生                                                    */
/*==============================================================*/
create table 学生
(
   id                   char(256) not null,
   姓名                   char(256) not null,
   密码                   char(256) not null,
   专业                   char(256),
   年级                   char(256),
   primary key (id)
);

/*==============================================================*/
/* Table: 开课记录                                                  */
/*==============================================================*/
create table 开课记录
(
   开课ID                 char(256) not null,
   课号                   char(256),
   id                   char(256),
   教师ID                 char(256),
   学期                   char(256),
   时间                   char(256),
   地点                   char(256),
   容量                   char(256),
   primary key (开课ID)
);

/*==============================================================*/
/* Table: 教师                                                    */
/*==============================================================*/
create table 教师
(
   id                   char(256) not null,
   姓名                   char(256) not null,
   密码                   char(256) not null,
   院系                   char(256),
   primary key (id)
);

/*==============================================================*/
/* Table: 用户                                                    */
/*==============================================================*/
create table 用户
(
   id                   char(256) not null,
   姓名                   char(256) not null,
   密码                   char(256) not null,
   primary key (id)
);

/*==============================================================*/
/* Table: 管理员                                                   */
/*==============================================================*/
create table 管理员
(
   管理员工号                char(256) not null,
   管理员姓名                char(256),
   联系方式                 char(256),
   primary key (管理员工号)
);

/*==============================================================*/
/* Table: 课程                                                    */
/*==============================================================*/
create table 课程
(
   课号                   char(256) not null,
   课名                   char(256),
   学分                   char(256),
   简介                   char(256),
   primary key (课号)
);

/*==============================================================*/
/* Table: 选课                                                    */
/*==============================================================*/
create table 选课
(
   id                   char(256) not null,
   学生学号                 char(256) not null,
   选课课号                 char(256) not null,
   primary key (id, 学生学号, 选课课号)
);

/*==============================================================*/
/* Table: 选课记录                                                  */
/*==============================================================*/
create table 选课记录
(
   学生学号                 char(256) not null,
   选课课号                 char(256) not null,
   primary key (学生学号, 选课课号)
);

alter table 学生 add constraint FK_Inheritance_1 foreign key (id)
      references 用户 (id) on delete restrict on update restrict;

alter table 开课记录 add constraint FK_对应 foreign key (课号)
      references 课程 (课号) on delete restrict on update restrict;

alter table 开课记录 add constraint FK_开课 foreign key (id)
      references 教师 (id) on delete restrict on update restrict;

alter table 教师 add constraint FK_Inheritance_2 foreign key (id)
      references 用户 (id) on delete restrict on update restrict;

alter table 选课 add constraint FK_选课 foreign key (id)
      references 学生 (id) on delete restrict on update restrict;

alter table 选课 add constraint FK_选课2 foreign key (学生学号, 选课课号)
      references 选课记录 (学生学号, 选课课号) on delete restrict on update restrict;

