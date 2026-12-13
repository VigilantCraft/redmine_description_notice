# frozen_string_literal: true

module RedmineDescriptionNotice
  module Hooks
    class ViewHook < Redmine::Hook::ViewListener
      render_on :view_layouts_base_html_head, partial: 'hooks/redmine_description_notice/html_head'
    end
  end
end
