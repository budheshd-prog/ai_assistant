module Ai
  class ChatService
    def initialize(user, conversation, message)
      @user=user
      @conversation=conversation
      @message=message
    end

    def call
      @conversation.messages.create!(role: "user", content: @message)
      answer = Ai::AgentService .new(@user, @message) .call
      @conversation.messages.create!(role: "assistant", content: answer)
      answer
    end
  end
end
