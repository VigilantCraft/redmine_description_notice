# frozen_string_literal: true

# Redmine "Description Notice" plugin - settings and CSS builder.
#
# Settings are stored by Redmine's standard plugin settings mechanism
# (Administration -> Plugins -> Description Notice -> Configure). The admin
# form posts string-keyed values; DEFAULTS apply when a key is missing.

module RedmineDescriptionNotice
  SETTING_NAME = 'plugin_redmine_description_notice'

  DEFAULTS = {
    'enabled' => '1',
    'top_text' => 'System Approved for Unclassified Data Only',
    'bottom_text' => 'System Approved for Unclassified Data Only',
    'text_color' => '#cc0000',
    'background_color' => '',
    'scope' => 'all'
  }.freeze

  class << self
    # Reads a setting with fallback to the built-in default. Handles both
    # string keys (saved by the admin form) and symbol keys.
    def setting(key)
      value = stored_settings[key.to_s]
      value = stored_settings[key.to_sym] if value.nil?
      value.nil? ? DEFAULTS[key.to_s] : value
    end

    def enabled?
      setting('enabled').to_s == '1'
    end

    # Builds the CSS rules injected into the page head. Returns '' when the
    # notice is disabled or both texts are blank.
    def css_rules
      return '' unless enabled?

      top = setting('top_text').to_s.strip
      bottom = setting('bottom_text').to_s.strip
      return '' if top.empty? && bottom.empty?

      prefix = setting('scope') == 'issues' ? 'body.controller-issues ' : ''
      color = sanitize_color(setting('text_color'), '#cc0000')
      background = sanitize_color(setting('background_color'), nil)

      css = +<<~CSS
        #{prefix}.jstBlock::before,
        #{prefix}.jstBlock::after {
          display: block;
          padding: 2px 8px;
          font-weight: bold;
          font-size: 0.9em;
          line-height: 1.4;
          color: #{color};
      CSS
      css << "          background: #{background};\n" unless background.nil?
      css << "        }\n"
      css << "#{prefix}.jstBlock::before { content: \"#{css_string(top)}\"; margin-bottom: 2px; }\n" unless top.empty?
      css << "#{prefix}.jstBlock::after { content: \"#{css_string(bottom)}\"; margin-top: 2px; }\n" unless bottom.empty?
      css
    end

    private

    def stored_settings
      stored = Setting[SETTING_NAME]
      stored.is_a?(Hash) ? stored : {}
    rescue StandardError
      {}
    end

    # Keeps only safe color characters (hex values or CSS color names) to
    # prevent any CSS injection.
    def sanitize_color(value, fallback)
      cleaned = value.to_s.strip.gsub(/[^#A-Za-z0-9\s-]/, '')[0, 32]
      cleaned.empty? ? fallback : cleaned
    end

    # Escapes a string for use inside a CSS `content: "..."` value:
    # backslashes and quotes are escaped, line breaks removed, and angle
    # brackets rewritten as CSS escapes so `</style>` can never break out.
    def css_string(value)
      value.to_s
           .gsub('\\') { '\\\\' }
           .gsub('"') { '\\"' }
           .gsub('<') { '\\3C ' }
           .gsub('>') { '\\3E ' }
           .delete("\r\n")
    end
  end
end
