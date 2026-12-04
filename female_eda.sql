-- Examines the structure and columns of the female coaches table
describe female_coaches;

-- Creates a CTE combining female player, national team, and coach information
-- Creates a second CTE to calculate a combined player attribute score

with female_football_players as(
select fp.*,

ft.overall team_overall,
ft.team_name,
ft.fifa_version team_fifa_version,
ft.team_id,
ft.league_name,
ft.rival_team,
ft.nationality_name team_nationality,
ft.attack ,
ft.coach_id team_coach_id,
ft.midfield,
ft.defence,
fc.coach_id,
fc.short_name coach_name,
fc.nationality_name coach_nationality_name

 from female_players fp
left join female_teams ft on
fp.nation_team_id=ft.team_id
and fp.fifa_version=ft.fifa_version

left join female_coaches fc on
ft.coach_id =fc.coach_id


),
player_attributes as
(
select short_name, pace, shooting, dribbling ,passing,
fifa_version, (pace + shooting + dribbling + passing)/4 attribute_score
from female_football_players
where pace is not null and shooting is not null 
and dribbling is not null and passing is not null
)

-- Displays all records from the combined female player dataset
-- select * from female_football_players

-- *********************PLAYER PERFORMANCE ANALYSIS**************************

-- Identifies the top three highest-rated players across each FIFA edition
-- select * from (
-- select overall, short_name,fifa_version,
-- rank() 
-- over(partition by fifa_version order by overall desc) rank_across_fifa_version  
-- from female_football_players

-- -- where rank_across_fifa_version <=3
-- order by fifa_version, overall desc)efvf
-- where rank_across_fifa_version <=3
-- order by fifa_version, rank_across_fifa_version 

-- Identifies the top three players with the highest attacking attributes in each FIFA edition
-- attack_attributes
-- select * from(
-- select attack, short_name, fifa_version, 
-- rank() over(partition by fifa_version order by attack desc) attack_ranked
-- from female_football_players)aceva
-- where attack_ranked<= 3
-- order by fifa_version, attack_ranked

-- Identifies the top three players with the highest defending attributes in each FIFA edition
-- select * from(
-- select defending, short_name, fifa_version, 
-- rank() over(partition by fifa_version order by defending desc) defense_ranked
-- from female_football_players)aceva
-- where defense_ranked <= 3 order by fifa_version, defense_ranked

-- Splits players into their individual positions and ranks them by overall rating
-- within each position and FIFA edition
-- select p.short_name ,trim(pos.position) player_position,p.overall,p.fifa_version,
-- rank() over(partition by p.fifa_version,
-- trim(pos.position) order by p.overall desc)position_rank from female_football_players p
-- join json_table(
-- concat('["', replace(p.player_positions, ', ',' " '), '"]'), '$[*]' columns(position varchar(20) path '$')
-- )pos
-- order by p.fifa_version,player_position, position_rank

-- Retrieves the top 10 highest-rated players in each position across FIFA editions
-- using individual player position extraction
-- select * from(
-- SELECT
--     p.short_name,
--     TRIM(pos.position) AS player_position,
--     p.overall,
--     p.fifa_version,

--     RANK() OVER (
--         PARTITION BY p.fifa_version, TRIM(pos.position)
--         ORDER BY p.overall DESC
--     ) AS position_rank

-- FROM female_football_players p

-- JOIN JSON_TABLE(
--     CONCAT(
--         '["',
--         REPLACE(p.player_positions, ', ', '","'),
--         '"]'
--     ),
--     '$[*]' COLUMNS (
--         position VARCHAR(20) PATH '$'
--     )
-- ) AS pos
-- -- where position_rank <=10
-- ORDER BY p.fifa_version, player_position, position_rank)hbuygv
-- where position_rank<=10

-- Identifies the top three players with the highest combined pace, shooting,
-- dribbling, and passing attribute scores in each FIFA edition
-- select* from(select *,rank() over(partition by fifa_version 
-- order by attribute_score desc)ranked_scores from player_attributes)fafa
-- where ranked_scores<=3

-- ****************AGE AND CAREER ANALYSIS*********************

-- Displays all records from the combined female player dataset
-- SELECT * from female_football_players

-- Identifies the five youngest players in each FIFA edition
-- select * from(select short_name,long_name, fifa_version, age, 
-- rank() over(partition by fifa_version order by age)age_ranked from female_football_players)jhgg
-- where age_ranked<=5

-- Calculates the average age of players in each team across FIFA editions
-- select team_name,fifa_version, avg(age)avg_age from female_football_players
-- group by team_name, fifa_version
-- order by fifa_version desc, avg_age 

