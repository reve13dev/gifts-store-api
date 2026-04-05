# Rack::Cors calls URI.parse on each origin — values must include a scheme.
# Bad:  CORS_ORIGINS=127.0.0.1
# Good: CORS_ORIGINS=http://127.0.0.1:5173,http://localhost:5173
# Production: set CORS_ORIGINS to your Vite/frontend URL(s), e.g. https://grocery.vercel.app
cors_origins =
  if ENV["CORS_ORIGINS"].blank?
    if Rails.env.production?
      Rails.logger.warn "[cors] CORS_ORIGINS not set; allowing all origins. Set CORS_ORIGINS for production."
    end
    "*"
  else
    ENV["CORS_ORIGINS"].split(",").map(&:strip).reject(&:empty?).map do |origin|
      next origin if origin == "*"
      next origin if origin.start_with?("http://", "https://")

      "http://#{origin}"
    end
  end

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  allow do
    origins cors_origins

    resource "*",
      headers: :any,
      methods: [:get, :post, :put, :patch, :delete, :options, :head]
  end
end
