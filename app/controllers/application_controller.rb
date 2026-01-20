class ApplicationController < ActionController::API
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  include Authentication

  rescue_from ActiveRecord::RecordNotFound do
    render json: { error: "Not found" }, status: :not_found
  end

  private
  def render_resource(resource, status: :ok)
    render json: resource, status: status
  end

  def render_errors(resource, status: :unprocessable_entity)
    render json: { errors: resource.errors.full_messages }, status: status
  end

  def render_save(resource, success_status: :ok)
    if resource.save
      render_resource(resource, status: success_status)
    else
      render_errors(resource)
    end
  end
end
