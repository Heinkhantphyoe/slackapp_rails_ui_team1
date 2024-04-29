class GroupMessageController < ApplicationController
  def show
    if params[:t_group_message][:memtion_name].kind_of? String
      params[:memtion_name] = params[:t_group_message][:memtion_name].split("@")
    end
    TGroupMessage.showGroupMessage(params, session) 
    @home = Home.getHome(session)
    redirect_to "/m_channels/#{params[:t_group_message][:channelid]}"
  end

  def deletemsg
    params[:s_channel_id] = session[:s_channel_id]
    TGroupMessage.deleteGroupMessage(session, params)
    redirect_to "/m_channels/#{session[:s_channel_id]}"
  end

  def showthread
    if params[:t_thread_message][:memtion_name].kind_of? String
      params[:memtion_name] = params[:t_thread_message][:memtion_name].split("@")
    end
    TGroupMessage.showThread(params,session)
    redirect_to "/t_group_messages/#{session[:s_group_message_id]}"
  end

  def deletethread
    TGroupMessage.deleteThread(params, session)
    redirect_to "/t_group_messages/#{session[:s_group_message_id]}"
  end

end
