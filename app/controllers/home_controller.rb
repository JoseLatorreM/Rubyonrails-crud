class HomeController < ApplicationController
  def index
    # Página principal del sitio
    render 'client/home'
  end
end
