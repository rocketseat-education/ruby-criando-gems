# frozen_string_literal: true

require_relative "lib/portnum/version"

Gem::Specification.new do |spec|
  spec.name = "portnum"
  spec.version = Portnum::VERSION
  spec.authors = ["John Doe"]
  spec.email = ["john-doe@example.com"]

  spec.summary = "Aportuguesamento de números"
  spec.description = "Adiciona os métodos par? e impar? na classe Numeric"
  spec.homepage = "https://github.com/rocketseat-education/ruby-criando-gems"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1.0"

  spec.metadata["allowed_push_host"] = "http://localhost:9292" # "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/rocketseat-education/ruby-criando-gems"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ test/ spec/ features/ .git appveyor Gemfile])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Uncomment to register a new dependency of your gem
  # spec.add_dependency "example-gem", "~> 1.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
  spec.signing_key = "/home/taq/.gemcert/gem-private_key.pem"
  spec.cert_chain = ["gem-public_cert.pem"]
end
