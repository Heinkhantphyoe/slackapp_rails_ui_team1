class TGroupStarMsgController < ApplicationController
  def create
    params[:user_id] = session[:user_id]
    TGroupStarMsg.createTGroupStarMsg(session, params)   
    redirect_to "/m_channels/#{session[:s_channel_id]}"
  end

  def destroy
    params[:user_id] = session[:user_id]
    TGroupStarMsg.deleteTGroupStarMsg(session, params)
    redirect_to "/m_channels/#{session[:s_channel_id]}"
  end
end
