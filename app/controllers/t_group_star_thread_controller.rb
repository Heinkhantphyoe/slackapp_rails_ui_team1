class TGroupStarThreadController < ApplicationController
  def create
    params[:user_id] = session[:user_id]
    TGroupStarThread.createThreadStar(session, params)
    redirect_to "/t_group_messages/#{session[:s_group_message_id]}"
  end

  def destroy
    params[:user_id] = session[:user_id]
    TGroupStarThread.destroyThreadStar(session, params)
    redirect_to "/t_group_messages/#{session[:s_group_message_id]}"
  end
end
