class MWorkspace < ApplicationRecord

  private 
  def self.create_workspace(params)
    response = fraday_api().post(Settings.api.m_workspace.create) do |request|
      request.body = { remember_digest: params[:remember_digest], profile_image: params[:profile_image], name: params[:name], email: params[:email], password: params[:password], password_confirmation: params[:password_confirmation], admin: params[:admin], invite_workspaceid: params[:invite_workspaceid]}.to_json
    end
    
    # raise UnauthorizedError if response.status == 422
    Rails.logger.info("Response Body")
    Rails.logger.info(response.body)
    Rails.logger.info(JSON.parse(response.body))

    # return JSON.parse(response.body) 
    # if response.status == 201
    response
  end

  def self.member_confirm(params, session)
    response = fraday_api().post(Settings.api.m_workspace.create) do |request|
      request.body = { remember_digest: params[:remember_digest],
                        profile_image: params[:profile_image],
                        name: params[:name], 
                        email: params[:email], 
                        password: params[:password], 
                        password_confirmation: params[:password_confirmation], 
                        admin: params[:admin],
                        invite_workspaceid: session[:invite_workspaceid]
                      }.to_json
    end
    response
  end

end