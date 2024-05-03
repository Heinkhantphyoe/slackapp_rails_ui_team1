class ApplicationController < ActionController::Base

  def checkloginuser
    unless session[:workspace_id].nil?
      redirect_to home_url
    end
  end

  def checkuser
    if session[:workspace_id].nil?
      redirect_to root_url
    else
      m_user = Signin.check_user(session[:user_id])
      if m_user.nil?
        session.delete(:workspace_id)
        session.delete(:s_channel_id)
        session.delete(:s_user_id)
        session.delete(:t_direct_message_id)
        session.delete(:s_group_message_id)
        
        flash.clear
        log_out if logged_in?
        redirect_to root_url
      end
    end
  end

end
