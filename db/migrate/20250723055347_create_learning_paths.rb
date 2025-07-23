class CreateLearningPaths < ActiveRecord::Migration[8.0]
  def change
    create_table :learning_paths do |t|
      t.references :user, null: false, foreign_key: true
      t.references :goal, null: false, foreign_key: true

      t.timestamps
    end
  end
end
