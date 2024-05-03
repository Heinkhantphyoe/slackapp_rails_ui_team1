class TDirectMessagesController < ApplicationController
  def show
    session.delete(:s_channel_id)
    session.delete(:s_group_message_id)
    
    token = session[:token]
    session[:t_direct_message_id] = params[:id]
    @directThread = TDirectThread.get_direct_thread_msg(session)
    @home = Home.getHome(session)
  end

end
