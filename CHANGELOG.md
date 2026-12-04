# Changelog

## [2.1.1](https://github.com/absinthe-graphql/dataloader/compare/v2.1.0...v2.1.1) (2026-12-04)


### Bug Fixes

* Remove unused require Logger ([#187](https://github.com/absinthe-graphql/dataloader/issues/187)) ([be2d1b5](https://github.com/absinthe-graphql/dataloader/commit/be2d1b5cdb696d692da52a11ef24337687322970))

## [2.1.0](https://github.com/absinthe-graphql/dataloader/compare/v2.0.2...v2.1.0) (2026-11-30)


### Features

* require Elixir 1.17 or later (drops support for Elixir 1.12 through 1.16) ([2b3c509](https://github.com/absinthe-graphql/dataloader/commit/2b3c50956deaf042e6a2800fae4378d64bb618b7))


### Bug Fixes

* raise when primary keys in Ecto structs are nil ([#177](https://github.com/absinthe-graphql/dataloader/issues/177)) ([2b3c509](https://github.com/absinthe-graphql/dataloader/commit/2b3c50956deaf042e6a2800fae4378d64bb618b7))

## v2.0.2 2024-12-19

- Bug Fix: Generate an id for schemas without a primary key ([#173](https://github.com/absinthe-graphql/dataloader/pull/173))
- Bug Fix: Fix custom `distinct` handling in laterals ([#174](https://github.com/absinthe-graphql/dataloader/pull/174))

## v2.0.1 2024-09-04

- Bug Fix: Revert undesirable lateral ([#171](https://github.com/absinthe-graphql/dataloader/pull/171))
- Improvement: Relax otel process propagator vsn ([#167](https://github.com/absinthe-graphql/dataloader/pull/167)

## v2.0.0 2023-07-24

- Breaking Feature: Automatically handle sync vs async for the ecto dataloader source ([#146](https://github.com/absinthe-graphql/dataloader/pull/146)). Other dataloader source implementations need to add an `async?` function to comply with the protocol. NOTE: This only impacts you if  you have a custom dataloader source. If you use the built in Ecto or KV sources then there is nothing you need to do.
- Improvement: KV source no longer double wraps results in `{:ok, {:ok, value}} tuples` when you return an OK tuple while using the tuple policy ([#145](https://github.com/absinthe-graphql/dataloader/pull/145))

## v1

For v1 changes see https://github.com/absinthe-graphql/dataloader/blob/v1/CHANGELOG.md
