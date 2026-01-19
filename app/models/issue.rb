class Issue < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: "User"
  has_many :comments, dependent: :destroy

  enum :status, { pending: 0, in_process: 1, completed: 2 }

  validates :title, presence: true
  validates :status, presence: true

  # reusable query: issues belonging to this project
  scope :for_project, ->(project_id) { where(project_id: project_id) }
  # status filter
  scope :with_status, ->(status_key) {
    status_key.present? && statuses.key?(status_key) ? where(status: statuses[status_key]) : all
  }
  # orders newest first
  scope :recent_first, -> { order(created_at: :desc) }
  scope :with_comments, -> { includes(:comments) }


  def self.search(project_id:, status: nil)
    for_project(project_id)
      .with_status(status)
      .recent_first
      .with_comments
  end
end
