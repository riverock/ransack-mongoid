# Changelog

## 1.1.0

* Supports Mongoid 9 (tested on 9.0 and 9.1). The `mongoid` dependency is now >= 7.0, < 10.

## 1.0.0

First release on RubyGems. Supports Ruby 3.1+, Ransack 4.x and Mongoid 7.x/8.x. For Ransack 1.x–3.x,
see "Older configurations" in the README.

* Ransack 4 support. Ransack 4 removed the adapter layer that loaded this gem, so the gem now loads
  its Mongoid adapter when it's required, and re-registers its regex versions of the derived
  predicates (`cont`, `start`, `end` and their negations) over Ransack's SQL `LIKE` versions.
* Searches with `%` in the value no longer raise `NameError` (uninitialized constant `Arel`) on
  Ransack 4.1 and later.
* Conditions on several attributes joined with `and` (for example `name_and_email_cont`) no longer
  raise `NameError` (uninitialized constant `Arel`).
* Requires an application that uses Mongoid only (see the README).
* Declares its `ransack` (>= 4.0, < 5) and `mongoid` (>= 7.0, < 9) dependencies.
