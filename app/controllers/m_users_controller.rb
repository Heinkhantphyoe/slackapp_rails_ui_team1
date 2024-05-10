class MUsersController < ApplicationController
  def show
    session.delete(:s_channel_id)
    session.delete(:s_group_message_id)
    session.delete(:t_direct_message_id)
    session.delete(:r_group_size)

    session[:s_user_id] =  params[:id]
    session[:r_group_size] = 10
    token = session[:token]
    @direct = MUser.get_direct_messages(session)
    @home = Home.getHome(session)
  end

  def new
    #check login user
    checkloginuser

    @m_user = MUser.new
  end

  def create
    checkloginuser
    response = MWorkspace.create_workspace(user_params)
    unless response.body["error"].present?
      flash[:success] = "Signup Complete."
      redirect_to '/welcome'
    else
      @error = JSON.parse(response.body)
      ("@error")
      (@error)
      render 'm_workspaces/new', status: :unprocessable_entity
    end
  end

  def confirm
		session[:invite_workspaceid] = params[:workspaceid]
		@member_invite = MUser.member_confirm(params) 
	end

  def member_confirm 
    response = MWorkspace.member_confirm(params,session)
    @member_invite = JSON.parse(response.body)

    unless @member_invite['message'].nil?
      flash[:success] = "Signup Complete"
      redirect_to root_url
    else 
      if session[:invite_workspaceid].present?
        render :confirm, status: :unprocessable_entity
      else
        render 'm_workspaces/new', status: :unprocessable_entity
      end
    end
  end

  def user_params
    params.require(:m_user).permit(:name, :email, :password,
    :password_confirmation, :profile_image, :remember_digest, :admin)
  end
end
