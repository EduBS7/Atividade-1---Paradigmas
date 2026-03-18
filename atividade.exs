defmodule Exercicios do

  # ATIVIDADE 1
  def atividade_1 do
  IO.puts("\n Atividade 1")
    nome = IO.gets("digite o seu nome: ") |> String.trim()

    IO.puts("Olá, #{nome}! Seja bem-vindo(a)!")
  end

  # ATIVIDADE 2
  def atividade_2 do
    IO.puts("\n Atividade 2")
    n1 = IO.gets("Digite o primeiro número: ") |> String.trim() |> String.to_integer()
    n2 = IO.gets("Digite o segundo número: ") |> String.trim() |> String.to_integer()

    IO.puts("soma: #{n1 + n2}")
    IO.puts("subtração: #{n1 - n2}")
    IO.puts("multiplicação: #{n1 * n2}")

    if n2 == 0 do
      IO.puts("divisão: não é possível dividir por zero")
    else
      IO.puts("divisão: #{n1 / n2}")
    end
  end

  # ATIVIDADE 3
  def atividade_3 do
    IO.puts("\n Atividade 3")
    num = IO.gets("digite um número inteiro: ") |> String.trim() |> String.to_integer()
    sinal = cond do
      num > 0 -> "positivo"
      num < 0 -> "negativo"
      true -> "zero"
    end
    paridade = if rem(num, 2) == 0, do: "par", else: "ímpar"

    IO.puts("o número #{num} é #{sinal} e #{paridade}.")
  end

  # ATIVIDADE 4
  def atividade_4 do
  IO.puts("\n Atividade 4")
    num = IO.gets("digite o número para a tabuada: ") |> String.trim() |> String.to_integer()
    limite = IO.gets("até onde vai a tabuada? ") |> String.trim() |> String.to_integer()

    IO.puts("\nTabuada do #{num}:")
    Enum.each(1..limite, fn i ->
      IO.puts("#{num} x #{i} = #{num * i}")
    end)
  end

  # ATIVIDADE 5
  def atividade_5 do
    IO.puts("\n Atividade 5")
    numeros = Enum.map(1..5, fn i ->
      IO.gets("Digite o #{i}º número inteiro: ") |> String.trim() |> String.to_integer()
    end)

    maior = Enum.max(numeros)
    menor = Enum.min(numeros)
    media = Enum.sum(numeros) / length(numeros)
    numeros_ordenados = Enum.sort(numeros)
    mediana = Enum.at(numeros_ordenados, 2)

    IO.puts("\nresultados:")
    IO.puts("maior número: #{maior}")
    IO.puts("menor número: #{menor}")
    IO.puts("média de todos: #{media}")
    IO.puts("mediana: #{mediana}")
  end
  def executar_todos do
    atividade_1()
    atividade_2()
    atividade_3()
    atividade_4()
    atividade_5()
  end
end
Exercicios.executar_todos()
