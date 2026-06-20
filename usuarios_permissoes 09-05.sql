use bd_notas

select * from Tb_cliente

-- cria o login usuário 1

create login Flora  
with password = 'SenhaForte@123';
Go

-- cria um usuário para o login usuário 1

create user Flora 
for login Flora;
go

-- insere um membro à permissão datareader usuário 1

alter role db_datareader ADD MEMBER Flora;
go

-- executa uma query como o usuário 1 criado

execute as user = 'Flora'
select * from Tb_cliente

-- verifica os usuários existentes

select * from sys.database_principals;

-- cria o login usuário 2

create login Diego
with password = 'Diego@321';
go

-- cria um usuário para o login usuário 2

create user Diego
for login Diego;
GO

-- insere um membro à permissão datareader usuário 2

alter role db_datareader ADD MEMBER Diego;
go

-- executa uma query como o usuário 2 criado

use BD_NOTAS
execute as user = 'Diego'
select * from Tb_cliente
