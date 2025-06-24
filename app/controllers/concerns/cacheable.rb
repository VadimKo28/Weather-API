module Cacheable 
  extend ActiveSupport::Concern

  included do
    def cached_data(key)
      Rails.cache.read(key)
    end
  end
end