class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Label CSRF failures so the React client can tell them apart from validation
  # errors, then fetch a fresh token and retry (see app/javascript/api/client.js).
  rescue_from ActionController::InvalidAuthenticityToken do
    render json: { code: "invalid_csrf_token", error: "Your session expired. Reload the page and try again." },
           status: :unprocessable_entity
  end

  private

  # Serves the React shell for HTML requests on migrated pages.
  # React Router renders the correct component; data comes via the JSON branch.
  def render_react_app(status: :ok)
    render "pages/app", layout: "react", status: status
  end
end
