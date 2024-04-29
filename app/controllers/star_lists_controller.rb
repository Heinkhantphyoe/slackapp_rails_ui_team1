class StarListsController < ApplicationController
  def show
    @allstarlists = MUser.get_all_stars(session)
    @home = Home.getHome(session)
  end

end
