defmodule Matriz do
  # Módulo para sumar todos los elementos de una matriz (lista de listas).
  #
  # Tipo de recursividad:
  # - sumar_fila/1 → recursividad directa, lineal, no de cola.
  # - sumar_matriz/1 → recursividad directa, lineal, no de cola.
  #
  # Ambas funciones no son de cola porque después de la llamada recursiva
  # hay una operación pendiente (+).

  # -------------------------------
  # Función para sumar los elementos de una fila
  # Caso base: lista vacía → suma = 0
  def sumar_fila([]), do: 0

  # Caso recursivo: sumar el primer elemento y continuar con la cola
  def sumar_fila([head | tail]), do: head + sumar_fila(tail)

  # -------------------------------
  # Función para sumar toda la matriz
  # Caso base: matriz vacía → suma = 0
  def sumar_matriz([]), do: 0

  # Caso recursivo:
  # Suma la primera fila (usando sumar_fila) y luego sigue con el resto
  def sumar_matriz([fila | resto]) do
    sumar_fila(fila) + sumar_matriz(resto)
  end

  # -------------------------------
  # Función principal
  def main() do
    # Definición de la matriz (lista de listas)
    matriz = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9]
    ]

    # Llamada a la función recursiva
    total = sumar_matriz(matriz)

    # Mostrar el resultado
    IO.puts("La suma de todos los elementos de la matriz es #{total}")
  end
end

# Llamada principal
Matriz.main()
