class MentionListsController < ApplicationController
  def show
    @mentionlists = MUser.get_all_mention(session)
    token = session[:token]
    @home = Home.getHome(session)
  end
end
