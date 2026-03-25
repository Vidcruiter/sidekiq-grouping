# frozen_string_literal: true

module Sidekiq
  module Grouping
    module Config
      def self.options
        if Sidekiq.respond_to?(:[]) # Sidekiq 6.x
          Sidekiq[:grouping] || {}
        elsif Sidekiq.respond_to?(:options) # Sidekiq <= 5.x
          Sidekiq.options[:grouping] || Sidekiq.options["grouping"] || {}
        else # Sidekiq 7.x
          Sidekiq.default_configuration[:grouping] || {}
        end
      end

      # Queue size overflow check polling interval
      mattr_accessor :poll_interval, default: options[:poll_interval] || 3

      # Maximum batch size
      mattr_accessor :max_batch_size, default: options[:max_batch_size] || 1000

      # Batch queue flush lock timeout
      mattr_accessor :lock_ttl, default: options[:lock_ttl] || 1

      # Option to override how Sidekiq::Grouping know about tests env
      mattr_accessor :tests_env, default: options[:tests_env] || (
        defined?(::Rails) && Rails.respond_to?(:env) && Rails.env.test?
      )
    end
  end
end
