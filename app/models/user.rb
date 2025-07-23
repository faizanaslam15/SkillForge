class User < ApplicationRecord
  has_secure_password
  has_many :learning_paths
end
