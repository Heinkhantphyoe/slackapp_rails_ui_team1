class TDirectStarMsgController < ApplicationController
  def create
    if session[:s_user_id].nil?
      redirect_to home_url
    else
      TDirectStarMsg.create_direct_star_msg(session, params)
      session.delete(:r_direct_size)
      redirect_to "/m_users/#{session[:s_user_id]}"
    end
  end

  def destroy
    if session[:s_user_id].nil?
      redirect_to home_url
    else
      TDirectStarMsg.delete_direct_star_msg(session, params)
      redirect_to "/m_users/#{session[:s_user_id]}"
    end
  end
end
