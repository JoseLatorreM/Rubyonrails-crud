class Player < ApplicationRecord
  belongs_to :team
  has_many :goals, dependent: :destroy
end
