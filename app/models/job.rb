class Job < ApplicationRecord
  validates :title, :company, :description, :location, :job_type, :status, presence: true

  scope :open_jobs, -> { where(status: "open").order(posted_at: :desc) }

  scope :search, ->(query) {
    return all if query.blank?
    term = "%#{sanitize_sql_like(query)}%"
    where("title LIKE :t OR company LIKE :t OR description LIKE :t", t: term)
  }

  scope :by_location, ->(loc) { loc.present? ? where(location: loc) : all }
  scope :by_job_type, ->(jt) { jt.present? ? where(job_type: jt) : all }

  LOCATIONS = %w[remote hybrid onsite].freeze
  JOB_TYPES = %w[full-time part-time contract].freeze
  STATUSES = %w[open closed].freeze

  def location_label
    location&.titleize
  end

  def job_type_label
    job_type&.titleize
  end

  def posted_ago
    return "Just now" unless posted_at
    days = (Time.current - posted_at).to_i / 86400
    return "Today" if days == 0
    return "Yesterday" if days == 1
    return "#{days} days ago" if days < 30
    "#{days / 30} months ago"
  end
end
