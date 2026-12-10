class ChatsController < ApplicationController

  def index
  end


  def create
    message = params[:message]
    answer = Ai::AgentService .new(message) .call
    render json: { answer: answer }
  end

end