class Signin < ApplicationRecord
  
  def self.create(params)
    response = fraday_api.post(Settings.api.signin.create) do |request|
    request.body = { workspace_name: params[:workspace_name], email: params[:email],  password: params[:password]}.to_json
    end
    Rails.logger.info('#######Response ##########')
    Rails.logger.info(response)
    Rails.logger.info(response.body['errors'])
    return JSON.parse(response.body) if response.status == 200
    # response
  end 


  def self.destroy(params)
    response = fraday_api.delete(Settings.api.signin.destroy) do |request|
      request.body = { user_id: params[:user_id]}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end

  def self.check_user(user_id)
    response = fraday_api.get(Settings.api.signin.check_user) do |request|
      request.body = { user_id: user_id}.to_json
    end
    return JSON.parse(response.body) if response.status == 200
  end
  
end