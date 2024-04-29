class ChangePassword< ApplicationRecord
  
  def self.update(params,token)
    response = fraday_api(token).post(Settings.api.changepassword.update) do |request|
      request.body = { 
        m_user:{
          password: params[:password],
          password_confirmation: params[:password_confirmation]
        },
        user_id: params[:user_id]
      }.to_json
    end
    # Rails.logger.info('response..........changepassword.rb')
    # Rails.logger.info(response.body['error']['error'])
    return JSON.parse(response.body) if response.status == 200
  end
  
end
