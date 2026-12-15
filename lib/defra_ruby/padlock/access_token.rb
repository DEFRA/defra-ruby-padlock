# frozen_string_literal: true

module DefraRuby
  module Padlock
    # Holds the Padlock access token in memory and requests a new one once it has expired
    class AccessToken
      class << self
        # Returns the token with the cookies that came with it, as { token:, cookies:, expires_at: }.
        #
        # Padlock's gateway sets an affinity cookie (gateway_aff) with the token. A token is only
        # accepted by the gateway node that issued it, so requests made with the token must send
        # these cookies back, or they get a random 403. Both come from one read of the cache, so a
        # thread renewing the token at the same moment cannot pair this token with its cookies.
        def fetch
          cached = @cached
          cached = request_token if cached.nil? || Time.now >= cached[:expires_at]

          cached
        end

        def reset
          @cached = nil
        end

        private

        # The token and its expiry are stored together so another thread never sees one without the other
        def request_token
          requested_at = Time.now
          response = DefraRuby::Padlock::API.new.access_token
          body = response[:body]

          @cached = {
            token: body["access_token"],
            cookies: response[:cookies],
            expires_at: requested_at + body["expires_in"]
          }
        end
      end
    end
  end
end
