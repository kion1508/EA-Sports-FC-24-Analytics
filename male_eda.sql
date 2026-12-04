-- Creates the database for the EA Sports FC project
create database EA_Sports_FC;

-- Displays all records from the male coaches, players, and teams tables
select * from male_coaches;
select * from male_players;
select * from male_teams;

-- Examines the structure and columns of the three male dataset tables
describe male_coaches;
describe male_players;
describe male_teams;


-- Creates a CTE combining male player, team, and coach information
-- Also creates a second CTE combining team and coach information

with male_football_players as
(
select mp.*,
mp.overall as player_overall, 
mt.team_name, 
mt.overall team_overall,
mt.attack,
mt.midfield,
mt.defence,
mt.coach_id ,
mc.long_name as coach_name
from 
male_players mp
left join male_teams mt
on mp.club_team_id = mt.team_id
and mp.fifa_version=mt.fifa_version

left join male_coaches mc
on mt.coach_id=mc.coach_id
),
male_players_coaches as(
select mt.*, mc.long_name,mc.nationality_name coache_nationality,
mc.dob from male_teams mt
left join male_coaches mc
on mt.coach_id = mc.coach_id

)

-- PLAYER PERFORMANCE ANALYSIS
-- Retrieves the top 10 highest-rated players in FIFA 24
-- player_performance 
-- select long_name,team_name,player_overall from male_football_players
-- where fifa_version=24
-- order by player_overall desc
-- limit 10

-- PLAYER POTENTIAL ANALYSIS
-- Retrieves the top 10 players with the highest potential in FIFA 24
-- player_potential 
-- select long_name,team_name,potential from male_football_players
-- where fifa_version=24
-- order by potential desc
-- limit 10

-- TEAM SQUAD ANALYSIS
-- Calculates the average player age and player count for each team in FIFA 24

-- avg players in every team

-- select round(avg(age),2),fifa_version, team_name, count(distinct player_id)number_of_players from male_football_players
-- where team_name is not null and fifa_version = 24
-- group by team_name, fifa_version
-- order by number_of_players desc


-- Displays the results of previously created player performance and squad analysis queries
-- select * from player_performance
-- select * from average_age_in_teams

-- Displays the player potential analysis results
-- select * from player_potential

-- Retrieves the top 10 players with the highest potential across all FIFA editions
-- select long_name,team_name,potential from male_football_players
-- order by potential desc
-- limit 10

-- Calculates the average age of players across each FIFA edition
-- select round(avg(age),2), fifa_version
-- from male_football_players
-- group by fifa_version

-- Retrieves players above 70 overall rating in FIFA 24, ordered by rating
-- select age, overall from male_football_players
-- where overall > 70
-- and fifa_version =24
-- order by overall desc

-- Identifies the 10 oldest players with an assigned team
-- select age, team_name from male_football_players
-- where team_name is not null
-- order by age desc
-- limit 10


-- PLAYER MARKET VALUE ANALYSIS
-- Retrieves the 10 most valuable players in FIFA 24
-- select long_name, value_eur, team_name from male_football_players
-- where team_name is not null and fifa_version = 24
-- order by value_eur desc
-- limit 10

-- Calculates total squad market value and player count for the top 10 teams in FIFA 24
-- select sum(value_eur) total_market_value, team_name,count(distinct(player_id)) from male_football_players
-- where team_name is not null
-- and fifa_version=24
-- group by team_name
-- order by total_market_value desc
-- limit 10

-- Retrieves the 10 highest-paid players in FIFA 24
-- select wage_eur, long_name,club_name from male_football_players
-- where fifa_version=24
-- -- group by long_name
-- order by wage_eur desc limit 10

-- Calculates the total market value of each team's squad in FIFA 24
-- select  team_name, sum(value_eur) from male_football_players
-- where team_name is not null
-- and fifa_version=24
-- group by team_name 

-- Identifies clubs with the most valuable squads based on average player value,
-- average overall rating, average potential, and squad size
-- clubs with the most valuable squads
-- select * from
-- (select team_name, round(avg(value_eur),2) avg_value,
-- round(avg(overall), 2)avg_overall,
--  round(avg(potential),2)avg_potential,count(*) number_of_players
-- from male_football_players
-- where team_name is not null
-- and fifa_version=24
-- group by team_name
-- order by avg_value desc limit 20) squad_value
-- where avg_overall>=75
-- order by avg_potential desc

-- Retrieves the 10 most valuable players in FIFA 24, alongside their overall ratings
-- select long_name,overall,value_eur 
-- from male_football_players
-- where fifa_version=24
-- order by value_eur desc limit 10


