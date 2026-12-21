defmodule Budget.Repo.Migrations.AddTableAccounts do
  use Ecto.Migration

  def change do
    create table(:accounts, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :name, :string

      timestamps()
    end

    alter table(:transfers) do
      add :from_id, references(:accounts, type: :binary_id)
      add :to_id, references(:accounts, type: :binary_id)
    end
  end
end
