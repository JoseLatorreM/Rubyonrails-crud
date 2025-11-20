module Admin
  class TournamentsController < Admin::BaseController
    before_action :set_tournament, only: [:show, :edit, :update, :destroy, :start, :finish]

    def index
      @tournaments = Tournament.all.order(created_at: :desc)
    end

    def show
      @teams = @tournament.teams.order(:name)
      @matches = @tournament.matches.includes(:home_team, :away_team).order(match_date: :desc)
    end

    def new
      @tournament = Tournament.new
    end

    def create
      @tournament = Tournament.new(tournament_params)
      @tournament.status = 'pending'
      
      if @tournament.save
        redirect_to admin_tournament_path(@tournament), notice: 'Torneo creado exitosamente.'
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @tournament.update(tournament_params)
        redirect_to admin_tournament_path(@tournament), notice: 'Torneo actualizado exitosamente.'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @tournament.destroy
      redirect_to admin_tournaments_path, notice: 'Torneo eliminado exitosamente.'
    end

    def start
      if @tournament.update(status: 'in_progress', start_date: Date.today)
        redirect_to admin_tournament_path(@tournament), notice: 'Torneo iniciado.'
      else
        redirect_to admin_tournament_path(@tournament), alert: 'No se pudo iniciar el torneo.'
      end
    end

    def finish
      if @tournament.update(status: 'finished', end_date: Date.today)
        redirect_to admin_tournament_path(@tournament), notice: 'Torneo finalizado.'
      else
        redirect_to admin_tournament_path(@tournament), alert: 'No se pudo finalizar el torneo.'
      end
    end

    private

    def set_tournament
      @tournament = Tournament.find(params[:id])
    end

    def tournament_params
      params.require(:tournament).permit(:name, :description, :start_date, :end_date, :max_teams)
    end
  end
end
