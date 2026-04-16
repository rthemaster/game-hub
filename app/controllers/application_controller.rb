class ApplicationController < ActionController::Base
  around_action :set_locale

  def set_locale(&action)
    locale = params[:locale] || cookies[:locale] || I18n.default_locale
    locale = I18n.default_locale unless I18n.available_locales.include?(locale.to_sym)
    
    cookies[:locale] = locale
    I18n.with_locale(locale, &action)
  end

  # Ensure locale is persisted in links
  def default_url_options
    { locale: I18n.locale }
  end
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_user, :current_setting

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def current_setting
    @current_setting ||= Setting.first_or_initialize(
      site_name: 'Blackwater Game Hub',
      description: 'Manage your private fleet of games with pirate flair.'
    )
  end

  def require_login
    unless current_user
      redirect_to login_path, alert: 'Please log in to access this page.'
    end
  end
end
