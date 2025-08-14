class Task < ApplicationRecord
  # Ensure every task has a title and limit its length
  validates :title, presence: true, length: { maximum: 100 }

  # Set default for completed so nil becomes false in memory
  after_initialize :set_default_completed, if: :new_record?

  # multiple attachments
  has_many_attached :files

  # Server-side validation for file type and size
  validate :files_type_and_size

  private

  def files_type_and_size
    return unless files.attached?

    allowed_types = %w[
      image/png image/jpeg image/webp application/pdf text/plain application/zip
    ]
    max_size = 25.megabytes

    files.each do |f|
      if f.byte_size > max_size
        errors.add(:files, "#{f.filename} is too large (max 25MB)")
      end

      unless allowed_types.include?(f.content_type)
        errors.add(:files, "#{f.filename} has unsupported content type (#{f.content_type})")
      end
    end
  end

  def set_default_completed
    self.completed = false if completed.nil?
  end
end
