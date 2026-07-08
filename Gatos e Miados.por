programa {
  funcao inicio() {

    //cadastro
    cadeia gatos[10], cargo[10]
    inteiro miados[10]
    inteiro i, qtd = 0, opc

    //pesquisa
    cadeia pesquisa
    logico encontrado

    //estatisticas
    real total = 0, mediamiau = 0
    inteiro maior = 0, menor = 0

    faca{
      escreva("\n= = = Gatos e Miados = = =\n")
      escreva("1. Cadastrar\n")
      escreva("2. Lista\n")
      escreva("3. Pesquisar\n")
      escreva("4. Estatísticas\n")
      escreva("5. Encerrar\n")
      escreva("Digite a opção escolhida: ")
      leia(opc)

      escolha(opc){

        caso 1: // cadastro
          escreva("\nQuantos gatos deseja cadastrar? [máximo 10 gatos] ")
          leia(qtd)

          total = 0

          para(i = 0; i < qtd; i++){
            escreva("\nInforme o nome do gatinho miau: ")
            leia(gatos[i])

            escreva("Qual o cargo desse gato? ")
            leia(cargo[i])

            escreva("Informe a quantidade de miados por dia: ")
            leia(miados[i])

            total = total + miados[i]
          }
        pare

        caso 2: // lista
          escreva("\n= = = Lista dos gatonhos = = =\n")
          se(qtd == 0){
            escreva("Nenhum gato cadastrado ainda.\n")
          }
          para(i = 0; i < qtd; i++){
            escreva("Gato: ", gatos[i], " / Cargo: ", cargo[i], " / Miados ao dia: ", miados[i], "\n")
          }
        pare

        caso 3: // pesquisa
          encontrado = falso
          escreva("Qual gato cadastrado você deseja pesquisar? ")
          leia(pesquisa)

          para(i = 0; i < qtd; i++){
            se(gatos[i] == pesquisa){
              escreva("Gato encontrado na posição ", i, " miaauuumiauuu\n")
              escreva("Cargo: ", cargo[i], " / Miados: ", miados[i], "\n")
              encontrado = verdadeiro
            }
          }

          se(nao encontrado){
            escreva("Gato não encontrado.\n")
          }
        pare

        caso 4: // estatisticas
          se(qtd == 0){
            escreva("Cadastre gatos primeiro!!\n")
          }
          senao{
            // calcular maior e menor aqui dentro
            maior = miados[0]
            menor = miados[0]

            para(i = 1; i < qtd; i++){
              se(miados[i] > maior){
                maior = miados[i]
              }
              se(miados[i] < menor){
                menor = miados[i]
              }
            }

            mediamiau = total / qtd

            escreva("\n= = = Estatísticas = = miau!\n")
            escreva("Quantidade de gatos cadastrados: ", qtd, "\n")
            escreva("Média dos miados diários: ", mediamiau, "\n")
            escreva("Maior quantidade de miados: ", maior, "\n")
            escreva("Menor quantidade de miados: ", menor, "\n")
          }
        pare

        caso 5: // encerrar
          escreva("miau até mais miau!!\n")
        pare

        caso contrario:
          escreva("Opção inválida!!\n")
      }
    } enquanto(opc!= 5)

  }
}