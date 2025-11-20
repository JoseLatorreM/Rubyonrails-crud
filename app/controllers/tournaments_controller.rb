class TournamentsController < ApplicationController
  def index
    @tournaments = Tournament.all.order(created_at: :desc)
  end

  def show
    @tournament = Tournament.find(params[:id])
    @teams = @tournament.teams.order(:name)
    @matches = @tournament.matches.includes(:home_team, :away_team).order(:match_date)
    
    # Tabla de posiciones
    @standings = calculate_standings(@tournament)
  end

  def bracket
    @tournament = Tournament.find(params[:id])
    @matches_by_round = @tournament.matches.includes(:home_team, :away_team).group_by(&:round)
  end

  private

  def calculate_standings(tournament)
    standings = {}
    
    tournament.teams.each do |team|
      standings[team.id] = {
        team: team,
        played: 0,
        won: 0,
        drawn: 0,
        lost: 0,
        goals_for: 0,
        goals_against: 0,
        goal_difference: 0,
        points: 0
      }
    end

    tournament.matches.where(status: 'finished').each do |match|
      home_stats = standings[match.home_team_id]
      away_stats = standings[match.away_team_id]

      home_stats[:played] += 1
      away_stats[:played] += 1

      home_stats[:goals_for] += match.home_score
      home_stats[:goals_against] += match.away_score
      away_stats[:goals_for] += match.away_score
      away_stats[:goals_against] += match.home_score

      if match.home_score > match.away_score
        home_stats[:won] += 1
        home_stats[:points] += 3
        away_stats[:lost] += 1
      elsif match.home_score < match.away_score
        away_stats[:won] += 1
        away_stats[:points] += 3
        home_stats[:lost] += 1
      else
        home_stats[:drawn] += 1
        away_stats[:drawn] += 1
        home_stats[:points] += 1
        away_stats[:points] += 1
      end

      home_stats[:goal_difference] = home_stats[:goals_for] - home_stats[:goals_against]
      away_stats[:goal_difference] = away_stats[:goals_for] - away_stats[:goals_against]
    end

    standings.values.sort_by { |s| [-s[:points], -s[:goal_difference], -s[:goals_for]] }
  end
end
