class Task < ApplicationRecord
  # Ensure every task has a title and limit its length
  validates :title, presence: true, length: { maximum: 100 }

  # Set default for completed so nil becomes false in memory
  after_initialize :set_default_completed, if: :new_record?

  private

  def set_default_completed
    self.completed = false if completed.nil?
  end
end
