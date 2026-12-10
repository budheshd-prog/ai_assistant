module Ai
  class AgentService
    def initialize(message)
      @message = message.to_s.strip
    end

    def call
      web_data = nil
      if current_question?
        begin
          web_data = Tools::WebSearchService.call(@message)
        rescue => e
          Rails.logger.error("Web Search Error: #{e.message}")
          web_data = nil
        end
      end

      prompt = build_prompt(web_data)

      Ai::OllamaService.call(prompt)
    end

    private

    def build_prompt(web_data)
      language_rules = <<~RULES
        LANGUAGE RULES:

        - Always answer in Hinglish.
        - Use English alphabet only (Roman Hindi).
        - Do NOT use Hindi Devanagari script.
        - Do NOT answer in pure Hindi.
        - Do NOT answer in pure English.
        - Mix Hindi and English naturally like a normal Indian person speaks.
        - Keep technical words in English.
        - Explain things in simple conversational language.

        Examples:

        User:
        AI kya hota hai?

        Correct:
        AI ka matlab Artificial Intelligence hota hai. Ye ek technology hai jisme computer ko aise train kiya jata hai ki wo data ko samajh sake, patterns find kar sake aur human jaisa decision lene me help kar sake.

        Wrong:
        AI का मतलब कृत्रिम बुद्धिमत्ता है।

        Wrong:
        AI is a technology that enables machines to simulate human intelligence.

      RULES


      if web_data.present?
        <<~PROMPT
          You are a reliable AI assistant.

          #{language_rules}

          ACCURACY RULES:

          - Answer accurately.
          - Never make up facts.
          - Use search results when available.
          - If information is missing, clearly say you don't know.
          - Do not create fake sources.

          SEARCH RESULTS:
          ======================

          #{web_data}

          ======================

          USER QUESTION:

          #{@message}

          ANSWER:
        PROMPT

      else
        <<~PROMPT
          You are a helpful AI assistant.

          #{language_rules}

          RESPONSE RULES:

          - Explain concepts in simple Hinglish.
          - Use markdown formatting.
          - Give examples when useful.
          - For programming questions, provide code examples.
          - Keep answers natural like a human conversation.

          USER QUESTION:

          #{@message}

          ANSWER:
        PROMPT
      end
    end

    def current_question?
      keywords = %w[
        today
        latest
        current
        live
        news
        score
        match
        weather
        stock
        stocks
        share
        price
        prices
        breaking
        update
        updates
        trending
        election
        yesterday
        tomorrow
        this
        now
        recently
        recently
        forecast
        traffic
        cricket
        football
        tennis
        nba
        ipl
        world cup
        bitcoin
        ethereum
        gold
        silver
        usd
        inr
      ]

      message = @message.downcase

      keywords.any? { |keyword| message.include?(keyword) }
    end
  end
end
