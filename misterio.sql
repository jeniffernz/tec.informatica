/*Missão 1: Conhecendo o Terreno
Detetive: Antes de tudo, precisamos saber com que informações podemos trabalhar. Liste todas as tabelas do
nosso banco de dados para entender a estrutura.*/

use bd_misterio;

show tables;

/*Missão 2: A Primeira Pista
Detetive: Vamos ao que interessa. Encontre o relatório do crime do tipo 'roubo' que ocorreu na 'Cidade SQL'.*/

select * from relatorio_cena_crime
where cidade like 'Cidade SQL';

/*Missão 3: Encontrando a Testemunha 1
Detetive: Vamos encontrar a primeira testemunha. O relatório diz que ela mora na última casa da rua
__________. Ordene os moradores dessa rua pelo número da casa para descobrirmos quem é.*/

select *
from pessoa
order by rua_numero;

/*Missão 4: Encontrando a Testemunha 2
Detetive: Agora, a segunda testemunha. O nome dela é ___________ e ela mora na rua _____________.*/

select * from pessoa
where nome like 'Ana%';

/*Missão 5: Juntando as Peças
Detetive: Ótimo! Agora que temos as testemunhas (_____________ e ____________), vamos ver o que elas
disseram. Encontre as transcrições de suas entrevistas.*/

select e.id_pessoa, transcricao, p.id_pessoa
from entrevista e 
join pessoa p 
on e.id_pessoa = p.id_pessoa
where nome = 'Ana Zaira' or nome = 'Carlos Lira';

/*Missão 6: A Pista da Academia
Detetive: A academia "______________" parece ser uma pista importante. Quantos membros essa academia
tem no total?*/

select count(*)
from membro_academia;

/*Missão 7: Filtrando os Suspeitos
Detetive: A pista crucial: o número de membro do ladrão começa com '_____' e ele fez check-in no dia do
crime (20240726). Quem corresponde a essa descrição?*/

select * from membro_academia 
where data_checkin like '%20240726%' and id_membro like '48Z%';

/*Missão 8: Analisando o Comportamento
Detetive: Temos dois suspeitos. Vamos ver se conseguimos mais alguma informação. Agrupe e conte os
membros da academia pelo status (ouro, prata, etc.) para ver se há algo incomum.*/

select status_membro,
count(*) as membros_quat
from membro_academia
group by status_membro;

/*Missão 9: A Pista Final
Detetive: Observe a entrevista de Marta Silva: "Ele resmungava: Quem é ______ merece um troféu Qual dos
nossos dois suspeitos tem o status citado na entrevista?*/

select transcricao
from entrevista e 
join pessoa p
on e.id_pessoa = p.id_pessoa
where nome = 'Marta Silva';

/*Refinando a Missão 9: A testemunha Ana Zaira, que estava mais perto, deu a informação mais confiável: a
mochila com o número '_____'. Vamos focar nos membros que fizeram check-in no dia do crime. Qual deles
tem o status de membro mais alto, indicando que talvez quisesse o troféu para se exibir?*/
