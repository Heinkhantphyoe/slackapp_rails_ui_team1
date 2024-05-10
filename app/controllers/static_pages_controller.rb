class StaticPagesController < ApplicationController

  def welcome 
    checkloginuser
  end

  def home
    #check unlogin user
    checkuser
   
    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)
    token = session[:token]
    
    @home = Home.getHome(session)
  end
end
