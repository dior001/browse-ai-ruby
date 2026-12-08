# Browse AI Ruby Client

A Ruby wrapper for the Browse AI API.

https://www.browse.ai/docs/api/v2

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'browse_ai'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install browse_ai

## Usage

Set the client API key.
```
BrowseAi.api_key = <your API key>
```

Get robots.
```
robots = BrowseAi.client.get_robots
```

Get a robot.
```
robot = BrowseAi.client.get_robot(id: '<robot UUID>')
```

Get a robot's tasks.
```
tasks = BrowseAi.client.get_tasks(robot_id: '<robot UUID>')
```

Get a robot's task.
```
task = BrowseAi.client.get_tasks(robot_id: '<robot UUID>', id: '<task UUID>')
```

Run a robot.
```
# Example JSON payload. The input parameters will vary depending on your robot's configuration.
payload = {'inputParameters' => {'originUrl' => 'Test'}} 
task = BrowseAi.client.run_robot(robot_id: '<robot UUID>', payload:)
```

Get a robot's monitors.
```
monitors = BrowseAi.client.get_monitors(robot_id: '<robot UUID>')
```

Get a robot's monitor.
```
monitor = BrowseAi.client.get_monitors(robot_id: '<robot UUID>', id: '<monitor UUID>')
```

Get a robot's webhooks.
```
webhooks = BrowseAi.client.get_webhooks(robot_id: '<robot UUID>')
```

Get a robot's bulk runs.
```
bulk_runs = BrowseAi.client.get_bulk_runs(robot_id: '<robot UUID>')
```

Get a robot's bulk run.
```
bulk_run = BrowseAi.client.get_bulk_run(robot_id: '<robot UUID>', id: '<task UUID>')
```

Execute a bulk run of tasks on a robot.
```
# Example JSON payload. The input parameters will vary depending on your robot's configuration.
payload = {'title' => 'Test Bulk Run', 'inputParameters' => [{'originUrl' => 'Test'}]} 
bulk_run = BrowseAi.client.bulk_run_tasks(robot_id: '<robot UUID>', payload:)
```

## Testing

Testing uses [RSpec](https://github.com/rspec/rspec) and [WebMock](https://github.com/bblimke/webmock).

The specs never call the Browse AI API: every request is stubbed with WebMock, so the suite needs no
API key, no account data and no network.

```
bundle install
bundle exec rspec
```

## API Documentation
https://www.browse.ai/docs/api/v2

## Contributing

1. Fork it ( https://github.com/dior001/browse-ai-ruby/fork )
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create a new Pull Request
