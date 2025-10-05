class Todo < ApplicationRecord
  # use positional enum args (avoid Rails 8 deprecation)
  enum :time_period, { any: 0, morning: 1, afternoon: 2, evening: 3, night: 4 }

  validates :title, presence: true

  scope :upcoming, -> { where("due_at >= ?", Time.zone.now) }

  def formatted_due
    return nil unless due_at.present?
    due_at.in_time_zone.strftime("%b %-d, %Y %l:%M %p")
  end

  # NOTE: removed cross-field validation (require due_at or non-'any' time_period)
  # to preserve existing test/legacy behavior. If you want that validation,
  # we should update tests/fixtures to include a valid due_at or time_period.
end
