SELECT name, marks,
       DECODE(marks,
              GREATEST(marks, 90), 'A',
              GREATEST(marks, 80), 'B',
              GREATEST(marks, 70), 'C',
              'F') AS assign_grades
FROM STUDENTS;


CREATE TABLE ORDERS (status varchar2(50));

INSERT INTO ORDERS VALUES ('P');
INSERT INTO ORDERS VALUES ('P');
INSERT INTO ORDERS VALUES ('S');
INSERT INTO ORDERS VALUES ('S');
INSERT INTO ORDERS VALUES ('D');
INSERT INTO ORDERS VALUES ('D');

SELECT status , DECODE(status,'P','Pending' , 'S' , 'Shipped' ,'D' , 'Delivered' ) AS full_status FROM ORDERS;