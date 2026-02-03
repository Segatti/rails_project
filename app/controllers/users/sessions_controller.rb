class Users::SessionsController < Devise::SessionsController
  # Remove o redirecionamento automático para usuários autenticados
  skip_before_action :require_no_authentication, only: [:new]

  def new
    # Permite que usuários autenticados vejam a página de login
    super
  end
end
