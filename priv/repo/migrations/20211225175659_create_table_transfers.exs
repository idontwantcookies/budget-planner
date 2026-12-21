defmodule Budget.Repo.Migrations.CreateTableTransfers do
  use Ecto.Migration

  def change do
    create table(:transfers, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :due_by, :date
      add :completed_at, :date
      add :description, :string

      timestamps()
    end
  end
end
