class FakeJob < ApplicationJob
  queue_as :default

  def perform
    characters = %w[| / - \\]

    puts "I'm starting the fake job\n\n"

    50.times do |i|
      sleep(0.1)

      print("\rLoading data for the fake job #{characters[i % 4]}")
    end
    puts "\rOK I'm done loading fake data for background job"
  end
end
