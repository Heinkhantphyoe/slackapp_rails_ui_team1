class SessionsController < ApplicationController

include SessionsHelper
# before_action :checkloginuser

  def new
    checkloginuser
  end

  def create 
    checkloginuser

    signin = Signin.create(params)
    session[:token] = signin['token']
    
    Rails.logger.info('Sign in')
    Rails.logger.info(signin)
    Rails.logger.info('token.................')
    Rails.logger.info(signin['token'])  

    if signin["errors"].present?
      flash.now[:danger] = signin["errors"]
      render 'new'
    else
      # log_in(signin['user_workspace'],signin['token'])

      log_in(signin['user_workspace'])
      redirect_to home_path
    end

    # if signin["member_status"] == true
    #   Rails.logger.info('response user workspace')
    #   Rails.logger.info(response['user_workspace'])
    #   log_in(signin['user_workspace'])
      
    #   redirect_to home_path
    #   Rails.logger.info 'member status ############'

    # elsif signin["deactivate_message"] == true 
    #   flash.now[:danger] = 'Account Deactivate. Please contact admin.'
    #   render 'new'
    # elsif signin["invalid_message"] == true 
    #   flash.now[:danger] = 'Invalid name/password combination'
    #   render 'new'
    # end

  end

  def destroy
    params[:user_id] = session[:user_id]
    response = Signin.destroy(params)

    session.delete(:workspace_id)
    session.delete(:user_id)
    session.delete(:s_channel_id)
    session.delete(:s_user_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)
    
    flash.clear
    log_out if logged_in?
    redirect_to root_url
  end

  def refresh
    MUser.refresh(session)

    unless session[:user_id].nil?
      logger.info('user_id')
      logger.info(session[:user_id])
      if session[:t_direct_message_id] != nil && session[:t_direct_message_id] != ""
        #call from ApplicationController for retrieve direct thread data
        @directThread = TDirectThread.get_direct_thread_msg(session)
        logger.info(@directThread)
      elsif session[:s_user_id] != nil && session[:s_user_id] != ""
        #call from ApplicationController for retrieve direct message data
        @direct = MUser.get_direct_messages(session)
        logger.info(@direct)
      elsif session[:s_group_message_id] != nil && session[:s_group_message_id] != ""
        #call from ApplicationController for retrieve group thread data
        @group_thread_msg = TGroupMessage.showGroupThreadMessage(session)
        logger.info(@group_thread_msg)
      elsif session[:s_channel_id] != nil && session[:s_channel_id] != ""
        #call from ApplicationController for retrieve group message data
        @m_channel = MChannel.showChannel(session)
        logger.info(@m_channel)
      end
    end
    #call from ApplicationController for retrieve home data
    @home = Home.getHome(session)

  end

end
