class Player < ApplicationRecord
    has_many :score_histories, dependent: :destroy
    
    validates :name, presence: true, uniqueness: true
    validates :score, numericality: { greater_than_or_equal_to: 0 }
end
