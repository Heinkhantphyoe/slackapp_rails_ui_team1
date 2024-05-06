class AllUnreadController < ApplicationController
  
  def show

    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    @allunread = MUser.get_all_unread(session)
    logger.info("All Unread")
    logger.info(@allunread)
    @home = Home.getHome(session)
  end

end
