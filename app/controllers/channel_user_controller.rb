class ChannelUserController < ApplicationController
    
  def show      
    token = session[:token]
    @channel_users = TUserChannel.showAllChannelUser(session)
    @home = Home.getHome(session)
  end 

  def create
    TUserChannel.addChannelUser(session, params)
    redirect_to '/channeluser'
  end

  def destroy
    TUserChannel.removeChannelUser(session, params)
    redirect_to "/channeluser"
  end
end