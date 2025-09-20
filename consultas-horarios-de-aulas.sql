--A quantidade de horas que cada professor tem comprometido em aulas - Então faça uma consulta SQL que traga essa informação.
select t."name" as nome_professor, sum(cs.end_time - cs.start_time) as horas_em_aulas from class_schedule cs 
join "class" c on c.id = cs.class_id 
join subject s on s.id = c.subject_id 
join professor p on p.id = s.professor_id 
join title t on t.id = p.title_id group by t.name ;

--Lista de salas com horários livres e ocupados - Pode usar SQL e a linguagem de programação que achar melhor.
select 
distinct b.name as predio, 
r.id as id_sala,
case 
	when cs.start_time is null
	then 'Livre'
	else 'Ocupada'
end as status
from room r 
left join class_schedule cs on cs.room_id = r.id
join building b on b.id = r.building_id ;