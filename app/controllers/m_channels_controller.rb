class MChannelsController < ApplicationController

    def show
      session.delete(:s_user_id)
      session.delete(:t_direct_message_id)
      session.delete(:s_group_message_id)
      session.delete(:r_direct_size)

      session[:s_channel_id] =  params[:id]
      session[:r_group_size] = 10
      token = session[:token]
     @m_channel = MChannel.showChannel(session)
     Rails.logger.info('@m_channel............')
     Rails.logger.info(@m_channel)
     @home = Home.getHome(session)
    end

    def new
      @channel = MChannel.new
      token = session[:token]
      @home = Home.getHome(session)
    end

    def create
      status = MChannel.createChannel(channel_params, session)
      # token = session[:token]
      @home = Home.getHome(session)
      if status
        flash[:success] = "Channel create Successful."
        redirect_to "/home"
      else
        flash[:danger] = "Channel Name can't be blank."
        render 'm_channels/new'
      end

        # if status['error'].present?
        #   flash[:danger] = "Channel Name can't be blank."
        #   render 'm_channels/new'          
        # else
        #   flash[:success] = "Channel create Successful."
        #   redirect_to "/home"
          
        # end
    end

    def edit
      Rails.logger.info("Channel edit")
      Rails.logger.info(@channel)
      @channel = MChannel.editChannel(session, params[:id])
      @home = Home.getHome(session)
    end

  def update
    status = MChannel.updateChannel(channel_params, session)
    @home = Home.getHome(session)
    logger.info("Update")
    logger.info(status)
    if status
      flash[:success] = "Channel update Successful."
      redirect_to "/home"
    else
      flash[:danger] = "Channel Name can't be blank."
      redirect_to "/channeledit/#{params[:id]}"
    end
  end

  def delete
    MChannel.deleteChannel(session, params)
    redirect_to "/welcome"
  end

  def join
  
    MChannel.joinChannel(session,params)
    @home = Home.getHome(session)
    redirect_to "/m_channels/#{session[:s_channel_id]}"   
  end

    
    def channel_params
        params.require(:m_channel).permit(:id, :channel_name, :channel_status)
    end
end
