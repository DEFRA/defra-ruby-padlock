# frozen_string_literal: true

module DefraRuby
  module Padlock
    # Custom error class to handle Padlock API errors
    class ApiError < StandardError
      # The HTTP status code Padlock responded with, or nil when there was no response (a timeout)
      attr_reader :status

      def initialize(msg = "Padlock API error", status: nil)
        super(msg)
        @status = status
      end
    end
  end
end
