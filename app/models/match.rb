class Match < ApplicationRecord
  belongs_to :tournament
  belongs_to :home_team, class_name: 'Team'
  belongs_to :away_team, class_name: 'Team'
  has_many :goals, dependent: :destroy
end
