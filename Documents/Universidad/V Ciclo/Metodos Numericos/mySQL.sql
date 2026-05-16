use matlab1104a;
insert into usuario (ESTADO,USUARIO,CONTRASENIA) values(1,"josue","JosueDxD");
insert into usuario (ESTADO,USUARIO,CONTRASENIA) values(1,"manases","ManaDxD");
insert into usuario (ESTADO,USUARIO,CONTRASENIA) values(1,"henrry","HenrryDxD");

select * from usuario;

delete from usuario where id_usuario=2;
select * from usuario;

update usuario set   CONTRASENIA="9876" where id_usuario=3;
select * from usuario;

insert into dato (ESTADO,VALOR_X,VALOR_Y,ID_USUARIO) values (1,89,60,1);
insert into dato (ESTADO,VALOR_X,VALOR_Y,ID_USUARIO) values (1,90,65,1);
insert into dato (ESTADO,VALOR_X,VALOR_Y,ID_USUARIO) values (1,9,40,1)
