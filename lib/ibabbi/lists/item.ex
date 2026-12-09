defmodule Ibabbi.Lists.Item do
  use Ecto.Schema
  import Ecto.Changeset

  schema "list_items" do
    field :name, :string
    field :email, :string
    field :status, Ecto.Enum, values: [:new, :accepted, :extracted], default: :new
    field :list_id, :id
    field :user_id, :id

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(item, attrs, user_scope) do
    item
    |> cast(attrs, [:name, :email, :status, :list_id])
    |> validate_required([:name, :email, :status])
    |> validate_format(:email, ~r/^[^\s]+@[^\s]+$/, message: "Email not valid")
    |> put_change(:user_id, user_scope.user.id)
  end
end
