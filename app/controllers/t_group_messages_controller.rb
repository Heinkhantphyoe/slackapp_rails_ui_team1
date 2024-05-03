class TGroupMessagesController < ApplicationController
  def show
    session.delete(:s_user_id)
    session.delete(:t_direct_message_id)
    session.delete(:r_direct_size)

    session[:s_group_message_id] =  params[:id]
    token = session[:token]
    @group_thread_msg = TGroupMessage.showGroupThreadMessage(session)
    @home = Home.getHome(session)
  end
end
