defmodule Ibabbi.Lists do
  @moduledoc """
  The Lists context.
  """

  import Ecto.Query, warn: false
  alias Ibabbi.Repo

  alias Ibabbi.Lists.List
  alias Ibabbi.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any list changes.

  The broadcasted messages match the pattern:

    * {:created, %List{}}
    * {:updated, %List{}}
    * {:deleted, %List{}}

  """
  def subscribe_lists(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(Ibabbi.PubSub, "user:#{key}:lists")
  end

  defp broadcast_list(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(Ibabbi.PubSub, "user:#{key}:lists", message)
  end

  @doc """
  Returns the list of lists.

  ## Examples

      iex> list_lists(scope)
      [%List{}, ...]

  """
  def list_lists(%Scope{} = scope) do
    Repo.all_by(List, user_id: scope.user.id)
  end

  @doc """
  Gets a single list.

  Raises `Ecto.NoResultsError` if the List does not exist.

  ## Examples

      iex> get_list!(scope, 123)
      %List{}

      iex> get_list!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_list!(%Scope{} = scope, id) do
    Repo.get_by!(List, id: id, user_id: scope.user.id)
  end

  def get_list_with_items!(scope, id) do
    scope |> get_list!(id) |> Repo.preload(:list_items)
  end

  @doc """
  Creates a list.

  ## Examples

      iex> create_list(scope, %{field: value})
      {:ok, %List{}}

      iex> create_list(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_list(%Scope{} = scope, attrs) do
    with {:ok, list = %List{}} <-
           %List{}
           |> List.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_list(scope, {:created, list})
      {:ok, list}
    end
  end

  @doc """
  Updates a list.

  ## Examples

      iex> update_list(scope, list, %{field: new_value})
      {:ok, %List{}}

      iex> update_list(scope, list, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_list(%Scope{} = scope, %List{} = list, attrs) do
    true = list.user_id == scope.user.id

    with {:ok, list = %List{}} <-
           list
           |> List.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_list(scope, {:updated, list})
      {:ok, list}
    end
  end

  @doc """
  Deletes a list.

  ## Examples

      iex> delete_list(scope, list)
      {:ok, %List{}}

      iex> delete_list(scope, list)
      {:error, %Ecto.Changeset{}}

  """
  def delete_list(%Scope{} = scope, %List{} = list) do
    true = list.user_id == scope.user.id

    with {:ok, list = %List{}} <-
           Repo.delete(list) do
      broadcast_list(scope, {:deleted, list})
      {:ok, list}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking list changes.

  ## Examples

      iex> change_list(scope, list)
      %Ecto.Changeset{data: %List{}}

  """
  def change_list(%Scope{} = scope, %List{} = list, attrs \\ %{}) do
    true = list.user_id == scope.user.id

    List.changeset(list, attrs, scope)
  end

  alias Ibabbi.Lists.Item
  alias Ibabbi.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any item changes.

  The broadcasted messages match the pattern:

    * {:created, %Item{}}
    * {:updated, %Item{}}
    * {:deleted, %Item{}}

  """
  def subscribe_list_items(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(Ibabbi.PubSub, "user:#{key}:list_items")
  end

  defp broadcast_item(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(Ibabbi.PubSub, "user:#{key}:list_items", message)
  end

  @doc """
  Returns the list of list_items.

  ## Examples

      iex> list_list_items(scope)
      [%Item{}, ...]

  """
  def list_list_items(%Scope{} = scope) do
    Repo.all_by(Item, user_id: scope.user.id)
  end

  @doc """
  Gets a single item.

  Raises `Ecto.NoResultsError` if the Item does not exist.

  ## Examples

      iex> get_item!(scope, 123)
      %Item{}

      iex> get_item!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_item!(%Scope{} = scope, id) do
    Repo.get_by!(Item, id: id, user_id: scope.user.id)
  end

  @doc """
  Creates a item.

  ## Examples

      iex> create_item(scope, %{field: value})
      {:ok, %Item{}}

      iex> create_item(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_item(%Scope{} = scope, attrs) do
    with {:ok, item = %Item{}} <-
           %Item{}
           |> Item.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_item(scope, {:created, item})
      {:ok, item}
    end
  end

  @doc """
  Updates a item.

  ## Examples

      iex> update_item(scope, item, %{field: new_value})
      {:ok, %Item{}}

      iex> update_item(scope, item, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_item(%Scope{} = scope, %Item{} = item, attrs) do
    true = item.user_id == scope.user.id

    with {:ok, item = %Item{}} <-
           item
           |> Item.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_item(scope, {:updated, item})
      {:ok, item}
    end
  end

  @doc """
  Deletes a item.

  ## Examples

      iex> delete_item(scope, item)
      {:ok, %Item{}}

      iex> delete_item(scope, item)
      {:error, %Ecto.Changeset{}}

  """
  def delete_item(%Scope{} = scope, %Item{} = item) do
    true = item.user_id == scope.user.id

    with {:ok, item = %Item{}} <-
           Repo.delete(item) do
      broadcast_item(scope, {:deleted, item})
      {:ok, item}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking item changes.

  ## Examples

      iex> change_item(scope, item)
      %Ecto.Changeset{data: %Item{}}

  """
  def change_item(%Scope{} = scope, %Item{} = item, attrs \\ %{}) do
    true = item.user_id == scope.user.id

    Item.changeset(item, attrs, scope)
  end
end
