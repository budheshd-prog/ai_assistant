module Ai
  class OllamaService
    def self.call(prompt)
      response = Faraday.post(
        "http://localhost:11434/api/generate", { model: "llama3.2:latest", prompt: prompt, stream: false }.to_json,
        {
          "Content-Type" => "application/json"
        }
      )
      body = JSON.parse(response.body)
      body["response"]
    end
  end
end
