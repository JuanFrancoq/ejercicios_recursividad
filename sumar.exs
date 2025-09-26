defmodule Sumar do
  # Módulo para sumar únicamente los números pares de una lista.
  #
  # Tipo de recursividad:
  # - Directa → la función `sumar_pares/1` se llama a sí misma.
  # - Lineal → en cada paso solo hay una llamada recursiva.
  # - No de cola → porque después de la llamada recursiva puede haber una suma pendiente.

  # -------------------------------
  # Caso base: lista vacía
  def sumar_pares([]), do: 0

  # Caso recursivo: si el número es par, se suma al resultado de procesar el resto
  def sumar_pares([head | tail]) when rem(head, 2) == 0 do
    head + sumar_pares(tail)
  end

  # Caso recursivo: si el número es impar, se ignora y se sigue con la cola
  def sumar_pares([_head | tail]) do
    sumar_pares(tail)
  end

  # -------------------------------
  # Función principal
  def main() do
    # Lista de ejemplo
    lista = [1, 2, 3, 4, 5, 6]

    # Llamada recursiva para sumar pares
    total = sumar_pares(lista)

    # Mostrar el resultado
    IO.puts("La suma de los números pares es #{total}")
  end
end

# Llamada principal
Sumar.main()
