defmodule Ibabbi.ListsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Ibabbi.Lists` context.
  """

  @doc """
  Generate a list.
  """
  def list_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        name: "some name"
      })

    {:ok, list} = Ibabbi.Lists.create_list(scope, attrs)
    list
  end

  @doc """
  Generate a item.
  """
  def item_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        email: "some email",
        name: "some name",
        status: "some status"
      })

    {:ok, item} = Ibabbi.Lists.create_item(scope, attrs)
    item
  end
end
