module Admin
  class PlayersController < Admin::BaseController
    before_action :set_player, only: [:show, :edit, :update, :destroy]

    def index
      @players = Player.includes(:team).all.order(created_at: :desc)
    end

    def show
    end

    def new
      @player = Player.new
      @teams = Team.all.order(:name)
    end

    def create
      @player = Player.new(player_params)
      
      if @player.save
        redirect_to admin_player_path(@player), notice: 'Jugador creado exitosamente.'
      else
        @teams = Team.all.order(:name)
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @teams = Team.all.order(:name)
    end

    def update
      if @player.update(player_params)
        redirect_to admin_player_path(@player), notice: 'Jugador actualizado exitosamente.'
      else
        @teams = Team.all.order(:name)
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @player.destroy
      redirect_to admin_players_path, notice: 'Jugador eliminado exitosamente.'
    end

    private

    def set_player
      @player = Player.find(params[:id])
    end

    def player_params
      params.require(:player).permit(:name, :position, :jersey_number, :team_id)
    end
  end
end
