class SessionsController < ApplicationController

  include SessionsHelper

  def new
    checkloginuser
  end

  def create 
    checkloginuser

    signin = Signin.create(params)
    session[:token] = signin['token']
    
    if signin["errors"].present?
      flash.now[:danger] = signin["errors"]
      render 'new'
    else
      log_in(signin['user_workspace'])
      redirect_to home_path
    end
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
      ('user_id')
      (session[:user_id])
      if session[:t_direct_message_id] != nil && session[:t_direct_message_id] != ""
        #call from ApplicationController for retrieve direct thread data
        @directThread = TDirectThread.get_direct_thread_msg(session)
        (@directThread)
      elsif session[:s_user_id] != nil && session[:s_user_id] != ""
        #call from ApplicationController for retrieve direct message data
        @direct = MUser.get_direct_messages(session)
        (@direct)
      elsif session[:s_group_message_id] != nil && session[:s_group_message_id] != ""
        #call from ApplicationController for retrieve group thread data
        @group_thread_msg = TGroupMessage.showGroupThreadMessage(session)
        (@group_thread_msg)
      elsif session[:s_channel_id] != nil && session[:s_channel_id] != ""
        #call from ApplicationController for retrieve group message data
        @m_channel = MChannel.showChannel(session)
        (@m_channel)
      end
    end
    #call from ApplicationController for retrieve home data
    @home = Home.getHome(session)
  end
end
