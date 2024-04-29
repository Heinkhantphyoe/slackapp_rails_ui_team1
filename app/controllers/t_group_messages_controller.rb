class TGroupMessagesController < ApplicationController
  def show
     session[:s_group_message_id] =  params[:id]
     token = session[:token]
     @group_thread_msg = TGroupMessage.showGroupThreadMessage(params, session)
     @home = Home.getHome(session)
  end
end
