# Ransack::Mongoid

Mongoid support for [Ransack](https://github.com/activerecord-hackery/ransack).

Ransack 4 only supports ActiveRecord, so this gem loads its Mongoid adapter itself when it's
required.

This gem continues the archived
[activerecord-hackery/ransack-mongoid](https://github.com/activerecord-hackery/ransack-mongoid), and
is maintained by JD Guzman and Nic Boie at
[riverock/ransack-mongoid](https://github.com/riverock/ransack-mongoid). It is also what
[activeadmin-mongoid](https://github.com/activeadmin/activeadmin-mongoid) uses for filtering.

## Requirements

* Ruby 3.1 or greater
* Ransack 4.x
* Mongoid 7.x, 8.x or 9.x
* An application that uses Mongoid only. Requiring this gem replaces parts of Ransack that its
  ActiveRecord support also uses (the search context, conditions, the visitor and the `cont`,
  `start` and `end` predicates), so Ransack searches on ActiveRecord models in the same
  application stop working.

### Older configurations

Version 1.x supports Ransack 4 only. If you need Ransack 1.x–3.x or older versions of Mongoid,
use the archived [activerecord-hackery/ransack-mongoid](https://github.com/activerecord-hackery/ransack-mongoid)
from GitHub:

```ruby
gem 'ransack-mongoid', github: 'activerecord-hackery/ransack-mongoid'
```

The last commit of this repository before 1.0.0 also supports Ransack 2.x and 3.x, with a few
fixes the archived repository doesn't have. activeadmin-mongoid 2.x uses it:

```ruby
gem 'ransack-mongoid', github: 'riverock/ransack-mongoid', ref: 'f83ae55ea67fc0a0bca30158f3e04c49362f4464'
```

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'ransack-mongoid', '~> 1.0'
```

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install ransack-mongoid

## Usage

Search your Mongoid documents the way
[Ransack's documentation](https://github.com/activerecord-hackery/ransack) describes. Searching
through associations is limited, since Mongoid has no joins.

## Development

The specs need a MongoDB server. `MONGODB_HOST` sets its address (default `localhost:27017`), and
`MONGOID_VERSION` picks the Mongoid version (default `8.1`):

    $ MONGOID_VERSION=7.5 bundle install
    $ MONGOID_VERSION=7.5 bundle exec rake

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
