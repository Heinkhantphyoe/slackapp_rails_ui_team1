class MemberInvitationController < ApplicationController

  def new
    #check unlogin user
    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:s_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    token = session[:token]
    Rails.logger.info("Session")
    Rails.logger.info(session)

    #call from ApplicationController for retrieve home data
    @home = Home.getHome(session)
    Rails.logger.info("Home!!!!!!")
    Rails.logger.info(@home)
  end

  def invite
    #check unlogin user
    checkuser

    params[:workspace_id] = session[:workspace_id]
    params[:channelid] = params[:channelid].last
    @home = Home.getHome(session)

    response = MemberInvitation.invite(session, params) 
    Rails.logger.info('response member invite#########')
    Rails.logger.info (response)

    if response["error"].present?
      flash.now[:danger] = response["error"]
      render 'new'
    else
      # log_in(signin['user_workspace'],signin['token'])

      flash[:info] = '招待状が正常に送信されました。'
      redirect_to home_url
    end    
  end
end
