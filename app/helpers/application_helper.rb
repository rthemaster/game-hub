module ApplicationHelper
  def localized_attr(object, attribute)
    locale_attr = "#{attribute}_#{I18n.locale}"
    # Fallback to English if the localized version is blank
    if object.respond_to?(locale_attr) && object.send(locale_attr).present?
      object.send(locale_attr)
    else
      object.send(attribute)
    end
  end
end
