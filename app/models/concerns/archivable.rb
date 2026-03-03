module Archivable
  extend ActiveSupport::Concern

  included do
    scope :archived, -> { where(archived: true) }
    scope :active, -> { where(archived: false) }
  end

  def archive
    self.archived = true
  end

  def archive!
    update!(archived: true)
  end

  def unarchive
    self.archived = false
  end

  def unarchive!
    update!(archived: false)
  end
end
