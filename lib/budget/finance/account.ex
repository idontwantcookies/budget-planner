defmodule Budget.Finance.Account do
  use Ecto.Schema
  import Ecto.Changeset
  alias Budget.Finance.Transfer

  @primary_key {:id, :binary_id, autogenerate: true}
  @foreign_key_type :binary_id
  @required_fields :name
  @fields @required_fields

  schema "accounts" do
    field :name, :string

    has_many :incomes, Transfer, foreign_key: :to_id
    has_many :outgoings, Transfer, foreign_key: :from_id

    timestamps()
  end

  def changeset(account \\ %__MODULE__{}, attrs) do
    account
    |> cast(attrs, @fields)
    |> validate_required(@required_fields)
  end
end
