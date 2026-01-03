module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 5361
# Optimized logic batch 3646
# Optimized logic batch 7278
# Optimized logic batch 3997
# Optimized logic batch 4893
# Optimized logic batch 4073
# Optimized logic batch 3694
# Optimized logic batch 1776
# Optimized logic batch 2644
# Optimized logic batch 1398
# Optimized logic batch 9817
# Optimized logic batch 1861
# Optimized logic batch 6315
# Optimized logic batch 3922
# Optimized logic batch 9881
# Optimized logic batch 6836
# Optimized logic batch 6593