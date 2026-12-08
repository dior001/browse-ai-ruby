require 'spec_helper'

describe BrowseAi::DSL::BulkRuns do
  let(:robot_id) { ApiHelpers::ROBOT_ID }

  # POST /robots/{robotId}/bulk-runs
  describe '#bulk_run_tasks' do
    let(:payload) do
      {
        'title' => 'Test Bulk Run',
        'inputParameters' => [
          { 'originUrl' => 'Test' }
        ]
      }
    end

    it 'creates a bulk run and executes it on the robot' do
      # The API documents this endpoint as bulk-runs; the client posts to bulk_runs. This stub
      # matches what the client sends today, so correcting the path will need this spec updated.
      stub = stub_api(:post, "robots/#{robot_id}/bulk_runs/",
                      request_body: payload,
                      body: { 'statusCode' => 200, 'messageCode' => 'success',
                              'result' => { 'bulkRun' => bulk_run_attributes } })

      bulk_run = BrowseAi.client.bulk_run_tasks(robot_id:, payload:)

      expect(stub).to have_been_requested
      expect(bulk_run).to be_a(BrowseAi::Resources::BulkRun)
      expect(bulk_run['id']).to eq(ApiHelpers::BULK_RUN_ID)
    end
  end

  # GET robots/{robotId}/bulk-runs
  describe '#get_bulk_runs' do
    it 'returns an array of bulk_runs' do
      stub = stub_api(:get, "robots/#{robot_id}/bulk-runs/", body: {
                        'statusCode' => 200, 'messageCode' => 'success',
                        'result' => { 'totalCount' => 1, 'items' => [bulk_run_attributes] }
                      })

      bulk_runs = BrowseAi.client.get_bulk_runs(robot_id:)

      expect(stub).to have_been_requested
      expect(bulk_runs).to be_a(Array)
      expect(bulk_runs.first).to be_a(BrowseAi::Resources::BulkRun)
      expect(bulk_runs.first['title']).to eq('Test Bulk Run')
    end
  end

  # GET robots/{robotId}/bulk-runs/{id}
  describe '#get_bulk_run' do
    it 'returns an bulk_run' do
      stub = stub_api(:get, "robots/#{robot_id}/bulk-runs/#{ApiHelpers::BULK_RUN_ID}",
                      body: { 'statusCode' => 200, 'messageCode' => 'success',
                              'result' => { 'bulkRun' => bulk_run_attributes } })

      bulk_run = BrowseAi.client.get_bulk_run(robot_id:, id: ApiHelpers::BULK_RUN_ID)

      expect(stub).to have_been_requested
      expect(bulk_run).to be_a(BrowseAi::Resources::BulkRun)
      expect(bulk_run['id']).to eq(ApiHelpers::BULK_RUN_ID)
    end
  end
end
