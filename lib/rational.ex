defmodule Rational do
  defstruct [:num, :den]

  def from_integer(n), do: %Rational{num: n, den: 1}

  def add(%Rational{num: n1, den: d1}, %Rational{num: n2, den: d2}) do
    normalize(%Rational{
      num: n1 * d2 + n2 * d1,
      den: d1 * d2
    })
  end

  def subtract(%Rational{num: n1, den: d1}, %Rational{num: n2, den: d2}) do
    normalize(%Rational{
      num: n1 * d2 - n2 * d1,
      den: d1 * d2
    })
  end

  def multiply(%Rational{num: n1, den: d1}, %Rational{num: n2, den: d2}) do
    normalize(%Rational{num: n1 * n2, den: d1 * d2})
  end

  def divide(%Rational{num: n1, den: d1}, %Rational{num: n2, den: d2}) do
    normalize(%Rational{num: n1 * d2, den: d1 * n2})
  end

  def normalize(%Rational{num: n, den: d}) do
    g = Integer.gcd(n, d)

    %Rational{
      num: div(n, g),
      den: div(d, g)
    }
  end

  def to_float(%Rational{num: n, den: d}) do
    n / d
  end
end
