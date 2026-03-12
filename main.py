print("hello world!")

nome = input("Digite seu nome: ")
peso = int(input("Digite seu peso: "))
idade = int(input("qual a sua idade: "))

if peso > 100:
    print(f"carai {nome} tu ta gordao kkj")
elif peso > 70:
    print(f"carai {nome} tu ta de boa kkj")
else:
    print(f"carai {nome} tu ta magrin kkj")
print(f"{nome}")

print ("teste if")

if idade >= 14:
    print(f"voce tem {idade}, ja pode ser jovem aprendiz.")
    print(f"tenha uma boa sorte no emprego e estudo.")
else:
    print(f"voce tem {idade},voce ainda nao pode ser jovem aprendiz.")