class LearningPath < ApplicationRecord
  belongs_to :user
  belongs_to :goal
  has_many :learning_modules, dependent: :destroy
end
