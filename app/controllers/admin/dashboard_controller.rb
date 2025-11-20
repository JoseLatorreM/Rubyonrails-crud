module Admin
  class DashboardController < Admin::BaseController
    def index
      # Lógica del dashboard administrativo
      render 'admin/dashboard'
    end
  end
end
