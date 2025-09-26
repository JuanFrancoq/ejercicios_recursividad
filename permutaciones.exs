defmodule Permutaciones do
  # Módulo para calcular todas las permutaciones de una lista usando recursividad.
  #
  # Tipo de recursividad implementada:
  # - Directa: la función `permutaciones/1` se llama a sí misma directamente.
  # - Múltiple (o Ramificada): en cada paso se generan varias llamadas recursivas
  #   debido a la combinación en el bucle `for`.
  # - No de Cola: la llamada recursiva no es la última operación,
  #   ya que después de la llamada se realiza un procesamiento adicional
  #   (combinaciones en el `for` y en la función auxiliar).

  # Caso base:
  # La permutación de una lista vacía es una lista que contiene otra lista vacía: [[]].
  def permutaciones([]), do: [[]]

  # Caso recursivo:
  # Se toma el primer elemento (x) y se calcula recursivamente
  # la permutación del resto de la lista (xs).
  # Luego se inserta x en todas las posiciones posibles de cada permutación.
  #
  # Ejemplo:
  # permutaciones([1,2,3])
  # -> insertar 1 en todas las posiciones de permutaciones([2,3])
  def permutaciones([x | xs]) do
    for p <- permutaciones(xs),
        y <- insertar_en_todas_las_posiciones(x, p),
        do: y
  end

  # Función auxiliar:
  # Inserta un elemento en todas las posiciones posibles de una lista.
  defp insertar_en_todas_las_posiciones(x, list), do: insertar_en_todas_las_posiciones(x, list, [])

  # Caso base auxiliar:
  # Cuando la lista está vacía, se devuelve la lista acumulada + el elemento.
  defp insertar_en_todas_las_posiciones(x, [], acc), do: [acc ++ [x]]

  # Caso recursivo auxiliar:
  # Inserta el elemento en la posición actual y continúa recorriendo
  # la lista para generar todas las posiciones posibles.
  #
  # Ejemplo:
  # insertar_en_todas_las_posiciones(1, [2,3], [])
  # -> [[1,2,3], [2,1,3], [2,3,1]]
  defp insertar_en_todas_las_posiciones(x, [h | t], acc) do
    [[acc ++ [x] ++ [h | t]] | insertar_en_todas_las_posiciones(x, t, acc ++ [h])]
  end

  # Función principal:
  # Define una lista, calcula todas sus permutaciones usando recursividad
  # e imprime el resultado.
  def main() do
    lista = [1, 2, 3]
    IO.inspect(permutaciones(lista))
  end
end

# Llamada principal al programa
Permutaciones.main()
