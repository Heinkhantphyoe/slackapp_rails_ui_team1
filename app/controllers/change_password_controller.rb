class ChangePasswordController < ApplicationController
  
  def new 
    #check unlogin user
    # checkuser

    session.delete(:s_user_id)
    session.delete(:s_channel_id)
    session.delete(:s_direct_message_id)
    session.delete(:s_group_message_id)
    session.delete(:r_direct_size)
    session.delete(:r_group_size)

    params[:user_id] = session[:user_id]
    params[:workspace_id] = session[:workspace_id]
    token = session[:token]

    Rails.logger.info('change password new token')
    Rails.logger.info(session[:user_id])
    Rails.logger.info(session[:workspace_id])
    Rails.logger.info(session[:token])

    Rails.logger.info(token)
    @home = Home.getHome(session)
    Rails.logger.info("Home")
    Rails.logger.info(@home)
  end

  def update
    params[:user_id] = session[:user_id]
    token = session[:token]
    response = ChangePassword.update(params,token)
    Rails.logger.info("Response")
    Rails.logger.info(response['error'])
    flash.clear
    if response["error"].present?
      Rails.logger.info("Present")
      Rails.logger.info(response["error"])
      flash[:danger] = response["error"]
      # render "new"
      redirect_to change_password_path
    else
      flash[:success] = "Change Password Successful."
      redirect_to home_path
    end

    # if response['is_password_blank'] == true 
    #   flash[:danger] = "Password can't be blank."
    #   redirect_to change_password_url(id: session[:user_id])
    # elsif response['is_password_confirmation_blank'] == true 
    #   flash[:danger] = "Confirm Password can't be blank."
    #   redirect_to change_password_url(id: session[:user_id])
    # elsif response['password_equal_status'] == true 
    #   flash[:danger] = "Password and Confirmation Password does not match."
    #   redirect_to change_password_url(id: session[:user_id])
    # elsif response['success_status'] == true 
    #   flash[:success] = "Change Password Successful."
    #   redirect_to home_url
    # end
  end

end
