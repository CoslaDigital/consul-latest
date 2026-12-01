load Rails.root.join("app", "models", "poll", "voter.rb")

class Poll
  class Voter < ApplicationRecord
    def skip_user_verification?
      true
    end
  end
end
