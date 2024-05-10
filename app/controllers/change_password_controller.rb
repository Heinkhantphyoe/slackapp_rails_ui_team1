class ChangePasswordController < ApplicationController
  
  def new 
    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:t_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    params[:user_id] = session[:user_id]
    params[:workspace_id] = session[:workspace_id]
    token = session[:token]

    @home = Home.getHome(session)
  end

  def update
    params[:user_id] = session[:user_id]
    token = session[:token]
    response = ChangePassword.update(params,token)
    flash.clear
    if response["error"].present?
      flash[:danger] = response["error"]
      redirect_to change_password_path
    else
      flash[:success] = "Change Password Successful."
      redirect_to home_path
    end
  end
end
