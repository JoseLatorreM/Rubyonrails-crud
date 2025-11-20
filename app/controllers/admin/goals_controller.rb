module Admin
  class GoalsController < Admin::BaseController
    before_action :set_match

    def create
      @goal = @match.goals.new(goal_params)
      
      if @goal.save
        # Actualizar marcador
        update_match_score
        redirect_to admin_match_path(@match), notice: 'Gol registrado exitosamente.'
      else
        redirect_to admin_match_path(@match), alert: 'No se pudo registrar el gol.'
      end
    end

    def destroy
      @goal = @match.goals.find(params[:id])
      @goal.destroy
      
      # Actualizar marcador
      update_match_score
      redirect_to admin_match_path(@match), notice: 'Gol eliminado exitosamente.'
    end

    private

    def set_match
      @match = Match.find(params[:match_id])
    end

    def goal_params
      params.require(:goal).permit(:player_id, :team_id, :minute)
    end

    def update_match_score
      @match.update(
        home_score: @match.goals.where(team_id: @match.home_team_id).count,
        away_score: @match.goals.where(team_id: @match.away_team_id).count
      )
    end
  end
end
