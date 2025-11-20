module Admin
  class TeamsController < Admin::BaseController
    before_action :set_team, only: [:show, :edit, :update, :destroy]

    def index
      @teams = Team.includes(:tournament).all.order(created_at: :desc)
    end

    def show
      @players = @team.players.order(:jersey_number)
    end

    def new
      @team = Team.new
      @tournaments = Tournament.where(status: ['pending', 'in_progress'])
    end

    def create
      @team = Team.new(team_params)
      
      if @team.save
        redirect_to admin_team_path(@team), notice: 'Equipo creado exitosamente.'
      else
        @tournaments = Tournament.where(status: ['pending', 'in_progress'])
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @tournaments = Tournament.where(status: ['pending', 'in_progress'])
    end

    def update
      if @team.update(team_params)
        redirect_to admin_team_path(@team), notice: 'Equipo actualizado exitosamente.'
      else
        @tournaments = Tournament.where(status: ['pending', 'in_progress'])
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @team.destroy
      redirect_to admin_teams_path, notice: 'Equipo eliminado exitosamente.'
    end

    private

    def set_team
      @team = Team.find(params[:id])
    end

    def team_params
      params.require(:team).permit(:name, :logo, :description, :tournament_id)
    end
  end
end
