require 'webmock/rspec'
require 'browse_ai'

require_relative 'support/api_helpers'

# Credentials come from the environment, falling back to a value that is obviously fake. Nothing
# here reads config/gem_secret.yml: the suite talks only to WebMock, so a checkout with no
# credentials and no network still runs green.
TEST_API_KEY = ENV.fetch('BROWSE_AI_API_KEY', 'test_browse_ai_api_key').freeze

RSpec.configure do |config|
  config.include ApiHelpers

  config.before do
    BrowseAi.api_key = TEST_API_KEY
    # BrowseAi.client memoizes a client built from the api_key at the time; drop it so every
    # example sees the key set above.
    BrowseAi.instance_variable_set(:@client, nil)
  end
end
