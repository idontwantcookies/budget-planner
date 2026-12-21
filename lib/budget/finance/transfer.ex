defmodule Budget.Finance.Transfer do
  use Ecto.Schema
  import Ecto.Changeset
  alias Ecto.Changeset
  alias Budget.Finance.Account

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  @required_fields [:description]
  @fields [:due_by, :completed_at, :from_id, :to_id | @required_fields]

  schema "transfers" do
    field :due_by, :date
    field :completed_at, :date
    field :description, :string

    belongs_to :from, Account
    belongs_to :to, Account
    # has_many :items, Finance.Item

    timestamps()
  end

  def changeset(transfer \\ %__MODULE__{}, attrs) do
    transfer
    |> cast(attrs, @fields)
    |> validate_required(@required_fields)
  end
end
