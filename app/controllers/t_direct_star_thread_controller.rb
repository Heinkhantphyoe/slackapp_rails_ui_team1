class TDirectStarThreadController < ApplicationController
  def create
      if session[:s_user_id].nil?
        redirect_to home_url
      else
        TDirectStarThread.direct_star_thread_messages(session,params)
        redirect_to "/t_direct_messages/#{session[:t_direct_message_id]}"
      end
  end

  def destroy
    if session[:s_user_id].nil?
        redirect_to home_url
    else 
      TDirectStarThread.direct_unstar_thread_messages(session ,params)
      redirect_to "/t_direct_messages/#{session[:t_direct_message_id]}"
    end
  end
  
end 
