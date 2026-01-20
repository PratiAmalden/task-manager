class IssuesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project
  before_action :set_issue, only: [ :show, :update, :destroy ]

  def index
    issues = Issue.search(project_id: @project.id, status: params[:status])
      .limit(limit)
      .offset(offset)
    render_resource(issues)
  end

  def show
    render_resource(@issue)
  end

  def create
    issue = @project.issues.new(issue_params.merge(assignee: current_user))
    render_save(issue, success_status: :created)
  end

  def update
    if @issue.update(issue_params)
      render_resource(@issue)
    else
      render_errors(@issue)
    end
  end

  def destroy
    @issue.destroy
    head :no_content # 204 No Content
  end

  private

  def set_project
    @project = Project.find(params[:project_id])
  end

  def set_issue
    @issue = @project.issues.with_comments.find(params[:id])
  end

  def issue_params
    params.expect(issue: [ :title, :description, :status ])
  end

  def limit
    [ params.fetch(:limit, 20).to_i, 100 ].min
  end

  def offset
    [ params.fetch(:offset, 0).to_i, 0 ].max # Ensures offset can never be negative
  end
end
