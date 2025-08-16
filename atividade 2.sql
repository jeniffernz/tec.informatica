use clinica;

show tables;

-- 1 count --
select count(*)
from paciente;

-- 2 count --
select count(*) from consulta
where data_hora like "2018%";

-- 3 count --
select m.nomemedico,
count(*) as codigoconsulta
from consulta c join paciente p 
on c.paciente = p.codigopaciente
join medico m 
on c.medico  = m.crm
group by m.nomemedico
order by m.nomemedico;

-- 4 max --
select max(data_hora)
from consulta;

-- 5 max --
select m.nomemedico,
max(data_hora)
from consulta c join medico m
on c.medico = m.crm
group by m.nomemedico;

-- 6 sum -- 
select sum(valor_plano)
from convenio;

-- 7 order by --
select data_hora
from consulta
order by data_hora desc;

-- 8 order by --
select m.nomemedico,
count(*) as codigoconsulta
from consulta c 
join medico m 
on c.medico  = m.crm
group by m.nomemedico
order by codigoconsulta desc;

-- 9 group by--
select m.especializacao,
count(*) as medico_quant
from medico m
group by m.especializacao
order by medico_quant desc;

-- 10  Like -- 
select* from paciente
where nomepaciente like "%Felipe%";
