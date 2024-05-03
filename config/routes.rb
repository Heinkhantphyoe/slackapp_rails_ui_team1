Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  root 'static_pages#welcome'
  get '/welcome', to: 'static_pages#welcome'

  get 'workspace' => 'm_workspaces#new'

  get 'signin' =>  'sessions#new'
  post 'signin' =>  'sessions#create'

  get 'home' =>  'static_pages#home'

  get 'change_password' => 'change_password#new'
  post 'change_password' => 'change_password#update'

  get 'memberinvite' => 'member_invitation#new'
  post 'memberinvite' => 'member_invitation#invite'

  delete 'logout' =>  'sessions#destroy'

  get 'star' => 't_direct_star_msg#create'
  get 'unstar' => 't_direct_star_msg#destroy'
  get 'starthread' => 't_direct_star_thread#create'
  get 'unstarthread' => 't_direct_star_thread#destroy'

  get 'delete_directmsg' => "direct_messages#deletemsg"
  get 'delete_directthread' => "direct_messages#deletethreadmsg"

  get 'starlists' => 'star_lists#show'
  get 'thread' => 'thread#show'
  get 'mentionlists' => 'mention_lists#show'
  get 'allunread' => 'all_unread#show'

  get 'usermanage' => 'user_manage#usermanage'
  get 'edit' => 'user_manage#edit'
  get 'update' => 'user_manage#update'

  post 'directmsg' => 'direct_messages#show'

  post 'directthreadmsg' => 'direct_messages#showthread'
  
  # get 'refresh' => 'sessions#refresh'
  get 'updatedirectmsg' => 'sessions#updatedirectmsg'
  get 'updategroupmsg' => 'sessions#updategroupmsg'

  # get 'refresh_direct' => 'm_users#refresh_direct'
  # get 'refresh_group' => 'm_channels#refresh_group'

  # delete 'logout' =>  'sessions#destroy'

    # channels
    get '/channelcreate' => 'm_channels#new'
    post '/channelcreate' => 'm_channels#create'
  
    get '/m_channels/:id' => 'm_channels#show'
    get '/channeledit/:id' => 'm_channels#edit'
    post '/channeledit/:id' => 'm_channels#update'
    get '/delete_channel/:id' => 'm_channels#delete'
    get '/channeluserjoin' => 'm_channels#join'
    #channels routes end
  
    #channel user routes
    get '/channeluser' =>  'channel_user#show'
    post '/channeluser/destroy' => "channel_user#destroy"
    post '/channeluseradd' => 'channel_user#create'
    get 'channeluserjoin' => 'channel_user#join'

    #channel user routes end
  
    #group message or channel message
    post '/groupmsg' => 'group_message#show'
    post '/groupthreadmsg' => 'group_message#showthread'
    get 'delete_groupmsg' => "group_message#deletemsg"
    ##group message end
  
  
    ##group star
    get '/groupstar' => 't_group_star_msg#create'
    get '/groupunstar' => 't_group_star_msg#destroy'
    get '/groupstarthread' => 't_group_star_thread#create'
    get '/groupunstarthread' => 't_group_star_thread#destroy'
  
    ##group star end
  
    ##group thread message
    post '/groupthreadmsg' => 'group_message#showthread'
    get '/delete_groupthread' => "group_message#deletethread"
      ##group thread message end  

    get 'memberinvite' => 'member_invitation#new'
    post 'memberinvite' => 'member_invitation#invite'
  
    get 'confirminvitation' => 'm_users#confirm'
    post 'confirminvitation' => 'm_users#member_confirm'
  
    get 'usermanage' => 'user_manage#usermanage'
    get 'edit/:id' => 'user_manage#edit'
    get 'update/:id' => 'user_manage#update'
    
    get '/refresh' => 'sessions#refresh'
    
    resources :m_workspaces
    resources :m_users
    resources :m_channels
    resources :t_direct_messages
    resources :t_group_messages

  # Defines the root path route ("/")
  # root "posts#index"
end
