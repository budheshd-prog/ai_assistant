module Ai
  class MemoryService
    def initialize(conversation)
      @conversation = conversation
    end

    def messages
      @conversation .messages .order(created_at: :asc) .last(20)
    end
  end
end
