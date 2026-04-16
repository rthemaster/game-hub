class SettingsController < ApplicationController
  before_action :require_login
  before_action :set_setting

  def edit
  end

  def update
    if @setting.update(setting_params)
      redirect_to edit_settings_path, notice: 'Settings updated successfully.'
    else
      render :edit
    end
  end

  private

  def set_setting
    @setting = Setting.first_or_initialize(
      site_name: 'Blackwater Game Hub',
      description: 'Command the pirate admin deck for all games.'
    )
  end

  def setting_params
    params.require(:setting).permit(:site_name, :description)
  end
end
