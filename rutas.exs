defmodule Rutas do
  # Módulo para encontrar todas las rutas en un árbol binario que sumen un valor dado.
  #
  # Tipo de recursividad:
  # - Directa: la función `encontrar_rutas/2` se llama a sí misma.
  # - Múltiple (no lineal): en cada nodo se hacen hasta dos llamadas recursivas (hijo izquierdo y derecho).
  # - No de Cola: porque después de la llamada recursiva se usa `Enum.map` y la concatenación (++).

  # Caso base 1:
  # Si el árbol es vacío, no hay rutas posibles → devolver lista vacía.
  def encontrar_rutas(:vacio, _target), do: []

  # Caso base 2:
  # Si el nodo es una hoja ({valor, :vacio, :vacio}),
  # entonces hay ruta válida solo si el valor == target.
  # Ejemplo: encontrar_rutas({5, :vacio, :vacio}, 5) = [[5]]
  def encontrar_rutas({valor, :vacio, :vacio}, target) do
    if valor == target, do: [[valor]], else: []
  end

  # Caso recursivo:
  # Para un nodo con valor y subárbol izquierdo y derecho:
  # 1. Se busca en el hijo izquierdo con target reducido (target - valor).
  # 2. Se busca en el hijo derecho con target reducido.
  # 3. A cada ruta encontrada se le antepone el valor actual.
  # 4. Se concatenan las rutas de ambos lados.
  def encontrar_rutas({valor, izq, der}, target) do
    rutas_izq = encontrar_rutas(izq, target - valor) |> Enum.map(&([valor | &1]))
    rutas_der = encontrar_rutas(der, target - valor) |> Enum.map(&([valor | &1]))
    rutas_izq ++ rutas_der
  end

  # Función principal:
  # Define un árbol binario como tupla {valor, izq, der}.
  # Busca todas las rutas cuya suma sea igual al target.
  def main() do
    arbol = {5,
             {4, {11, :vacio, :vacio}, :vacio},
             {8, {13, :vacio, :vacio}, {4, :vacio, {1, :vacio, :vacio}}}}

    target = 20
    rutas = encontrar_rutas(arbol, target)

    # Imprime las rutas encontradas
    IO.inspect(rutas)
  end
end

# Llamada principal
Rutas.main()
