module Ai
  class LlmService
    def self.call(prompt)
      response = Faraday.post( "http://localhost:11434/api/generate", { model: "llama3.2", prompt: prompt, stream: false }.to_json, { "Content-Type"=>"application/json" } )
      JSON.parse(response.body)["response"]
    end
  end
end
