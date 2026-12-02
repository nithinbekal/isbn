defmodule ISBNTest do
  use ExUnit.Case
  doctest ISBN

  test "valid?/1 returns false if input is not string" do
    refute ISBN.valid?(123)
  end

  test "valid?/1 returns false if length is not 10 or 13" do
    refute ISBN.valid?("345678")
    refute ISBN.valid?("12-3456-78")
    refute ISBN.valid?("12-3456-789-01")
  end

  test "valid?/1 returns true for valid ISBN 10" do
    assert ISBN.valid?("076243631X") == true
    assert ISBN.valid?("076243631x") == true
    assert ISBN.valid?("0-306-40615-2") == true
    assert ISBN.valid?("0-590-76484-5") == true
  end

  test "valid?/1 rejects invalid 10 digit codes" do
    refute ISBN.valid?("99999-999-9-X")
    refute ISBN.valid?("0-590-76484-0")
  end

  test "valid?/1 accepts valid ISBN 13 codes" do
    assert ISBN.valid?("978-0-306-40615-7")
    assert ISBN.valid?("9781531019730")
  end

  test "convert_10_to_13/1 converts valid isbns" do
    assert "9781617292019" == ISBN.convert_10_to_13("161729201X")
    assert "9781937785581" == ISBN.convert_10_to_13("1937785580")
    assert "9780448060040" == ISBN.convert_10_to_13("0-448-06004-3")
  end

  test "convert_10_to_13/1 fails for invalid isbn" do
    assert {:error, :invalid_isbn} == ISBN.convert_10_to_13("123")
  end

  test "convert_13_to_10/1 accepts hyphenated ISBNs with a 978 prefix" do
    assert "0306406152" == ISBN.convert_13_to_10("978-0-306-40615-7")
  end

  test "convert_13_to_10/1 rejects codes without a 978 prefix" do
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10("9791617292018")
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10("4006381333931")
  end

  test "convert_13_to_10/1 rejects malformed input" do
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10(nil)
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10("9780306A06157")
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10("978030640615")
  end

  test "convert_13_to_10/1 rejects an invalid checksum" do
    assert {:error, :invalid_isbn} == ISBN.convert_13_to_10("9780306406158")
  end
end
