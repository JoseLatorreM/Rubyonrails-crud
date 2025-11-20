module Client
  class BaseController < ApplicationController
    # Aquí puedes agregar lógica común para todos los controladores del cliente
    # Por ejemplo: autenticación de usuarios, configuraciones específicas, etc.
    
    layout "client" # Usará app/views/layouts/client.html.erb
    
    # before_action :authenticate_user!
    
    private
    
    # def authenticate_user!
    #   # Lógica de autenticación para clientes
    # end
  end
end
