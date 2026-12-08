require 'spec_helper'

describe BrowseAi::Client do
  subject(:client) { BrowseAi::Client.new }

  describe '#request' do
    it 'sends the API key as a bearer token and asks for JSON' do
      stub = stub_request(:get, api_url('robots/'))
             .with(headers: { 'Authorization' => "Bearer #{TEST_API_KEY}", 'Accept' => 'application/json' })
             .to_return(status: 200, body: '{}')

      expect(client.request(:get, 'robots/').status).to eq(200)
      expect(stub).to have_been_requested
    end

    it 'rejects an HTTP method it does not support' do
      expect { client.request(:patch, 'robots/') }.to raise_error(ArgumentError, /Unsupported method :patch/)
    end

    it 'raises ResourceNotFoundError on a 404' do
      stub_request(:get, api_url('robots/missing')).to_return(status: 404, body: '{}')

      expect { client.request(:get, 'robots/missing') }
        .to raise_error(BrowseAi::Errors::ResourceNotFoundError)
    end

    it 'raises ClientError on any other non-2xx status' do
      stub_request(:get, api_url('robots/')).to_return(status: 401, body: '{}')

      expect { client.request(:get, 'robots/') }.to raise_error(BrowseAi::Errors::ClientError)
    end
  end
end
