class UpdateUserJob < ApplicationJob
  queue_as :default

  def perform(user)
    puts "Calling Clearbit API for #{user.email}...\n\n"
    # TODO: perform a time consuming task like Clearbit's Enrichment API.
    20.times do
      sleep(0.1)
      print('.')
    end
    puts "\n\nDone! Enriched #{user.email} with Clearbit"
  end
end
