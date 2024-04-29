class UserManageController < ApplicationController
  def usermanage 
    checkuser

    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:s_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    token = session[:token]

    # params[:workspace_id] = session[:workspace_id]
    @usermanage = UserManage.get_usermanage(session)
    Rails.logger.info('Usermanage%%%%%%%%%%%%')
    Rails.logger.info(@usermanage)
    # params[:user_id] = session[:user_id]

    @home = Home.getHome(session)
  end

  def edit 
    UserManage.edit_usermanage(session, params)
    redirect_to action:'usermanage'
  end

  def update 
    UserManage.update_usermanage(session, params)
    redirect_to action:'usermanage'
  end 
end
