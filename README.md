# Caminhadas x Calorias 🚶‍♂️🔥

Sistema desenvolvido para auxiliar no registro e acompanhamento de caminhadas. A aplicação permite cadastrar caminhadas, informando os locais de partida e chegada, a distância percorrida e o peso atual, possibilitando acompanhar o histórico e estimar o gasto calórico de cada caminhada.

## Sobre a aplicação

O projeto **Caminhadas x Calorias** foi desenvolvido para o **Desafio Mobile e Web**, contando com uma aplicação Mobile e uma aplicação Web.

A proposta é facilitar o controle das caminhadas realizadas pelo usuário através de registros organizados em um histórico.

A partir da distância percorrida e do peso informado, o sistema realiza uma estimativa do gasto calórico utilizando a relação de **0,7 calorias por quilograma corporal e por quilômetro percorrido**.

## Cálculo do gasto calórico

O gasto calórico estimado é calculado utilizando o peso atual do usuário e a distância percorrida durante a caminhada.

    Calorias = 0,7 × peso × distância

Por exemplo, considerando uma pessoa com 70 kg que realizou uma caminhada de 5 km:

    Calorias = 0,7 × 70 × 5
    Calorias = 245 kcal

O resultado representa uma estimativa do gasto calórico da caminhada.

## Demonstração

### Aplicação Mobile

![Tela 1 Mobile](assets/mobile1.png)

![Tela 2 Mobile](assets/mobile2.png)

### Aplicação Web

![Tela 1 Web](assets/web1.png)

![Tela 2 Web](assets/web2.png)

## Recursos disponíveis

* Cadastro de caminhadas
* Registro da data da caminhada
* Registro do local de partida
* Registro do local de chegada
* Registro da distância percorrida
* Registro do peso atual
* Cálculo estimado do gasto calórico
* Visualização do histórico de caminhadas
* Alteração dos registros cadastrados
* Exclusão de caminhadas
* Salvamento dos dados localmente
* Gráfico comparativo das caminhadas
* Alternância entre tema claro e escuro
* Interface responsiva na versão Web

## Estrutura dos dados

Cada caminhada registrada pelo sistema possui as seguintes informações:

| Campo | Tipo | Utilização |
| ----- | ---- | ---------- |
| `data` | String | Armazena a data da caminhada |
| `partida` | String | Armazena o local de início da caminhada |
| `chegada` | String | Armazena o local de término da caminhada |
| `distancia_em_km` | double | Representa a distância percorrida em quilômetros |
| `peso_atual_kg` | double | Armazena o peso atual utilizado no cálculo das calorias |

## Desenvolvimento Mobile

O aplicativo para dispositivos móveis foi desenvolvido utilizando **Flutter** e **Dart**.

### Tecnologias

* Flutter
* Dart
* Shared Preferences

### Armazenamento

Os dados do aplicativo são persistidos localmente no próprio dispositivo através do `shared_preferences`.

Essa abordagem permite armazenar e recuperar o histórico de caminhadas sem depender de um banco de dados externo.

### Organização dos arquivos

    lib/
    ├── main.dart
    └── ui/
        ├── splash.dart
        ├── home.dart
        └── modal_caminhada.dart

## Desenvolvimento Web

A versão Web foi desenvolvida utilizando tecnologias básicas de desenvolvimento front-end, com uma interface responsiva para permitir o acesso em diferentes tamanhos de tela.

### Tecnologias

* HTML
* CSS
* JavaScript
* LocalStorage

### Organização dos arquivos

    caminhadas-web/
    ├── css/
    │   ├── style.css
    │   └── home.css
    ├── html/
    │   ├── index.html
    │   └── home.html
    └── js/
        ├── script.js
        └── home.js

## Persistência na versão Web

Os registros realizados pelo usuário são armazenados através do `localStorage`.

Os dados ficam vinculados ao navegador utilizado, permitindo que o histórico de caminhadas continue disponível mesmo após fechar a página.

## Visualização das caminhadas

A aplicação apresenta uma lista contendo as caminhadas registradas pelo usuário.

Cada registro apresenta informações relacionadas à caminhada, como:

* Data
* Local de partida
* Local de chegada
* Distância percorrida
* Peso atual
* Gasto calórico estimado

Também é possível excluir registros através do botão de lixeira e alterar os dados de uma caminhada ao selecionar um item da lista.

## Gráfico comparativo

A versão Web disponibiliza um gráfico comparativo das caminhadas abaixo da lista de registros.

A representação gráfica permite comparar visualmente as caminhadas realizadas, facilitando a visualização das distâncias percorridas e dos dados registrados ao longo do histórico.

## Requisitos funcionais

| Código | Descrição | Criticidade |
| ------ | --------- | ----------- |
| RF001 | O aplicativo deve possuir uma tela Splash com um ícone, botão para trocar para o tema escuro e botão para entrar. | Importante |
| RF002 | A tela Home deve apresentar uma lista de registros de caminhadas, botão "+" para adicionar e uma lixeira em cada item para excluir o registro. | Essencial |
| RF003 | O aplicativo deve armazenar os registros localmente no celular. | Essencial |
| RF004 | Ao clicar em um item da lista, o sistema deve abrir um modal para permitir a alteração dos dados. | Desejável |

## Como utilizar a versão Web

1. Faça o download ou clone o projeto.
2. Abra a pasta no **Visual Studio Code**.
3. Localize a pasta `html/`.
4. Abra o arquivo `index.html`.
5. Inicie o projeto utilizando um servidor local, como o **Live Server**.

## Como executar a versão Mobile

1. Abra o projeto Flutter no **Visual Studio Code** ou **Android Studio**.
2. Certifique-se de que o Flutter esteja instalado.
3. Instale os pacotes necessários:

    flutter pub get

4. Inicie o aplicativo:

    flutter run

## Objetivo do projeto

O projeto busca oferecer uma forma prática de registrar, consultar e acompanhar as caminhadas realizadas pelo usuário.

Através das informações cadastradas, o usuário consegue consultar o histórico, verificar a distância percorrida, visualizar uma estimativa do gasto calórico e comparar os registros através de um gráfico.

## Autor

**Mathias Domingos Pereira** 👨🏽‍💻

**Caminhadas x Calorias — Uma forma simples de registrar suas caminhadas e acompanhar seu desempenho.** 🚶‍♂️🔥