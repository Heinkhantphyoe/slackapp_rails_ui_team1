class AllUnreadController < ApplicationController
  
  def show
    @allunread = MUser.get_all_unread(session)
    @home = Home.getHome(session)
  end

end
