defmodule Ibabbi.ListsTest do
  use Ibabbi.DataCase

  alias Ibabbi.Lists

  describe "lists" do
    alias Ibabbi.Lists.List

    import Ibabbi.AccountsFixtures, only: [user_scope_fixture: 0]
    import Ibabbi.ListsFixtures

    @invalid_attrs %{name: nil}

    test "list_lists/1 returns all scoped lists" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      list = list_fixture(scope)
      other_list = list_fixture(other_scope)
      assert Lists.list_lists(scope) == [list]
      assert Lists.list_lists(other_scope) == [other_list]
    end

    test "get_list!/2 returns the list with given id" do
      scope = user_scope_fixture()
      list = list_fixture(scope)
      other_scope = user_scope_fixture()
      assert Lists.get_list!(scope, list.id) == list
      assert_raise Ecto.NoResultsError, fn -> Lists.get_list!(other_scope, list.id) end
    end

    test "create_list/2 with valid data creates a list" do
      valid_attrs = %{name: "some name"}
      scope = user_scope_fixture()

      assert {:ok, %List{} = list} = Lists.create_list(scope, valid_attrs)
      assert list.name == "some name"
      assert list.user_id == scope.user.id
    end

    test "create_list/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Lists.create_list(scope, @invalid_attrs)
    end

    test "update_list/3 with valid data updates the list" do
      scope = user_scope_fixture()
      list = list_fixture(scope)
      update_attrs = %{name: "some updated name"}

      assert {:ok, %List{} = list} = Lists.update_list(scope, list, update_attrs)
      assert list.name == "some updated name"
    end

    test "update_list/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      list = list_fixture(scope)

      assert_raise MatchError, fn ->
        Lists.update_list(other_scope, list, %{})
      end
    end

    test "update_list/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      list = list_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Lists.update_list(scope, list, @invalid_attrs)
      assert list == Lists.get_list!(scope, list.id)
    end

    test "delete_list/2 deletes the list" do
      scope = user_scope_fixture()
      list = list_fixture(scope)
      assert {:ok, %List{}} = Lists.delete_list(scope, list)
      assert_raise Ecto.NoResultsError, fn -> Lists.get_list!(scope, list.id) end
    end

    test "delete_list/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      list = list_fixture(scope)
      assert_raise MatchError, fn -> Lists.delete_list(other_scope, list) end
    end

    test "change_list/2 returns a list changeset" do
      scope = user_scope_fixture()
      list = list_fixture(scope)
      assert %Ecto.Changeset{} = Lists.change_list(scope, list)
    end
  end

  describe "list_items" do
    alias Ibabbi.Lists.Item

    import Ibabbi.AccountsFixtures, only: [user_scope_fixture: 0]
    import Ibabbi.ListsFixtures

    @invalid_attrs %{name: nil, status: nil, email: nil}

    test "list_list_items/1 returns all scoped list_items" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      item = item_fixture(scope)
      other_item = item_fixture(other_scope)
      assert Lists.list_list_items(scope) == [item]
      assert Lists.list_list_items(other_scope) == [other_item]
    end

    test "get_item!/2 returns the item with given id" do
      scope = user_scope_fixture()
      item = item_fixture(scope)
      other_scope = user_scope_fixture()
      assert Lists.get_item!(scope, item.id) == item
      assert_raise Ecto.NoResultsError, fn -> Lists.get_item!(other_scope, item.id) end
    end

    test "create_item/2 with valid data creates a item" do
      valid_attrs = %{name: "some name", status: "some status", email: "some email"}
      scope = user_scope_fixture()

      assert {:ok, %Item{} = item} = Lists.create_item(scope, valid_attrs)
      assert item.name == "some name"
      assert item.status == "some status"
      assert item.email == "some email"
      assert item.user_id == scope.user.id
    end

    test "create_item/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Lists.create_item(scope, @invalid_attrs)
    end

    test "update_item/3 with valid data updates the item" do
      scope = user_scope_fixture()
      item = item_fixture(scope)
      update_attrs = %{name: "some updated name", status: "some updated status", email: "some updated email"}

      assert {:ok, %Item{} = item} = Lists.update_item(scope, item, update_attrs)
      assert item.name == "some updated name"
      assert item.status == "some updated status"
      assert item.email == "some updated email"
    end

    test "update_item/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      item = item_fixture(scope)

      assert_raise MatchError, fn ->
        Lists.update_item(other_scope, item, %{})
      end
    end

    test "update_item/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      item = item_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Lists.update_item(scope, item, @invalid_attrs)
      assert item == Lists.get_item!(scope, item.id)
    end

    test "delete_item/2 deletes the item" do
      scope = user_scope_fixture()
      item = item_fixture(scope)
      assert {:ok, %Item{}} = Lists.delete_item(scope, item)
      assert_raise Ecto.NoResultsError, fn -> Lists.get_item!(scope, item.id) end
    end

    test "delete_item/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      item = item_fixture(scope)
      assert_raise MatchError, fn -> Lists.delete_item(other_scope, item) end
    end

    test "change_item/2 returns a item changeset" do
      scope = user_scope_fixture()
      item = item_fixture(scope)
      assert %Ecto.Changeset{} = Lists.change_item(scope, item)
    end
  end
end
