class CreateLearningModules < ActiveRecord::Migration[8.0]
  def change
    create_table :learning_modules do |t|
      t.string :title
      t.text :content
      t.references :learning_path, null: false, foreign_key: true
      t.integer :week

      t.timestamps
    end
  end
end
