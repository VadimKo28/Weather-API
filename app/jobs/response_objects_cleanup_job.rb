class ResponseObjectsCleanupJob < ApplicationJob
  queue_as :default

  def perform(*args)
    ResponseObject.delete_all_records
  end
end
