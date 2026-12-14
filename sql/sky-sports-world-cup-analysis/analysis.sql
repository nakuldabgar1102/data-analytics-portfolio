select * from overall_wc_stats;
select * from group_stage_team_stats;


-- write an sql query to show all the unique team names
select distinct team from group_stage_team_stats;

-- write an sql query to show name of team which has rank 1 from group 7
select team from group_stage_team_stats where `group` = 7 and `rank` = 1;

-- write an sql query to show count of all teams
select count(*) 'total teams' from group_stage_team_stats;

-- write an sql query to show matches_played by each team
select team, matches_played from group_stage_team_stats;

-- write an sql query to show team, percent of wins with respect to matches_played by each team and name the resulting column as wins_percent
select team, round((wins / matches_played) * 100, 2) 'wins_percent' from group_stage_team_stats;

-- write an sql query to show which team has maximum goals_scored and their count
select team, goals_scored from group_stage_team_stats where goals_scored = (select max(goals_scored) from group_stage_team_stats);

-- write an sql query to show percent of draws with respect to matches_played round of to 2 digits by each team
select team, round((draws / matches_played) * 100, 2) 'draws_percent' from group_stage_team_stats;

-- write an sql query to show which team has minimum goals_scored and their count
select team, goals_scored from group_stage_team_stats where goals_scored = (select min(goals_scored) from group_stage_team_stats);

-- write an sql query to show percent of losses with respect to matches_played by each team in ascending order by losses and name the resulting column as losses_percent
select team, round((losses / matches_played) * 100, 2) 'losses_percent' from group_stage_team_stats order by losses asc;


select * from overall_wc_stats;
select * from group_stage_team_stats;


-- write an sql query to show the average goal_difference
select avg(goal_difference) 'average goal_difference' from group_stage_team_stats;

-- write an sql query to show name of the team where points are 0
select team from group_stage_team_stats where points = 0;

-- write a sql query to show all data where expected_goal_scored is less than exp_goal_conceded
select * from group_stage_team_stats where expected_goal_scored < exp_goal_conceded;

-- write an sql query to show data where exp_goal_difference is in between -0.5 and 0.5
select * from group_stage_team_stats where exp_goal_difference between -0.5 and 0.5;

-- write an sql query to show all data in ascending order by exp_goal_difference_per_90
select * from group_stage_team_stats order by exp_goal_difference_per_90 asc;

-- write an sql query to show team which has maximum number of players_used
select team, players_used from overall_wc_stats where players_used = (select max(players_used) from overall_wc_stats);

-- write an sql query to show each team name and avg_age in ascending order by avg_age
select team, avg_age from overall_wc_stats order by avg_age asc;

-- write an sql query to show average possession of teams
select team,avg(possession) 'average possession' from overall_wc_stats group by team;

-- write a sql query to show team which has played atleast 5 games
select team from overall_wc_stats where games >= 5;

-- write an sql query to show all data for which minutes is greater than 600
select * from overall_wc_stats where minutes > 600;



select * from overall_wc_stats;
select * from group_stage_team_stats;


-- write an sql query to show team, goals, assists in ascending order by goals
select team, goals, assists from overall_wc_stats order by goals asc;

-- write an sql query to show team, pens_made, pens_att in descending order by pens_made
select team, pens_made, pens_att from overall_wc_stats order by pens_made desc;

-- write an sql query to show team, cards_yellow, cards_red where cards_red is equal to 1 in ascending order by cards_yellow
select team, cards_yellow, cards_red from overall_wc_stats where cards_red = 1 order by cards_yellow asc;

-- write an sql query to show team, goals_per90, assists_per90, goals_assists_per90 in descending order by goals_assists_per90
select team, goals_per90, assists_per90, goals_assists_per90 from overall_wc_stats order by goals_assists_per90 desc;

-- write an sql query to show team, goals_pens_per90, goals_assists_pens_per90 in ascending order by goals_assists_pens_per90
select team, goals_pens_per90, goals_assists_pens_per90 from overall_wc_stats order by goals_assists_pens_per90 asc;

-- write an sql query to show team, shots, shots_on_target, shots_on_target_pct where shots_on_target_pct is less than 30 in ascending order by shots_on_target_pct
select team, shots, shots_on_target, shots_on_target_pct from overall_wc_stats where shots_on_target_pct < 30 order by shots_on_target_pct asc;

-- write an sql query to show team, shots_per90, shots_on_target_per90 for team belgium
select team, shots_per90, shots_on_target_per90 from overall_wc_stats where team = 'belgium';

