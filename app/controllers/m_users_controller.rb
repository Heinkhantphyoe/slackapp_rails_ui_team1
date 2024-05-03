class MUsersController < ApplicationController
  def show
    # session[:user_id] = 1
    # session[:s_user_id] = params[:id]
    # session[:workspace_id] = 1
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
    # params[:invite_workspaceid] = session[:invite_workspaceid]
    response = MWorkspace.create_workspace(user_params)
    unless response.body["error"].present?
      flash[:success] = "Signup Complete."
      redirect_to '/welcome'
    else
      @error = JSON.parse(response.body)
      logger.info("@error")
      logger.info(@error)
      render 'm_workspaces/new', status: :unprocessable_entity
    end
  end

  def confirm
    # Rails.logger.info("ParamsWorkspace")
    # Rails.logger.info(params[:workspaceid])

		session[:invite_workspaceid] = params[:workspaceid]
		@member_invite = MUser.member_confirm(params)
    
		Rails.logger.info('member_invite')
		Rails.logger.info(@member_invite)
	end

  def member_confirm 
    logger.info("Invite Workspace ID")
    logger.info(session[:invite_workspaceid])
    response = MWorkspace.member_confirm(params,session)
    @member_invite = JSON.parse(response.body)
    Rails.logger.info ('member confirm response')
    Rails.logger.info @member_invite  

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
