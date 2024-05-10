class MemberInvitationController < ApplicationController

  def new
    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    token = session[:token]

    #call from ApplicationController for retrieve home data
    @home = Home.getHome(session)
  end

  def invite
    #check unlogin user
    checkuser

    params[:workspace_id] = session[:workspace_id]
    params[:channelid] = params[:channelid].last
    @home = Home.getHome(session)

    response = MemberInvitation.invite(session, params) 

    if response["error"].present?
      flash.now[:danger] = response["error"]
      render 'new'
    else
      flash[:info] = '招待状が正常に送信されました。'
      redirect_to home_url
    end    
  end
end
