defmodule Dataloader.FailedSource do
  @moduledoc """
  Takes the place of a source whose `run/1` failed, for example because it
  exceeded the dataloader timeout or raised.

  It keeps the source registered under its name, so `Dataloader.get/4` and
  `Dataloader.get_many/4` return or raise the failure per the `get_policy`.
  A failed source is not run again: its batches would only fail again and
  delay the rest of the load.
  """

  defstruct [:reason]

  @type t :: %__MODULE__{reason: term}

  defimpl Dataloader.Source do
    def load(source, _batch_key, _item_key), do: source

    def run(source), do: source

    def fetch(source, _batch_key, _item_key), do: {:error, source.reason}

    def pending_batches?(_source), do: false

    def put(source, _batch_key, _item_key, _item), do: source

    def timeout(_source), do: nil

    def async?(_source), do: false
  end
end
