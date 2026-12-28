# 🚀 SGP — Sistema de Gestão de Projetos

[Java](https://img.shields.io/badge/Java-17-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)

[Spring Boot](https://img.shields.io/badge/Spring_Boot-3.5.16-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)

[MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

[Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)

[Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)

[JWT](https://img.shields.io/badge/JWT-000000?style=for-the-badge&logo=jsonwebtokens&logoColor=white)

[Swagger](https://img.shields.io/badge/Swagger-85EA2D?style=for-the-badge&logo=swagger&logoColor=black)

## 📌 Sobre o projeto

O SGP (Sistema de Gestão de Projetos) é uma API REST desenvolvida
com Java e Spring Boot para gerenciamento de usuários, projetos
e tarefas.

O projeto utiliza arquitetura em camadas, banco de dados
relacional MySQL, autenticação JWT, validação de dados,
tratamento global de exceções e documentação interativa
através do Swagger.

Este repositório contém o back-end da aplicação.

## 🎯 Objetivos

- Aplicar os conceitos de Programação Orientada a Objetos.
- Desenvolver uma API REST com Spring Boot.
- Implementar autenticação utilizando JWT.
- Trabalhar com persistência de dados utilizando JPA e Hibernate.
- Organizar a aplicação utilizando arquitetura em camadas.
- Implementar testes automatizados.
- Utilizar Docker para containerização da aplicação.
- Aplicar boas práticas de desenvolvimento e versionamento.

## ⚙️ Funcionalidades

### Usuários

- Cadastro de usuários.
- Autenticação e login.
- Consulta, atualização e exclusão de usuários.
- Gerenciamento de status.
- Validação de e-mail e CPF duplicados.
- Armazenamento seguro de senhas utilizando hash BCrypt.

### Projetos

- Cadastro de projetos.
- Consulta, atualização e exclusão de projetos.
- Associação de um usuário responsável.
- Gerenciamento de status.
- Listagem de tarefas vinculadas ao projeto.

### Tarefas

- Cadastro de tarefas.
- Consulta, atualização e exclusão de tarefas.
- Associação de tarefas a projetos.
- Gerenciamento de prioridades e status.

### Autenticação

- Access Token.
- Refresh Token.
- Autenticação stateless.
- Proteção de endpoints com Spring Security.
- Consulta dos dados do usuário autenticado.

## 🛠️ Tecnologias utilizadas

| Tecnologia | Finalidade |
| --- | --- |
| Java 17 | Linguagem de programação |
| Spring Boot 3.5.16 | Framework back-end |
| Spring Web | Desenvolvimento da API REST |
| Spring Data JPA | Persistência de dados |
| Hibernate | Mapeamento objeto-relacional |
| Spring Security | Autenticação e segurança |
| JWT | Autenticação baseada em tokens |
| MySQL 8 | Banco de dados relacional |
| Flyway | Versionamento do banco de dados |
| Lombok | Redução de código repetitivo |
| Bean Validation | Validação de dados |
| Swagger / OpenAPI | Documentação da API |
| Maven | Gerenciamento de dependências |
| JUnit 5 | Testes automatizados |
| MockMvc | Testes de endpoints |
| H2 | Banco de dados em memória para testes |
| Docker | Containerização |
| Docker Compose | Gerenciamento dos containers |
| Git e GitHub | Controle de versão |

## 🏗️ Arquitetura da aplicação

A aplicação utiliza arquitetura em camadas, separando
as responsabilidades de cada componente.

```mermaid
flowchart TD
    A[Cliente / Front-end React] --> B[Spring Security]
    B --> C[Controller]
    C --> D[Service]
    D --> E[Repository]
    E --> F[(MySQL)]
```

| Camada | Responsabilidade |
| --- | --- |
| Controller | Receber requisições HTTP e retornar respostas |
| Service | Implementar as regras de negócio |
| Repository | Realizar operações no banco de dados |
| Model | Representar as entidades do domínio |
| DTO | Transferir dados entre as camadas |
| Security | Autenticação e proteção de endpoints |
| Exception | Tratamento centralizado de exceções |
| Config | Configurações da aplicação |

## 📂 Estrutura do projeto

```
sgp-spring-api/
├── src/
│   ├── main/
│   │   ├── java/com/projetofullstack/api/
│   │   │   ├── config/
│   │   │   ├── controller/
│   │   │   ├── dto/
│   │   │   │   ├── request/
│   │   │   │   └── response/
│   │   │   ├── exception/
│   │   │   ├── model/
│   │   │   │   └── enums/
│   │   │   ├── repository/
│   │   │   ├── security/
│   │   │   ├── service/
│   │   │   └── ProjetoApiApplication.java
│   │   └── resources/
│   │       ├── db/migration/
│   │       │   └── V1__criacao_inicial.sql
│   │       └── application.yml
│   └── test/
│       ├── java/
│       └── resources/
│           └── application-test.yml
├── .dockerignore
├── .env.example
├── .gitignore
├── Dockerfile
├── docker-compose.yml
├── pom.xml
└── README.md
```

## 🗄️ Modelo de domínio

```mermaid
erDiagram
    USUARIO ||--o{ PROJETO : responsavel
    PROJETO ||--o{ TAREFA : possui
```

- Um usuário pode ser responsável por vários projetos.
- Um projeto pode possuir várias tarefas.
- Cada tarefa pertence a um projeto.

### Enumerações

| Enum | Valores |
| --- | --- |
| StatusUsuario | ATIVO, INATIVO, BLOQUEADO |
| StatusProjeto | ATIVO, CONCLUIDO, CANCELADO |
| StatusTarefa | PENDENTE, FAZENDO, CONCLUIDA |
| Prioridade | BAIXA, MEDIA, ALTA |

## 📋 Pré-requisitos

Para execução local:

- Java JDK 17 ou superior.
- Maven 3.8 ou superior.
- MySQL 8.
- Git.

Para execução utilizando containers:

- Docker.
- Docker Compose.

## 🚀 Executando a aplicação localmente

### Clonar o repositório

```bash
git clone https://github.com/WillamsRamos/sgp-spring-api.git
cd sgp-spring-api
```

### 1. Criar o banco de dados

```sql
CREATE DATABASE IF NOT EXISTS projeto_fullstack_db;
```

### 2. Configurar as variáveis de ambiente

Utilize o arquivo `.env.example` como referência.

Configure um usuário MySQL existente, sua senha e uma
chave JWT forte nas variáveis de ambiente.

No Git Bash:

```bash
export DB_USER=root

read -rsp "Senha do MySQL: " DB_PASSWORD
echo
export DB_PASSWORD

export JWT_SECRET_KEY="$(openssl rand -base64 64)"
```

A chave gerada é válida para a sessão atual do terminal.
Alterar essa chave invalida os tokens emitidos anteriormente.

### 3. Executar a aplicação

```bash
mvn spring-boot:run
```

A API estará disponível em:

[http://localhost:8000](http://localhost:8000/)

### 4. Gerar o arquivo JAR

```bash
mvn clean package
```

Executar o artefato:

```bash
java -jar target/sgp-spring-api.jar
```

## 🐳 Executando com Docker

Copie o arquivo de exemplo:

```bash
cp -n .env.example .env
```

Edite o arquivo `.env` e configure senhas reais e uma
chave JWT forte. Utilize um usuário diferente de root,
como `sgp_user`.

Validar a configuração:

```bash
docker compose config --quiet
```

Construir e iniciar os containers:

```bash
docker compose up --build -d
```

Visualizar os containers:

```bash
docker compose ps
```

Visualizar os logs:

```bash
docker compose logs -f api
```

Encerrar os containers:

```bash
docker compose down
```

| Serviço | Porta no host |
| --- | --- |
| API Spring Boot | 8000 |
| MySQL | 3307 (localhost) |

O Dockerfile utiliza build multi-stage e executa
a aplicação com um usuário sem privilégios administrativos.

Volumes MySQL existentes não são reinicializados
automaticamente quando as credenciais são alteradas.

## 🔧 Variáveis de ambiente

| Variável | Descrição | Valor padrão |
| --- | --- | --- |
| PORT | Porta da aplicação local | 8000 |
| DB_HOST | Host do banco local | localhost |
| DB_PORT | Porta do banco local | 3306 |
| DB_NAME | Nome do banco | projeto_fullstack_db |
| DB_USER | Usuário do banco | root (local) / sgp_user (Compose) |
| DB_PASSWORD | Senha do banco | Obrigatório |
| MYSQL_ROOT_PASSWORD | Senha root do MySQL no Docker | Obrigatório no Docker |
| JWT_SECRET_KEY | Chave secreta JWT | Obrigatório |
| JWT_ACCESS_TOKEN_EXPIRES_MINUTES | Validade do access token | 60 minutos |
| JWT_REFRESH_TOKEN_EXPIRES_DAYS | Validade do refresh token | 30 dias |

O Spring Boot não carrega automaticamente o arquivo `.env`.
Na execução local, as variáveis devem estar disponíveis
no ambiente do processo.

O Docker Compose utiliza o arquivo `.env` para configurar
os containers.

Nunca versione senhas, tokens ou chaves secretas.

## 🔄 Migrações do banco de dados

O Flyway é responsável pelo versionamento do banco de dados.

As migrações estão localizadas em:

```
src/main/resources/db/migration/
```

A migração inicial:

```
V1__criacao_inicial.sql
```

É responsável pela criação das tabelas:

- usuarios
- projetos
- tarefas

As migrações são executadas automaticamente durante
a inicialização da aplicação.

O Hibernate utiliza `ddl-auto: validate` no ambiente
principal, deixando o gerenciamento do schema com o Flyway.

## 📖 Documentação Swagger

Com a aplicação em execução, acesse:

| Recurso | Endereço |
| --- | --- |
| Swagger UI | http://localhost:8000/api/docs |
| OpenAPI JSON | http://localhost:8000/v3/api-docs |
| Health Check | http://localhost:8000/health |

Para testar endpoints protegidos, utilize o botão
Authorize no Swagger e informe o access token JWT,
sem adicionar manualmente o prefixo Bearer.

## 🔐 Autenticação JWT

```mermaid
sequenceDiagram
    participant C as Cliente
    participant A as API
    participant B as Banco de Dados
    C->>A: POST /api/auth/login
    A->>B: Consulta usuario
    B-->>A: Dados do usuario
    A->>A: Valida credenciais
    A-->>C: Access Token + Refresh Token
    C->>A: Requisicao com Bearer Token
    A->>A: Valida token
    A-->>C: Resposta da API
```

Para acessar endpoints protegidos, envie o cabeçalho:

```
Authorization: Bearer <accessToken>
```

Para renovar o access token, envie o refresh token
no cabeçalho Authorization para o endpoint:

```
POST /api/auth/refresh
```

## 🌐 Endpoints da API

### Autenticação

| Método | Endpoint | Descrição |
| --- | --- | --- |
| POST | /api/auth/registrar | Cadastrar usuário |
| POST | /api/auth/login | Realizar login |
| POST | /api/auth/refresh | Renovar access token |
| GET | /api/auth/me | Consultar usuário autenticado |

### Usuários

| Método | Endpoint | Descrição |
| --- | --- | --- |
| GET | /api/usuarios | Listar usuários |
| GET | /api/usuarios/{id} | Buscar usuário |
| POST | /api/usuarios | Criar usuário |
| PUT | /api/usuarios/{id} | Atualizar usuário |
| DELETE | /api/usuarios/{id} | Excluir usuário |

### Projetos

| Método | Endpoint | Descrição |
| --- | --- | --- |
| GET | /api/projetos | Listar projetos |
| GET | /api/projetos/{id} | Buscar projeto |
| POST | /api/projetos | Criar projeto |
| PUT | /api/projetos/{id} | Atualizar projeto |
| DELETE | /api/projetos/{id} | Excluir projeto |
| GET | /api/projetos/{id}/tarefas | Listar tarefas do projeto |

### Tarefas

| Método | Endpoint | Descrição |
| --- | --- | --- |
| GET | /api/tarefas | Listar tarefas |
| GET | /api/tarefas/{id} | Buscar tarefa |
| POST | /api/tarefas | Criar tarefa |
| PUT | /api/tarefas/{id} | Atualizar tarefa |
| DELETE | /api/tarefas/{id} | Excluir tarefa |

### Monitoramento

| Método | Endpoint | Descrição |
| --- | --- | --- |
| GET | /health | Verificar disponibilidade da aplicação |

## 🔎 Filtros e paginação

Os endpoints de listagem utilizam Spring Data JPA
com suporte a paginação, ordenação e filtros.

| Recurso | Filtros |
| --- | --- |
| Usuários | status |
| Projetos | status, responsavelId |
| Tarefas | status, prioridade, projetoId |

Exemplo:

```
GET /api/projetos?status=ATIVO&page=0&size=20&sort=nome,asc
```

## 📡 Códigos de resposta HTTP

| Código | Descrição |
| --- | --- |
| 200 | Requisição realizada com sucesso |
| 201 | Recurso criado |
| 204 | Recurso removido |
| 400 | Erro de validação |
| 401 | Não autenticado |
| 403 | Acesso negado |
| 404 | Recurso não encontrado |
| 409 | Conflito de dados |
| 500 | Erro interno do servidor |

O tratamento de exceções é centralizado utilizando
`@RestControllerAdvice`.

## 🧪 Testes automatizados

O projeto possui testes de integração utilizando
JUnit 5, Spring Boot Test, MockMvc e H2.

Os testes implementados verificam:

- Inicialização do contexto Spring Boot.
- Bloqueio de acesso sem autenticação.
- Fluxo de cadastro, login e acesso a uma rota protegida.

Para executar:

```bash
mvn clean test
```

O perfil de testes utiliza um banco H2 em memória,
sem depender de uma instância MySQL.

## 🔗 Integração com o front-end

A API REST está integrada a uma aplicação web desenvolvida
com React, Vite, Bootstrap e Axios.

O front-end disponibiliza uma interface responsiva para
gerenciamento de usuários, projetos e tarefas, com
autenticação JWT e dashboard de indicadores.

Repositório:

[sgp-react-web](https://github.com/WillamsRamos/sgp-react-web)

## 📚 Conceitos aplicados

- Programação Orientada a Objetos.
- Encapsulamento.
- Abstração.
- Interfaces.
- Injeção de dependências.
- Arquitetura em camadas.
- API REST.
- DTOs e Java Records.
- Relacionamentos entre entidades.
- Tratamento de exceções.
- Validação de dados.
- Autenticação JWT.
- Paginação e filtros.
- Testes de integração.
- Versionamento de banco de dados.
- Conventional Commits.
- Containerização.

## 📈 Status do projeto

- [x]  Estrutura da API REST.
- [x]  Entidades e relacionamentos.
- [x]  Repositories e Services.
- [x]  CRUD de usuários, projetos e tarefas.
- [x]  Autenticação JWT.
- [x]  Documentação Swagger.
- [x]  Migrações Flyway.
- [x]  Configuração Docker.
- [x]  Implementação dos testes automatizados.
- [x]  Validação da compilação e empacotamento.
- [x]  Validação final dos testes automatizados.
- [x]  Validação da execução dos containers.
- [x]  Atualização das dependências do backend.
- [x]  Auditoria com OWASP Dependency-Check.
- [x]  Verificação de segredos com Gitleaks.
- [x]  Verificação de arquivos sensíveis no histórico Git.
- [ ]  Correção das vulnerabilidades remanescentes.
- [ ]  Restrição do Swagger em ambiente de produção.
- [ ]  Controle de permissões por perfil de usuário.
- [ ]  Ampliação da cobertura de testes.
- [ ]  Pipeline de CI/CD.
- [ ]  Deploy em nuvem.

## 🔍 Auditoria de segurança

Durante a evolução do projeto, foram realizadas auditorias
de dependências e verificações de segredos no código-fonte.

### Ferramentas utilizadas

- OWASP Dependency-Check.
- Gitleaks 8.30.1.
- Git.

### Atualização de dependências

| Dependência | Versão anterior | Versão atual |
| --- | --- | --- |
| Spring Boot | 3.3.4 | 3.5.16 |
| Springdoc OpenAPI | 2.6.0 | 2.10.3 |
| Swagger UI | 5.17.14 | 5.36.0 |

### Resultados da auditoria de dependências

| Indicador | Antes | Depois |
| --- | --- | --- |
| Vulnerabilidades distintas reportadas | 25 | 2 |
| Ocorrências reportadas | 50 | 4 |

As vulnerabilidades remanescentes estão relacionadas
ao DOMPurify incorporado ao Swagger UI:

- CVE-2026-144292.
- CVE-2026-140391.

A atualização da base NVD apresentou limitações de acesso.
Por isso, os resultados das auditorias não são plenamente
comparáveis e não representam uma análise completa e
atualizada de todas as dependências.

### Verificação de segredos

Auditoria realizada em 28/12/2026.

| Verificação | Resultado |
| --- | --- |
| Commits analisados em 28/12/2026 | 22 |
| Segredos detectados no histórico Git analisado | 0 |
| Proteção do arquivo .env | Confirmada |
| Credenciais reais no .env.example | Nenhuma |
| Dados pessoais na migration inicial | Nenhum |

O Gitleaks identificou uma chave JWT no arquivo .env local,
que está protegido pelo .gitignore e não é versionado.

Comandos utilizados:

```bash
gitleaks git --redact=100 --verbose .
gitleaks dir --redact=100 --verbose .
```

> Os resultados representam as verificações realizadas
na data da auditoria e não garantem a ausência de
vulnerabilidades na aplicação.
>

O projeto possui finalidade educacional e de portfólio,
não sendo destinado ao uso em produção com dados reais
sem a implementação de melhorias adicionais de segurança.

## 🛡️ Segurança e melhorias futuras

O projeto utiliza BCrypt, JWT, validação de dados,
variáveis de ambiente e proteção de endpoints.

A implementação atual ainda necessita de melhorias
antes de ser utilizada em produção, especialmente:

- Autorização por perfil e propriedade dos recursos.
- Restrição das origens permitidas pelo CORS.
- Revisão das dependências.
- Validação adicional das regras de negócio.
- Ampliação dos testes de segurança.
- Configuração de HTTPS.

## 👨‍💻 Desenvolvedor

**Willams Ramos**

Desenvolvedor Back-end | Java | Spring Boot

[GitHub](https://img.shields.io/badge/GitHub-WillamsRamos-181717?style=for-the-badge&logo=github)

## 🤝 Agradecimentos

Ao professor Alexandre Júnior, pelo apoio técnico
e colaboração durante o desenvolvimento do projeto.

---

Desenvolvido por Willams Ramos.