-- write an sql query to show team, goals_per_shot, goals_per_shot_on_target, average_shot_distance in descending order by average_shot_distance
select team, goals_per_shot, goals_per_shot_on_target, average_shot_distance from overall_wc_stats order by average_shot_distance desc;

-- write an sql query to show team, errors, touches for which errors is 0 and touches is less than 1500
select team, errors, touches from overall_wc_stats where errors = 0 and touches < 1500;

-- write an sql query to show team, fouls which has maximum number of fouls
select team, fouls from overall_wc_stats where fouls = (select max(fouls) from overall_wc_stats);


select * from overall_wc_stats;
select * from group_stage_team_stats;


-- write an sql query to show team, offsides which has offsides less than 10 or greater than 20
select team, offsides from overall_wc_stats where offsides < 10 or offsides > 20;

-- write an sql query to show team, aerials_won, aerials_lost, aerials_won_pct in descending order by aerials_won_pct
select team, aerials_won, aerials_lost, aerials_won_pct from overall_wc_stats order by aerials_won_pct desc;

-- write an sql query to show number of teams each group has
select `group`, count(*) 'total teams' from group_stage_team_stats group by `group`;

-- write a sql query to show team names group 6 has
select team from group_stage_team_stats where `group` = 6;

-- write an sql query to show australia belongs to which group
select `group` from group_stage_team_stats where team = 'australia';

-- write an sql query to show group, average wins by each group
select `group`, avg(wins) 'average wins' from group_stage_team_stats group by `group`;

-- write an sql query to show group, maximum expected_goal_scored by each group in ascending order by expected_goal_scored
select `group`, max(expected_goal_scored) 'expected_goal_scored' from group_stage_team_stats group by `group` order by expected_goal_scored asc;

-- write an sql query to show group, minimum exp_goal_conceded by each group in descending order by exp_goal_conceded
select `group`, min(exp_goal_conceded) 'exp_goal_conceded' from group_stage_team_stats group by `group` order by exp_goal_conceded desc;

-- write an sql query to show group, average exp_goal_difference_per_90 for each group in ascending order by exp_goal_difference_per_90
select `group`, avg(exp_goal_difference_per_90) 'exp_goal_difference_per_90' from group_stage_team_stats group by `group` order by exp_goal_difference_per_90 asc;

-- write an sql query to show which team has equal number of goals_scored and goals_against
select team, goals_scored, goals_against from group_stage_team_stats where goals_scored = goals_against;


select * from overall_wc_stats;
select * from group_stage_team_stats;


-- write an sql query to show which team has maximum players_used
select team, players_used from overall_wc_stats where players_used = (select max(players_used) from overall_wc_stats);

-- write an sql query to show team, players_used, avg_age, games, minutes where minutes less than 500 and greater than 200
select team, players_used, avg_age, games, minutes from overall_wc_stats where minutes > 200 and minutes < 500;

-- write an sql query to show all data of group_stats in ascending order by points
select * from group_stage_team_stats order by points asc;

-- write an sql query to show all unique team in ascending order by team
select distinct team from overall_wc_stats order by team asc;

-- write an sql query to show average avg_age of each group and arrange it in descending order by avg_age
select g.`group`, avg(o.avg_age) 'avg_age' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team 
group by g.`group` 
order by avg_age desc;

-- write an sql query to show sum of fouls for each group and arrange it in ascending order by fouls
select g.`group`, sum(o.fouls) 'fouls' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team
group by g.`group` 
order by fouls asc;

-- write an sql query to show total number of games for each group and arrange it in descending order by games
select g.`group`, sum(o.games) 'games' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team 
group by g.`group`
order by games desc;

-- write an sql query to show total number of players_used for each group and arrange it in ascending order by players_used
select g.`group`, sum(o.players_used) 'players_used' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team
group by g.`group` 
order by players_used asc;

-- write an sql query to show total number of offsides for each group and arrange it in ascending order by offsides
select g.`group`, sum(o.offsides) 'offsides' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team
group by g.`group` 
order by offsides asc;

-- write an sql query to show average passes_pct for each group and arrange it in descending order by passes_pct
select g.`group`, avg(o.passes_pct) 'passes_pct' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team 
group by g.`group` 
order by passes_pct desc;

-- write an sql query to show average goals_per90 for each group and arrange it in ascending order by goals_per90
select g.`group`, avg(o.goals_per90) 'goals_per90' from group_stage_team_stats g join overall_wc_stats o 
on g.team = o.team
group by g.`group` 
order by goals_per90 asc;


























