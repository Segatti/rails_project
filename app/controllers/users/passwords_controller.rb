class Users::PasswordsController < Devise::PasswordsController
  # Remove o redirecionamento automático para usuários autenticados
  skip_before_action :require_no_authentication, only: [:new, :create]

  def new
    # Permite que usuários autenticados vejam a página de recuperação de senha
    super
  end

  def create
    # Permite que usuários autenticados solicitem recuperação de senha
    super
  end
end
