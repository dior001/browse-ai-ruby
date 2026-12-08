require 'spec_helper'

describe BrowseAi::DSL::Webhooks do
  let(:robot_id) { ApiHelpers::ROBOT_ID }

  # GET /webhooks
  describe '#get_webhooks' do
    it 'returns an array of webhooks' do
      stub = stub_api(:get, "robots/#{robot_id}/webhooks/", body: {
                        'statusCode' => 200, 'messageCode' => 'success',
                        'webhooks' => { 'totalCount' => 1, 'items' => [webhook_attributes] }
                      })

      webhooks = BrowseAi.client.get_webhooks(robot_id:)

      expect(stub).to have_been_requested
      expect(webhooks).to be_a(Array)
      expect(webhooks.first).to be_a(BrowseAi::Resources::Webhook)
      expect(webhooks.first['hookUrl']).to eq('https://hooks.example.com/browse-ai')
    end
  end
end
