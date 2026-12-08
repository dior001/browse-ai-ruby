require 'spec_helper'

describe BrowseAi::DSL::Robots do
  # GET /robots
  describe '#get_robots' do
    it 'returns an array of robots' do
      other_id = '9e8d7c6b-5a4f-4e3d-8c2b-1a0f9e8d7c6b'
      stub = stub_api(:get, 'robots/', body: {
                        'statusCode' => 200, 'messageCode' => 'success',
                        'robots' => { 'totalCount' => 2,
                                      'items' => [robot_attributes, robot_attributes(id: other_id, name: 'Watch prices')] }
                      })

      robots = BrowseAi.client.get_robots

      expect(stub).to have_been_requested
      expect(robots).to be_a(Array)
      expect(robots.first).to be_a(BrowseAi::Resources::Robot)
      expect(robots.map { |r| r['id'] }).to eq([ApiHelpers::ROBOT_ID, other_id])
      expect(robots.first['name']).to eq('Extract product listings')
    end
  end

  # GET /robots/{id}
  describe '#get_robot' do
    it 'returns an robot' do
      stub = stub_api(:get, "robots/#{ApiHelpers::ROBOT_ID}",
                      body: { 'statusCode' => 200, 'messageCode' => 'success', 'robot' => robot_attributes })

      robot = BrowseAi.client.get_robot(id: ApiHelpers::ROBOT_ID)

      expect(stub).to have_been_requested
      expect(robot).to be_a(BrowseAi::Resources::Robot)
      expect(robot['id']).to eq(ApiHelpers::ROBOT_ID)
    end
  end
end
