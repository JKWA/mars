defmodule Impulse do
  alias Funx.Optics.{Iso, Lens}

  def value_lens, do: Lens.key(:value)

  def factor do
    %Rational{
      num: 4_448_221_615_260_5,
      den: 1_000_000_000_000_0
    }
  end

  def lbf_seconds_to_newton_seconds_iso do
    Iso.make(
      fn lbf -> Rational.multiply(lbf, factor()) end,
      fn n -> Rational.divide(n, factor()) end
    )
  end

  def impulse_iso do
    Iso.make(
      fn %LbfSeconds{value: lbf} ->
        %NewtonSeconds{
          value: Iso.view(lbf, lbf_seconds_to_newton_seconds_iso())
        }
      end,
      fn %NewtonSeconds{value: ns} ->
        %LbfSeconds{
          value: Iso.review(ns, lbf_seconds_to_newton_seconds_iso())
        }
      end
    )
  end
end
