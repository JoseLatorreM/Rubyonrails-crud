module Admin
  class MatchesController < Admin::BaseController
    before_action :set_match, only: [:show, :edit, :update, :destroy, :start_match, :finish_match]

    def index
      @matches = Match.includes(:tournament, :home_team, :away_team).all.order(match_date: :desc)
    end

    def show
      @goals = @match.goals.includes(:player, :team).order(:minute)
      @goal = Goal.new
    end

    def new
      @match = Match.new
      @tournaments = Tournament.where(status: ['pending', 'in_progress'])
      @teams = Team.all.order(:name)
    end

    def create
      @match = Match.new(match_params)
      @match.status = 'scheduled'
      @match.home_score = 0
      @match.away_score = 0
      
      if @match.save
        redirect_to admin_match_path(@match), notice: 'Partido creado exitosamente.'
      else
        @tournaments = Tournament.where(status: ['pending', 'in_progress'])
        @teams = Team.all.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @tournaments = Tournament.where(status: ['pending', 'in_progress'])
      @teams = Team.all.order(:name)
    end

    def update
      if @match.update(match_params)
        redirect_to admin_match_path(@match), notice: 'Partido actualizado exitosamente.'
      else
        @tournaments = Tournament.where(status: ['pending', 'in_progress'])
        @teams = Team.all.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @match.destroy
      redirect_to admin_matches_path, notice: 'Partido eliminado exitosamente.'
    end

    def start_match
      if @match.update(status: 'in_progress')
        redirect_to admin_match_path(@match), notice: 'Partido iniciado.'
      else
        redirect_to admin_match_path(@match), alert: 'No se pudo iniciar el partido.'
      end
    end

    def finish_match
      if @match.update(status: 'finished')
        redirect_to admin_match_path(@match), notice: 'Partido finalizado.'
      else
        redirect_to admin_match_path(@match), alert: 'No se pudo finalizar el partido.'
      end
    end

    private

    def set_match
      @match = Match.find(params[:id])
    end

    def match_params
      params.require(:match).permit(:tournament_id, :home_team_id, :away_team_id, :match_date, :round, :home_score, :away_score)
    end
  end
end
