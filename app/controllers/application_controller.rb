# Switch inheritance to ActionController::Base so views, CSRF tokens, and form_with work
class ApplicationController < ActionController::Base
end
