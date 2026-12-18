.PHONY: install build test publish unpublish

install:
	bundle install

build:
	bundle exec rake build

test:
	bundle exec rake spec

publish: build
	gem push "pkg/bemi-rails-$$(ruby -Ilib -rbemi/version -e 'print Bemi::VERSION').gem"

unpublish:
	@test -n "$(VERSION)" || (echo "Usage: make unpublish VERSION=x.y.z" && exit 1)
	gem yank bemi-rails --version "$(VERSION)"
