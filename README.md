Easygard Mobile Amtgard
=======

This is a Web application optimized for Mobile that allows easy access to Amtgard V8 Rules, Spells, Classes, Abilities, etc.

This site is hosted at [Easygard.ca Mobile Amtgard](https://www.easygard.ca "Easygard Mobile Amtgard").

Information and most of the textual content is derived from the Amtgard Rules of Play V8.

The mobile implementation is done by [Lord Kismet](http://ork.amtgard.com/orkui/?Route=Player/index/43232) of the [Felfrost Duchy in Ottawa](http://felfrost.ca) with help from <a href="https://ork.amtgard.com/orkui/?Route=Player/index/171316">The Wizard of Hats</a>.



Running locally
---------------

The Gemfile pins Ruby 3.3.8 and an `openssl` gem for Heroku. On a Mac with
only Apple's Ruby 2.6, install Ruby 3.3 from Homebrew and run against a local
copy of the Gemfile that drops those two lines (Ruby 3.3 has its own openssl;
the pinned gem does not build against Homebrew's OpenSSL 4). `Gemfile.local`
and its lock are git-ignored.

```sh
brew install ruby@3.3
export PATH=/opt/homebrew/opt/ruby@3.3/bin:/opt/homebrew/lib/ruby/gems/3.3.0/bin:$PATH
gem install bundler -v 2.5.23 --no-document
grep -v '^ruby \|^gem "openssl"' Gemfile > Gemfile.local
BUNDLE_GEMFILE=Gemfile.local bundle install
BUNDLE_GEMFILE=Gemfile.local bundle exec rackup -p 4568 -o 127.0.0.1
```

Then open http://127.0.0.1:4568/ . Port 4567 is taken by Docker Desktop on
this Mac, hence 4568. Deploying is a push to GitHub: Heroku builds `master`
from there automatically (see `stuff.txt`); check https://www.easygard.ca/
afterwards.

The monster book (`/monsters/`) comes from `monsters.json`, and the
rulebook's Magic Items chapter (`/magicitems/`) from `magic-items.json`, both
generated in the mORK repo: `python3 ruleset/scripts/export_easygard_monsters.py
ruleset/<ROP> ruleset/dua/<version> <this checkout>/monsters.json`. The same
run rewrites the per-monster block between `// monsters:begin` and
`// monsters:end` in `public/service-worker.js`, so every card is precached
for offline use; bump `CACHE_VERSION` there after any data change so
clients refresh.
