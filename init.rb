# frozen_string_literal: true

# Redmine "Description Notice" plugin.
#
# Adds a configurable red warning above and below every formatted-text
# (description) block via CSS. Settings: Administration -> Plugins ->
# Description Notice -> Configure.

Redmine::Plugin.register :redmine_description_notice do
  name 'Description Notice'
  author 'IT Helpdesk'
  description 'Shows a configurable compliance notice above and below every description / wiki text editor block (issue forms, wiki edits, news, forums).'
  version '1.1.0'
  requires_redmine version_or_higher: '7.0.0'

  settings default: RedmineDescriptionNotice::DEFAULTS,
           partial: 'redmine_description_notice/settings/settings'
end
