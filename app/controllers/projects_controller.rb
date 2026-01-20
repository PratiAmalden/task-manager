class ProjectsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_project, only: [ :show, :update, :destroy ]

  def index
    render_resource(Project.all.in)
  end

  def show
    render_resource(@project)
  end

  def create
    project = current_user.projects.build(project_params)
    render_save(project, success_status: :created)
  end

  def update
    if @project.update(project_params)
      render_resource(@project)
    else
      render_errors(@project)
    end
  end

  def destroy
    @project.destroy
    head :no_content
  end

  private
  def project_params
    params.expect(project: [ :name ])
  end

  def set_project
    @project = Project.includes(:issues).find(params[:id])
  end
end
