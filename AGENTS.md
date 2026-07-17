# Repository Guidelines

## Project Structure

This repository contains the Zed extension for SentinelOne / Dataset PowerQuery. Extension metadata is defined in `extension.toml`. Language configuration and editor queries live under `languages/powerquery/`, including highlighting, indentation, brackets, and injections. The reusable parser grammar belongs in the sibling `tree-sitter-powerquery` repository.

## Development Commands

- `zed: install dev extension` installs this repository as a local Zed extension.
- `zed: open log` opens Zed diagnostics after installing or reloading the extension.
- `cd ../tree-sitter-powerquery && bun run check` validates the grammar before editor testing.

Reinstall the dev extension after changing `extension.toml` or files under `languages/powerquery/`.

## Style and Naming

Use two-space indentation in query files. Keep Tree-sitter capture names aligned with Zed's documented syntax scopes. Prefer node-specific queries over broad wildcard matches. Keep the language name, grammar name, file suffixes, and repository metadata consistent across `extension.toml` and `languages/powerquery/config.toml`.

## Testing

Validate grammar changes in `../tree-sitter-powerquery` first. Then reinstall this repository as a Zed dev extension and inspect representative `.pq`, `.powerquery`, and `.pql` files for highlighting, indentation, bracket matching, and parser errors.

## Commits and Pull Requests

Use short scoped subjects such as `fix(highlights): 修正函数调用高亮`. Pull requests should describe visible editor behavior, list validation steps, and identify the tested grammar revision.

## Integration

Do not add `grammar.js`, generated parser artifacts, corpus tests, or grammar package metadata to this repository. Those files belong in `../tree-sitter-powerquery`. Pin `[grammars.powerquery].rev` to a tested immutable commit before publishing.
