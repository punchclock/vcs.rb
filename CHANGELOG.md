# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.2.0] - 2026-01-17

### Added
- Rails-style configuration API with `VCSRuby.configure` block (@jaeger401, Claude Sonnet 4.5)
- Per-instance configuration overrides via ContactSheet attr_accessors
- Support for `with_header` flag to control header display (xyxu)
- Support for custom `out_path` for output file location (xyxu)
- Multiline signature handling with automatic text wrapping (xyxu)
- `Font#line_width` method for calculating character width (xyxu)

### Fixed
- ImageMagick fx expression: `fx:image.mean` → `fx:mean` (xyxu)
- Font list parsing handles unknown fields gracefully like 'index'
- ImageMagick montage now includes explicit font specification
- Rails autoloading conflicts with require/require_relative conversion
- `from=` accepts zero as inclusive lower boundary (xyxu)
- `to=` accepts video length as inclusive upper boundary (xyxu)
- Missing `require 'date'` in gemspec (xyxu)
- Configuration file path expansion for `~/.vcs.rb.yml`

### Changed
- Converted internal requires to `require_relative` for Rails compatibility
- Font accessors changed from `attr_reader` to `attr_accessor` (xyxu)
- Configuration `config` changed from `attr_reader` to `attr_accessor` (xyxu)
- Code-based configuration now supersedes YAML configuration
- Refactored header generation into separate `create_header` method (xyxu)

### Contributors
- xyxu (6 bug fixes from https://github.com/xyxu/vcs.rb)
- jaeger401
- Claude Sonnet 4.5

## [1.1.16] - Previous Release

Earlier releases were maintained upstream at https://github.com/FreeApophis/vcs.rb
