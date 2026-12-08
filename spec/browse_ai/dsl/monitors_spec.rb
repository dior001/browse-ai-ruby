require 'spec_helper'

describe BrowseAi::DSL::Monitors do
  let(:robot_id) { ApiHelpers::ROBOT_ID }

  # GET /monitors
  describe '#get_monitors' do
    it 'returns an array of monitors' do
      stub = stub_api(:get, "robots/#{robot_id}/monitors/", body: {
                        'statusCode' => 200, 'messageCode' => 'success',
                        'monitors' => { 'totalCount' => 1, 'items' => [monitor_attributes] }
                      })

      monitors = BrowseAi.client.get_monitors(robot_id:)

      expect(stub).to have_been_requested
      expect(monitors).to be_a(Array)
      expect(monitors.first).to be_a(BrowseAi::Resources::Monitor)
      expect(monitors.first['id']).to eq(ApiHelpers::MONITOR_ID)
    end
  end

  # GET /monitors/{id}
  describe '#get_monitor' do
    it 'returns an monitor' do
      stub = stub_api(:get, "robots/#{robot_id}/monitors/#{ApiHelpers::MONITOR_ID}",
                      body: { 'statusCode' => 200, 'messageCode' => 'success', 'monitor' => monitor_attributes })

      monitor = BrowseAi.client.get_monitor(robot_id:, id: ApiHelpers::MONITOR_ID)

      expect(stub).to have_been_requested
      expect(monitor).to be_a(BrowseAi::Resources::Monitor)
      expect(monitor['schedule']).to eq('FREQ=DAILY;INTERVAL=1')
    end
  end
end
