CREATE TABLE EMP_TEST (name varchar2(50));
INSERT INTO EMP_TEST VALUES ('        Ahmed        ');
INSERT INTO EMP_TEST VALUES ('        Ola        ');
INSERT INTO EMP_TEST VALUES ('        Omar        ');
INSERT INTO EMP_TEST VALUES ('        Rana        ');
INSERT INTO EMP_TEST VALUES ('        Mohamed        ');
SELECT trim (BOTH ' ' FROM name) trm FROM EMP_TEST;
SELECT ltrim (name ,' ')trm FROM EMP_TEST;
SELECT rtrim (name,' ')trm FROM EMP_TEST;

SELECT trim (BOTH '*' FROM '******Ahmed*****') trm FROM dual;


