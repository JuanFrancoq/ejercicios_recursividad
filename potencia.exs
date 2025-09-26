defmodule Potencia do
  # Módulo para calcular la potencia de un número usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `calcular/2` se llama a sí misma directamente.
  # - Lineal: en cada paso solo se hace una llamada recursiva.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que primero se multiplica `base * calcular(base, exp - 1)`.

  # Caso base:
  # Todo número elevado a 0 es 1.
  def calcular(_base, 0), do: 1

  # Caso recursivo:
  # Multiplica la base por el resultado de calcular la potencia
  # con exponente decrementado en 1.
  #
  # Ejemplo:
  # calcular(2,3) = 2 * calcular(2,2)
  # calcular(2,2) = 2 * calcular(2,1)
  # calcular(2,1) = 2 * calcular(2,0)
  # calcular(2,0) = 1
  # Resultado = 2 * 2 * 2 * 1 = 8
  def calcular(base, exp) when exp > 0 do
    base * calcular(base, exp - 1)
  end

  # Función principal:
  # Pide la base y el exponente al usuario,
  # calcula la potencia usando recursividad e imprime el resultado.
  def main() do
    base = IO.gets("Ingrese la base: ")
           |> String.trim()
           |> String.to_integer()

    exp = IO.gets("Ingrese el exponente: ")
          |> String.trim()
          |> String.to_integer()

    resultado = calcular(base, exp)
    IO.puts("#{base} elevado a #{exp} es #{resultado}")
  end
end

# Llamada principal al programa
Potencia.main()
