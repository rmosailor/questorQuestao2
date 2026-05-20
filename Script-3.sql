CREATE TABLE PRODUTO
( id integer PRIMARY KEY , 
  marca varchar(100), 
  modelo varchar(100), 
  ano_fabricacao integer,
  id_regra integer
 );

alter table PRODUTO
  add constraint fk_produto_regra
  foreign key (id_regra) references PRODUTOREGRA(id);

CREATE SEQUENCE sq_produto;

CREATE TRIGGER trProdutoPk for PRODUTO
   BEFORE insert
   POSITION 0
   AS
 BEGIN
 	NEW.id = NEXT VALUE FOR sq_produto;
 END;

CREATE TABLE PRODUTOREGRA
( id integer PRIMARY KEY ,
  mensagem varchar(100)
);

  
  
