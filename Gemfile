# frozen_string_literal: true

source "https://rubygems.org"

# Specify your gem's dependencies in marc.gemspec
gemspec

# TEMP: pin lutaml to main for Ruby 4.1.0 on darwin. The released 0.12.47
# ships a prebuilt darwin 4.1 native extension that crashes when the KV plan
# lane first registers: dyld "missing symbol called" on 4.1.0-preview2 (the
# impl_rstring_len / impl_rarray_len / impl_rtypeddata_* helpers are not
# exported by Ruby 4.1) and a segmentation fault on 4.1.0 final — see
# lutaml/lutaml#1944. Lutaml main withholds the 4.1 platform leg
# (lutaml/lutaml#1937), so this resolves to a source build. Linux is
# unaffected (the 4.1 ubuntu leg is green without this). Return to the
# released pin with the next lutaml release that carries the fix.
# Only Ruby >= 4.1 takes the pin: the legacy Ruby 3.2 leg keeps the released
# gem (lutaml main does not resolve there).
if Gem::Version.new(RUBY_VERSION) >= Gem::Version.new("4.1")
  gem "lutaml", git: "https://github.com/lutaml/lutaml.git", ref: "569a6e18db93d47a48b4fb07c8e53745686875ef"
end

gem "rake", "~> 13.0"

gem "rspec", "~> 3.0"

gem "rubocop", "~> 1.21"
