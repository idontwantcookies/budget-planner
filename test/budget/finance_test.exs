defmodule Budget.FinanceTest do
  use Budget.DataCase
  alias Budget.Finance
  alias Budget.Finance.Transfer

  describe "receive_income/1" do
    test "inserts a new transfer with :to_id field set to nil" do
      attrs = params_with_assocs(:receive_income)
      assert {:ok, %Transfer{from_id: nil}} = Finance.receive_income(attrs)
    end
  end
end
