set :output, "log/cron_log.log"
env :PATH, ENV['PATH']

every 1.day, at: '11:55 pm'  do
  runner "puts 'REsponseObject records was been deleted'", :environment => "development"
  runner "ResponseObjectsCleanupJob.perform_later", :environment => "development"
end
