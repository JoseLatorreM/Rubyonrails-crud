module Admin
  class BaseController < ApplicationController
    # Aquí puedes agregar lógica común para todos los controladores del admin
    # Por ejemplo: autenticación, autorización, layout específico, etc.
    
    layout "admin" # Usará app/views/layouts/admin.html.erb
    
    # before_action :authenticate_admin!
    # before_action :authorize_admin!
    
    private
    
    # def authenticate_admin!
    #   # Lógica de autenticación para administradores
    # end
    
    # def authorize_admin!
    #   # Lógica de autorización para administradores
    # end
  end
end
