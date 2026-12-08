require 'spec_helper'

describe BrowseAi::DSL::Tasks do
  let(:robot_id) { ApiHelpers::ROBOT_ID }

  # POST /robots/{robotId}/tasks
  describe '#run_robot' do
    let(:payload) do
      {
        'inputParameters' => {
          'originUrl' => 'Test'
        }
      }
    end

    it 'creates a task and runs it' do
      stub = stub_api(:post, "robots/#{robot_id}/tasks/",
                      request_body: payload,
                      body: { 'statusCode' => 200, 'messageCode' => 'success',
                              'result' => task_attributes(status: 'in-progress') })

      task = BrowseAi.client.run_robot(robot_id:, payload:)

      expect(stub).to have_been_requested
      expect(task).to be_a(BrowseAi::Resources::Task)
      expect(task['id']).to eq(ApiHelpers::TASK_ID)
      expect(task['status']).to eq('in-progress')
    end
  end

  # GET robots/{robotId}/tasks
  describe '#get_tasks' do
    it 'returns an array of tasks' do
      stub = stub_api(:get, "robots/#{robot_id}/tasks/", body: {
                        'statusCode' => 200, 'messageCode' => 'success',
                        'tasks' => { 'totalCount' => 1, 'pageNumber' => 1, 'hasMore' => false,
                                     'items' => [task_attributes] }
                      })

      tasks = BrowseAi.client.get_tasks(robot_id:)

      expect(stub).to have_been_requested
      expect(tasks).to be_a(Array)
      expect(tasks.first).to be_a(BrowseAi::Resources::Task)
      expect(tasks.first['id']).to eq(ApiHelpers::TASK_ID)
    end
  end

  # GET robots/{robotId}/tasks/{id}
  describe '#get_task' do
    it 'returns an task' do
      stub = stub_api(:get, "robots/#{robot_id}/tasks/#{ApiHelpers::TASK_ID}",
                      body: { 'statusCode' => 200, 'messageCode' => 'success', 'task' => task_attributes })

      task = BrowseAi.client.get_task(robot_id:, id: ApiHelpers::TASK_ID)

      expect(stub).to have_been_requested
      expect(task).to be_a(BrowseAi::Resources::Task)
      expect(task['capturedTexts']).to eq('Title' => 'Example product')
    end
  end
end
