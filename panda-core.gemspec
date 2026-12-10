# frozen_string_literal: true

require_relative "lib/panda/core/version"

Gem::Specification.new do |spec|
  spec.name = "panda-core"
  spec.version = Panda::Core::VERSION
  spec.authors = ["James Inman", "Otaina Limited"]
  spec.email = ["james@otaina.co.uk"]

  spec.summary = "Core framework for Panda-powered Rails applications"
  spec.description = "Authentication, admin UI components, navigation, tags, imports, and extension hooks for Rails apps built on the Panda ecosystem"
  spec.homepage = "https://github.com/tastybamboo/panda-core"
  spec.license = "BSD-3-Clause"
  spec.required_ruby_version = ">= 3.0.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["changelog_uri"] = "#{spec.homepage}/blob/main/CHANGELOG.md"

  spec.files = Dir[
    "{app,config,db,lib,public}/**/*",
    "LICENSE",
    "Rakefile",
    "README.md",
    "VERSION"
  ]

  # 1.x carries two critical code-execution advisories. 2.x moved its
  # processor backends out of the gem, and AttachAvatarService supports both,
  # with :vips the default — so they are declared here rather than left for the
  # host to discover as a silent "optimization failed, using original".
  spec.add_dependency "image_processing", "~> 2.0"
  spec.add_dependency "mini_magick", ">= 4.9.5", "< 7"
  spec.add_dependency "ruby-vips", ">= 2.0.17", "< 3"
  spec.add_dependency "importmap-rails"
  spec.add_dependency "omniauth"
  spec.add_dependency "omniauth-rails_csrf_protection"
  spec.add_dependency "propshaft"
  spec.add_dependency "rails", ">= 7.0"
  spec.add_dependency "stimulus-rails"
  spec.add_dependency "turbo-rails"

  # ViewComponent support for modern component architecture
  spec.add_dependency "view_component", "~> 4.0"
  spec.add_dependency "tailwind_merge", "~> 1.3"

  # File format parsing
  spec.add_dependency "csv"
  spec.add_dependency "xsv", "~> 1.0"

  # Database dependencies
  spec.add_development_dependency "pg"
  spec.add_dependency "webrick"

  # Testing
  spec.add_development_dependency "capybara"
  spec.add_development_dependency "cuprite"
  spec.add_development_dependency "database_cleaner-active_record"
  spec.add_development_dependency "rspec-rails"
  spec.add_development_dependency "rails-controller-testing"
  spec.add_development_dependency "shoulda-matchers"
  spec.add_development_dependency "simplecov"
  spec.add_development_dependency "simplecov-json"
  spec.add_development_dependency "tailwindcss-rails", "~> 4"

  # Linting & Code Quality
  spec.add_development_dependency "standard", "~> 1.43"
  spec.add_development_dependency "brakeman"
  spec.add_development_dependency "bundler-audit"

  # Development Tools
  spec.add_development_dependency "debug"
  spec.add_development_dependency "pry-rails"
end
