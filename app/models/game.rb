class Game < ApplicationRecord
  belongs_to :user

  before_create :generate_join_code
  
  private

  def generate_join_code
    self.join_code = SecureRandom.alphanumeric(6).upcase
  end
end
