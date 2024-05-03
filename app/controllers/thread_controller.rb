class ThreadController < ApplicationController
  def show
    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    token = session[:token]
    @allthread = MUser.get_all_thread(session)
    @home = Home.getHome(session)
  end
end
