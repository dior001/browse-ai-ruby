require 'json'

# Request stubbing shared by the endpoint specs.
#
# Every stub requires the Authorization header, so a method that forgot to send the key would
# fail to match rather than quietly pass.
module ApiHelpers
  JSON_HEADERS = { 'Content-Type' => 'application/json' }.freeze

  ROBOT_ID = '4f5cd7ff-6c98-4cac-8cf0-d7d0cb050b06'.freeze
  TASK_ID = 'a3b1a4c2-7d5e-4f0a-9b3c-2e1d0f9a8b7c'.freeze
  MONITOR_ID = '8c2e9b17-3f4a-4d6e-a1b2-c3d4e5f60718'.freeze
  WEBHOOK_ID = 'f1e2d3c4-b5a6-4978-8a9b-0c1d2e3f4a5b'.freeze
  BULK_RUN_ID = '0d9c8b7a-6f5e-4d3c-9b2a-1f0e9d8c7b6a'.freeze

  def api_url(path)
    "#{BrowseAi.url}#{path}"
  end

  def auth_header
    { 'Authorization' => "Bearer #{TEST_API_KEY}" }
  end

  def stub_api(method, path, body:, status: 200, request_body: nil)
    options = { headers: auth_header }
    options[:body] = request_body.is_a?(Hash) ? request_body.to_json : request_body unless request_body.nil?

    stub_request(method, api_url(path))
      .with(**options)
      .to_return(status: status, body: body.to_json, headers: JSON_HEADERS)
  end

  def robot_attributes(id: ROBOT_ID, name: 'Extract product listings')
    {
      'id' => id,
      'name' => name,
      'createdAt' => 1_733_700_000_000,
      'inputParameters' => [
        { 'name' => 'originUrl', 'type' => 'url', 'label' => 'Origin URL', 'required' => true,
          'defaultValue' => 'https://www.example.com/products' }
      ]
    }
  end

  def task_attributes(id: TASK_ID, status: 'successful')
    {
      'id' => id,
      'robotId' => ROBOT_ID,
      'status' => status,
      'runByUserId' => nil,
      'runByAPI' => true,
      'createdAt' => 1_733_700_100_000,
      'startedAt' => 1_733_700_101_000,
      'finishedAt' => 1_733_700_160_000,
      'inputParameters' => { 'originUrl' => 'https://www.example.com/products' },
      'capturedTexts' => { 'Title' => 'Example product' },
      'capturedScreenshots' => {},
      'capturedLists' => {}
    }
  end

  def monitor_attributes(id: MONITOR_ID)
    {
      'id' => id,
      'name' => 'Daily product check',
      'status' => 'active',
      'createdAt' => 1_733_700_200_000,
      'inputParameters' => { 'originUrl' => 'https://www.example.com/products' },
      'schedule' => 'FREQ=DAILY;INTERVAL=1',
      'notifyOnCapturedTextChange' => true,
      'notifyOnCapturedScreenshotChange' => false
    }
  end

  def webhook_attributes(id: WEBHOOK_ID)
    {
      'id' => id,
      'hookUrl' => 'https://hooks.example.com/browse-ai',
      'eventType' => 'taskFinished',
      'createdAt' => 1_733_700_300_000
    }
  end

  def bulk_run_attributes(id: BULK_RUN_ID)
    {
      'id' => id,
      'title' => 'Test Bulk Run',
      'status' => 'in-progress',
      'createdAt' => 1_733_700_400_000,
      'tasksCount' => 2,
      'successfulTasksCount' => 0,
      'failedTasksCount' => 0
    }
  end
end
