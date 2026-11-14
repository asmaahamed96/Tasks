SELECT REPLACE('database','a','@')rpl FROM dual;

SELECT REPLACE('old','old','new')rpl FROM dual;

CREATE TABLE PRODUCT (product_name varchar2(50));
INSERT INTO PRODUCT (product_name) VALUES ('Laptop');
INSERT INTO PRODUCT (product_name) VALUES ('Mouse');
INSERT INTO PRODUCT (product_name) VALUES ('Keyboard');

SELECT LPAD(product_name,15,'*')PAD FROM PRODUCT;

SELECT RPAD(product_name,15,'#')PAD FROM PRODUCT;