-- PLAYER CHARACTERISTICS ANALYSIS
-- Analyzes player preferred-foot distribution in FIFA 24
-- select preferred_foot, count(*),count(*)*100 / sum(count(*)) over()
-- from  male_football_players
-- where fifa_version =24
-- group by preferred_foot

-- Counts the total number of records in the male players table
-- select count(*) from male_players;

-- Analyzes the distribution and percentage of player work rates in FIFA 24
-- select work_rate,count(*),round((count(*)*100)/sum(count(*)) over(),2)
--  from male_football_players
--  where fifa_version=24
--  group by work_rate

-- Separates combined work rates into attacking and defensive categories
-- and counts players for each combination
-- select substring_index(work_rate,'/',1) as attacking_workrate,
-- substring_index(work_rate,'/',-1)as defensive_workrate,
-- count(*)
-- from male_football_players
-- where fifa_version=24
-- group by attacking_workrate, defensive_workrate


-- Compares the distribution and percentage of attacking and defensive work rates
-- separately in FIFA 24
-- select "Attacking" as work_rate_type,
-- substring_index(work_rate,'/',1) work_rate,count(*)total_palyers, round((count(*)*100)/sum(count(*)) over(),2)
-- from male_football_players
-- where fifa_version=24
-- group by work_rate
--  union all
-- select "Defensive" as work_rate_type,
-- substring_index(work_rate,'/',-1) work_rate,count(*)total_palyers, round((count(*)*100)/sum(count(*)) over(),2)
-- from male_football_players
-- where fifa_version=24
-- group by work_rate

-- Retrieves players with a High/High attacking and defensive work-rate combination
-- select long_name, work_rate from male_football_players
-- where fifa_version = 24 
-- and work_rate="High/High"


-- Counts the records in the combined team and coach dataset
-- select count(*) from male_players_coaches

-- COACH PERFORMANCE ANALYSIS

-- Identifies the top three highest-rated teams managed by coaches in each FIFA edition
-- coaches that manage the highest rated teams in every fifa version
-- select * from(
-- select team_name,
-- long_name,
-- fifa_version, 
-- overall, 
-- rank() over(partition by fifa_version
-- order by overall desc) team_ranks
-- from male_players_coaches
-- )ranked_ratings_per_fifa_version
-- where team_ranks<=3
-- order by fifa_version desc, team_ranks asc


-- Identifies the three teams with the strongest attacking ratings in each FIFA edition
-- coaches that have the strongest attacking teams
-- select * from(
-- select team_name,
-- long_name,
-- fifa_version, 
-- attack, 
-- rank() over(partition by fifa_version
-- order by attack desc) team_ranks
-- from male_players_coaches
-- )ranked_ratings_per_fifa_version
-- where team_ranks<=3
-- order by fifa_version desc, team_ranks asc

-- Identifies the three teams with the strongest defensive ratings in each FIFA edition
-- select * from(
-- select team_name,
-- long_name,
-- fifa_version, 
-- defence, 
-- rank() over(partition by fifa_version
-- order by defence desc) team_ranks
-- from male_players_coaches
-- )ranked_ratings_per_fifa_version
-- where team_ranks<=3
-- order by fifa_version desc, team_ranks asc

-- Ranks coaches by the combined overall ratings of their players in each FIFA edition
-- select * from (
-- select sum(overall) total_player_rating ,coach_name,fifa_version,
--  rank() over( partition by fifa_version order by sum(overall) desc) coach_rank from male_football_players
-- where coach_name is not null
-- group by fifa_version, coach_name) ranked_coaches
-- where coach_rank<=3
-- order by fifa_version desc, coach_rank asc

-- Counts players below 22 years managed by each coach across FIFA editions
-- select coach_name,count(*) ,
-- fifa_version
-- from male_football_players
-- where age<22
-- and coach_name is not null
-- group by fifa_version, coach_name
-- order by fifa_version desc, count(*) desc


-- COUNTRY ANALYSIS

-- Identifies the top 10 nationalities with the highest number of distinct players
-- select nationality_name, count(distinct player_id) no_of_players from male_football_players
-- group by nationality_name
-- order by no_of_players desc limit 10

-- Identifies the top three nationalities with the highest average player overall rating
-- in each FIFA edition
-- select * from(
-- select nationality_name, fifa_version, round(avg(overall),2),
-- rank() over(partition by fifa_version order by avg(overall)) country_ratings from male_football_players
-- where nationality_name is not null
-- group by nationality_name, fifa_version)nhuk
-- where country_ratings <=3

-- Identifies the top three nationalities with the highest average player potential
-- in each FIFA edition
-- select * from(
-- select nationality_name, fifa_version, round(avg(potential),2),
-- rank() over(partition by fifa_version order by avg(potential)) country_potential from male_football_players
-- where nationality_name is not null
-- group by nationality_name, fifa_version)nhuk
-- where country_potential <=3

;