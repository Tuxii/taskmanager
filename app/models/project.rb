class Project < ApplicationRecord
  include Archivable

  validates :name, presence: true
  has_many :taggings, as: :taggable, dependent: :destroy
  has_many :tags, through: :taggings
  has_many :tasks, dependent: :destroy
end
