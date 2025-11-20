class CreateMatches < ActiveRecord::Migration[8.1]
  def change
    create_table :matches do |t|
      t.references :tournament, null: false, foreign_key: true
      t.references :home_team, null: false, foreign_key: true
      t.references :away_team, null: false, foreign_key: true
      t.datetime :match_date
      t.string :status
      t.integer :home_score
      t.integer :away_score
      t.string :round

      t.timestamps
    end
  end
end
