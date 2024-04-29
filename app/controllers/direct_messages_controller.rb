class DirectMessagesController < ApplicationController
  def show
    TDirectMessage.send_direct_messages(params[:session], session)
    session.delete(:r_direct_size)
    redirect_to "/m_users/#{session[:s_user_id]}"
  end

  def deletemsg
    if session[:s_user_id].nil?
        redirect_to home_url
    else
    TDirectMessage.delete_direct_messages(session, params)
        redirect_to "/m_users/#{session[:s_user_id]}"
    end
  end

  def showthread
    if session[:s_user_id].nil?
      redirect_to home_url
    else
      session[:message] = params[:session][:message]
      TDirectThread.send_direct_thread_msg(session)
      session.delete(:r_direct_size)
      redirect_to "/t_direct_messages/#{session[:t_direct_message_id]}"
    end
  end
  
  def deletethreadmsg
    if session[:s_user_id].nil?
        redirect_to home_url
    else
      Rails.logger.info("delete thread")
      Rails.logger.info(session[:t_direct_message_id])
        TDirectThread.delete_direct_thread_messages(session,params)
        redirect_to "/t_direct_messages/#{session[:t_direct_message_id]}"
    end
  end
end
