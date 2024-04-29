class ThreadController < ApplicationController
  def show
    token = session[:token]
    @allthread = MUser.get_all_thread(session)
    @home = Home.getHome(session)
  end
end
