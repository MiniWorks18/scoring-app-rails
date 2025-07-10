class ScoreHistory < ApplicationRecord
  belongs_to :player
  
  validates :score_change, presence: true
  validates :previous_score, presence: true
  validates :new_score, presence: true
  
  scope :recent_first, -> { order(created_at: :desc) }
end
