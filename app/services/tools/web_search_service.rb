module Tools
  class WebSearchService

    def self.call(query)
      response = Faraday.post(
        "https://api.tavily.com/search",
        {
          api_key: Rails.application.credentials.dig(:tavily, :api_key),
          query: query,
          max_results: 3
        }.to_json,
        {
          "Content-Type" => "application/json"
        }
      )
      data = JSON.parse(response.body)
      data["results"].map { |r| r["content"] } .join("\n")
    end

  end
end