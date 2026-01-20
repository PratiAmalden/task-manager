class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project
  before_action :set_issue
  before_action :set_comment, only: [ :show, :update, :destroy ]

  def index
    render_resource(@issue.comments)
  end

  def show
    render_resource(@comment)
  end

  def create
    comment = @issue.comments.new(comment_params.merge(user: current_user))
    render_save(comment, success_status: :created)
  end


  def update
    if @comment.update(comment_params)
      render_resource(comment)
    else
      render_errors(@comment)
    end
  end

  def destroy
    @comment.destroy
    head :no_content
  end

  private

  def set_project
    @project = Project.find(params[:project_id])
  end

  def set_issue
    @issue = @project.issues.find(params[:issue_id])
  end

  def set_comment
    @comment = @issue.comments.find(params[:id])
  end

  def comment_params
    params.expect(comment: [ :body ])
  end
end