-- Groups players into age categories and calculates their average overall rating,
-- average potential, and player count across FIFA editions
-- select 
-- case
-- when age<20 then 'young talents'
-- when age<=24 then 'emerging players'
-- when age <=29 then 'prime players'
-- when age <=34 then 'experienced players'
-- when age >34 then 'veteran players'
-- end age_grouping,
-- fifa_version, count(*) num,
-- avg(overall),
-- avg(potential)
-- from female_football_players
-- where age is not null
-- group by fifa_version, age_grouping
-- order by fifa_version desc, num

-- ***************Nationality $ Geographical Analysis*****************

-- Analyzes the distribution of female players by nationality across FIFA editions
-- select  fifa_version,nationality_name, count(*) num
-- from female_football_players
-- group by fifa_version, nationality_name
-- order by num desc

-- Identifies the five nationalities with the highest average player overall rating
-- in each FIFA edition
-- select * from(select nationality_name,fifa_version ,avg(overall),
-- rank() over(partition by fifa_version order by avg(overall) desc) country_ranked
--  from female_football_players
--  group by fifa_version, nationality_name
--  order by fifa_version desc)sbbsr
--  where country_ranked <=5 

-- Identifies the five nationalities with the highest average player potential
-- in each FIFA edition
-- select * from(select nationality_name,fifa_version ,avg(potential),
-- rank() over(partition by fifa_version order by avg(potential) desc) country_ranked
--  from female_football_players
--  group by fifa_version, nationality_name
--  order by fifa_version desc)sbbsr
--  where country_ranked <=5 

-- Identifies the top three nationalities by average elite-player rating,
-- using players with an overall rating of at least 85
--  select * from(
--  select nationality_name, fifa_version, avg(elite_distribution), 
--  rank() over(partition by fifa_version order by avg(elite_distribution) desc)ranked_nation from(
--  select nationality_name, 
--  fifa_version, (potential + overall)/2 elite_distribution
--  from female_football_players
-- where overall>=85)frffr
-- group by fifa_version, nationality_name)wdcaw
-- where ranked_nation <=3

-- **********************CLUB $ TEAM PERFORMANCE ANALYSIS*********************

-- Identifies the top 10 highest-rated national teams in each FIFA edition
-- select * from(select team_name, fifa_version, overall,
-- rank() over(partition by fifa_version order by overall desc)ranked_team
-- from female_teams)wede
-- where ranked_team<=10

-- Ranks national teams by their attacking ratings in each FIFA edition
-- and retrieves the top five teams
-- select * from(select  team_name, fifa_version, attack, 
-- rank() over(partition by fifa_version order by attack)attribute_ranked from female_teams)sersr
-- where attribute_ranked<=5

-- Compares team attacking and defensive ratings to classify their tactical strength
-- select team_name, fifa_version, (attack-defence) attrbute_comparison,
-- case
-- 	when attack > defence then 'attack dominant'
-- 	when defence > defence then 'defence dominant '
--     else
--     'balanced' 
-- end comparison
-- from female_teams

-- Groups players into age categories for each team and FIFA edition,
-- calculating player count, average overall rating, and average potential
--  select 
-- case
-- when age<20 then 'young talents'
-- when age<=24 then 'emerging players'
-- when age <=29 then 'prime players'
-- when age <=34 then 'experienced players'
-- when age >34 then 'veteran players'
-- end age_grouping,
-- team_name,
-- fifa_version, count(*) num,
-- avg(overall),
-- avg(potential)
-- from female_football_players
-- where age is not null
-- group by fifa_version,team_name, age_grouping
-- order by fifa_version desc, num

-- Calculates the average player age for each team across FIFA editions
-- select fifa_version, team_name, avg(age) from female_football_players
-- group by fifa_version, team_name



-- ********************COACHING ANALYSIS*********************

-- Counts the total number of records in the female coaches table
-- select count(*) from female_coaches

-- Retrieves female coaches' names and nationalities, excluding missing names
--  select nationality_name, short_name
-- from female_coaches
-- where short_name is not null
-- order by nationality_name

-- Groups female coaches into age categories
-- and displays their names
--  select 
-- case
-- when age<20 then 'young talents'
-- when age<=24 then 'emerging players'
-- when age <=29 then 'prime players'
-- when age <=34 then 'experienced players'
-- when age >34 then 'veteran players'
-- end age_grouping,
-- short_name
-- from female_coaches
-- where age is not null
-- order by fifa_version desc

-- Calculates the current age of female coaches from their dates of birth
-- select (coach_age) from(select short_name, dob, timestampdiff(year, dob, curdate()) coach_age
-- from female_coaches)fvsvbf

select (coach_age) from(select short_name, dob, timestampdiff(year, dob, curdate()) coach_age
from female_coaches)fvsvbf






;

-- Examines the structure and columns of the female coaches table
describe female_coaches;