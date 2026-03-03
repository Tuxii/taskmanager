class Task < ApplicationRecord
  before_validation :set_default_status

  validates :title, presence: true, length: { minimum: 3, maximum: 255 }
  validates :status, presence: true
  validates :priority, presence: true

  enum :status, %i[todo in_progress done]
  enum :priority, %i[low medium high]

  belongs_to :project, optional: true
  has_many :taggings, as: :taggable, dependent: :destroy
  has_many :tags, through: :taggings

  scope :urgent, -> { where(priority: :high).where.not(status: :done) }
  scope :overdue, -> { where(due_on: ...Date.current).where.not(status: :done) }
  scope :by_status, ->(status) { where(status: status) }
  scope :by_priority, ->(priority) { where(priority: priority) }

  def urgent?
    high? && !done?
  end

  def overdue?
    !done? && due_on.present? && due_on < Date.current
  end

  private

  def set_default_status
    self.status ||= :todo
  end
end
