class CreateScoreHistories < ActiveRecord::Migration[8.0]
  def change
    create_table :score_histories do |t|
      t.references :player, null: false, foreign_key: true
      t.integer :score_change
      t.integer :previous_score
      t.integer :new_score
      t.string :description

      t.timestamps
    end
  end
end
