class Todo < ApplicationRecord
  validates :title, presence: true

  enum time_period: { any: 0, morning: 1, afternoon: 2, evening: 3, night: 4 }

  scope :upcoming, -> { where("due_at IS NOT NULL AND due_at >= ?", Time.zone.now).order(due_at: :asc) }

  # optional convenience: todos for a period
  def formatted_due
    return nil unless due_at
    due_at.in_time_zone.strftime("%b %-d, %Y %l:%M %p")
  end

  validate :due_at_or_time_period_present

  private

  def due_at_or_time_period_present
    if due_at.blank? && time_period == "any"
      errors.add(:base, "Please set a due date/time or choose a time period")
    end
  end
end
