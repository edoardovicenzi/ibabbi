defmodule Ibabbi.Repo.Migrations.CreateListItems do
  use Ecto.Migration

  def change do
    create table(:list_items) do
      add :name, :string
      add :email, :string
      add :status, :string
      add :list_id, references(:lists, on_delete: :nothing)
      add :user_id, references(:users, on_delete: :delete_all)

      timestamps(type: :utc_datetime)
    end

    create index(:list_items, [:user_id])

    create index(:list_items, [:list_id])
  end
end
