class Users::RegistrationsController < Devise::RegistrationsController
  # Remove o redirecionamento automático para usuários autenticados
  skip_before_action :require_no_authentication, only: [:new, :create]

  def new
    # Permite que usuários autenticados vejam a página de registro
    super
  end

  def create
    # Permite que usuários autenticados criem novas contas
    super
  end
end
