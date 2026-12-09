defmodule Ibabbi.Lists.List do
  use Ecto.Schema
  import Ecto.Changeset

  schema "lists" do
    field :name, :string
    field :user_id, :id

    has_many :list_items, Ibabbi.Lists.Item
    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(list, attrs, user_scope) do
    list
    |> cast(attrs, [:name])
    |> validate_required([:name])
    |> put_change(:user_id, user_scope.user.id)
  end
end
