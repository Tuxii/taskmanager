class Project < ApplicationRecord
  include Archivable

  validates :name, presence: true
  has_many :tasks, dependent: :destroy
end
