# ChromeDriver raises UnknownError, not a stale element error, when a frame
# navigates while it's being read, as the live previews do. Capybara only
# retries the errors it knows are temporary, so this has it retry that one too.
module CapybaraFrameNavigationRetry
  def catch_error?(error, errors = nil)
    super || (error.is_a?(Selenium::WebDriver::Error::UnknownError) &&
      error.message.include?("Node with given id does not belong to the document"))
  end
end

Capybara::Node::Base.prepend(CapybaraFrameNavigationRetry)
