\# RPG Online — Banco de Dados



\## Sobre o projeto



Projeto desenvolvido para a disciplina de Banco de Dados do curso Programador Full Stack do SENAI-DF.



O objetivo é implementar um banco de dados relacional para um jogo de RPG online, seguindo o modelo entidade-relacionamento fornecido na atividade.



\## Tecnologias utilizadas



\- Microsoft SQL Server

\- SQL Server Management Studio (SSMS)

\- SQL — Structured Query Language

\- Git e GitHub



\## Estrutura do banco de dados



| Tabela | Finalidade |

|---|---|

| USUARIOS | Armazenar os dados dos usuários. |

| CLASSES | Armazenar as classes dos personagens. |

| HABILIDADES | Armazenar as habilidades disponíveis. |

| PERSONAGENS | Armazenar os personagens dos usuários. |

| CLASSES\_HABILIDADES | Relacionar classes e habilidades. |



\## Relacionamentos



\- USUARIOS e PERSONAGENS: 1:N.

\- CLASSES e PERSONAGENS: 1:N.

\- CLASSES e HABILIDADES: N:N, por meio da tabela CLASSES\_HABILIDADES.



\## Recursos implementados



\- Cinco tabelas relacionais.

\- Cinco chaves primárias, sendo uma composta.

\- Quatro chaves estrangeiras.

\- Numeração automática com IDENTITY.

\- Restrições NOT NULL e UNIQUE.

\- Integridade referencial.



\## Como executar



1\. Abra o SQL Server Management Studio.

2\. Conecte-se a uma instância do SQL Server.

3\. Abra o arquivo RPGOnline.sql.

4\. Pressione F5 para executar o script.

5\. Atualize a lista de bancos de dados.



O banco RPGOnline e suas cinco tabelas serão criados automaticamente.



\*\*Importante:\*\* o script deve ser executado em uma instância onde o banco RPGOnline ainda não exista.



\## Testes realizados



\- Verificação das tabelas e dos tipos de dados.

\- Validação das chaves primárias e estrangeiras.

\- Inserção de registros válidos.

\- Rejeição de relacionamentos inválidos.

\- Rejeição de chaves compostas duplicadas.

\- Rejeição de e-mails duplicados.

\- Consultas relacionais utilizando INNER JOIN.

\- Execução integral do script em um banco independente de validação.



Todos os testes realizados apresentaram os resultados esperados.



\## Segurança



O campo Senha foi dimensionado para armazenar hashes de senhas. A geração e a validação desses hashes deverão ser implementadas pela aplicação.



\## Autor



Samey Rangel Filippin



SENAI-DF — Programador Full Stack



Dezembro de 2026

