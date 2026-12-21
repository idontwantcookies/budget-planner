defmodule Budget.Finance do
  alias Budget.Repo
  alias Budget.Finance.Transfer

  def receive_income(attrs) do
    attrs
    |> Map.put(:from, nil)
    |> create_transfer()
  end

  defp create_transfer(attrs) do
    attrs
    |> Transfer.changeset()
    |> Repo.insert()
  end
end
