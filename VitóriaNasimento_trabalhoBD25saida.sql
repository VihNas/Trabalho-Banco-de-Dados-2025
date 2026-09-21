{
  "nbformat": 4,
  "nbformat_minor": 0,
  "metadata": {
    "colab": {
      "provenance": []
    },
    "kernelspec": {
      "name": "python3",
      "display_name": "Python 3"
    },
    "language_info": {
      "name": "python"
    }
  },
  "cells": [
    {
      "cell_type": "code",
      "source": [
        "!pip install ipython-sql -q\n",
        "!pip install prettytable==3.6.0 -q\n",
        "%load_ext sql\n",
        "%sql sqlite:///bd25.db"
      ],
      "metadata": {
        "id": "Qvdj0J7xu1FH"
      },
      "execution_count": 1,
      "outputs": []
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "DROP TABLE IF EXISTS TRABALHA_EM;\n",
        "DROP TABLE IF EXISTS DEPENDENTE;\n",
        "DROP TABLE IF EXISTS PROJETO;\n",
        "DROP TABLE IF EXISTS LOCALIZACOES_DEP;\n",
        "DROP TABLE IF EXISTS FUNCIONARIO;\n",
        "DROP TABLE IF EXISTS DEPARTAMENTO;"
      ],
      "metadata": {
        "id": "xL0xKL2ZQkL0",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "e55aa618-fa3f-40e2-fc67-3f833eee5905"
      },
      "execution_count": 2,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n",
            "Done.\n",
            "Done.\n",
            "Done.\n",
            "Done.\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 2
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE DEPARTAMENTO(\n",
        "  Dnumero INT PRIMARY KEY,\n",
        "  Dnome VARCHAR(50),\n",
        "  Cpf_gerente CHAR(11),\n",
        "  Data_inicio_gerente DATE\n",
        ");\n",
        "\n"
      ],
      "metadata": {
        "id": "Bx2xc0s0pC6k",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "363babc6-8d32-4c41-ce68-38e7b8ff401b"
      },
      "execution_count": 3,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 3
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE FUNCIONARIO(\n",
        "  Cpf CHAR(11) PRIMARY KEY,\n",
        "  Nome VARCHAR(100),\n",
        "  Datanasc DATE,\n",
        "  Endereco VARCHAR(200),\n",
        "  Sexo CHAR(1),\n",
        "  Salario DECIMAL(10,2),\n",
        "  Cpf_supervisor CHAR(11),\n",
        "  Dnumero INT,\n",
        "  FOREIGN KEY(Dnumero) REFERENCES DEPARTAMENTO(Dnumero)\n",
        ");\n",
        "\n"
      ],
      "metadata": {
        "id": "zcrtk-L3qOjs",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "63ef53bf-d23e-4492-b150-a478b7f5e442"
      },
      "execution_count": 4,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 4
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE LOCALIZACOES_DEP (\n",
        "  Dnumero INT,\n",
        "  Dlocal VARCHAR(100),\n",
        "  FOREIGN KEY (Dnumero) REFERENCES DEPARTAMENTO(Dnumero)\n",
        ");"
      ],
      "metadata": {
        "id": "PzXlJlgvqRJn",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "9b01e58e-bd4a-4902-bd1c-10d42584db7d"
      },
      "execution_count": 5,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 5
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE PROJETO(\n",
        "  Projnumero INT PRIMARY KEY,\n",
        "  Projnome VARCHAR(100),\n",
        "  Projlocal VARCHAR(100),\n",
        "  Dnumero INT,\n",
        "  FOREIGN KEY (Dnumero) REFERENCES DEPARTAMENTO(Dnumero)\n",
        ");"
      ],
      "metadata": {
        "id": "3rB3Rtt6qTl6",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "c94f9b60-09cd-45d3-eb3f-e49b86a901d3"
      },
      "execution_count": 6,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 6
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE TRABALHA_EM(\n",
        "  Fcpf CHAR (11),\n",
        "  Projnumero INT,\n",
        "  Horas DECIMAL(5,2),\n",
        "  FOREIGN KEY (Fcpf) REFERENCES FUNCIONARIO(Cpf),\n",
        "  FOREIGN KEY (Projnumero) REFERENCES PROJETO (Projnumero)\n",
        ");"
      ],
      "metadata": {
        "id": "o3jTKZXQqVie",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "85d34862-0883-4f87-e15e-5181fb4481e9"
      },
      "execution_count": 7,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 7
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "CREATE TABLE DEPENDENTE (\n",
        "  Fcpf CHAR(11),\n",
        "  Nome_dependente VARCHAR(100),\n",
        "  Sexo CHAR(1),\n",
        "  Datanasc DATE,\n",
        "  Parentesco VARCHAR(50),\n",
        "  FOREIGN KEY (Fcpf) REFERENCES FUNCIONARIO(Cpf)\n",
        ");"
      ],
      "metadata": {
        "id": "EJWcDg0PqXbv",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "ea5e7597-39cf-49f1-ac35-bbf4fb4fb825"
      },
      "execution_count": 8,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 8
        }
      ]
    },
    {
      "cell_type": "markdown",
      "source": [
        "Dados para teste"
      ],
      "metadata": {
        "id": "Sa6GXvH-udP-"
      }
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO DEPARTAMENTO VALUES\n",
        "(1, 'Pesquisa', '11111111111', '2020-01-01'),\n",
        "(5, 'Administração', '22222222222', '2019-09-19'),\n",
        "(10, 'Operações', '33333333333', '2021-02-21');"
      ],
      "metadata": {
        "id": "zDb9bjKKuhiW",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "0637e913-aa30-4381-a9c1-820f8fde1888"
      },
      "execution_count": 9,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "3 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 9
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO FUNCIONARIO VALUES\n",
        "('11111111111', 'Marcos Viana', '1980-04-18', 'Rua Azul, Coxim-MS', 'M', 15500, NULL, 1),\n",
        "('22222222222', 'Flávia Ferreira', '1977-11-03', 'Rua Diamante, Campo Grande-MS', 'F', 16200, NULL, 5),\n",
        "('33333333333', 'Ricardo de Castro', '1985-06-27', 'Rua Primavera, Rio Verde-MS', 'M', 17100, NULL, 10),\n",
        "('44444444444', 'Maria Julia Silva', '1999-05-10', 'Rua Amarela, Coxim-MS', 'F', 7500, NULL, 1),\n",
        "('55555555555', 'Carlinda Almeida Mendonça', '1997-10-02', 'Rua Branca, Coxim-MS', 'F', 9500, NULL, 1),\n",
        "('66666666666', 'Juliano Florencio', '1992-02-12', 'Rua Verde, Coxim-MS', 'M', 5200, NULL, 5),\n",
        "('77777777777', 'Lucas Pereira', '1988-08-08', 'Rua Marrom, Campo Grande-MS', 'M', 11500, NULL, 10);"
      ],
      "metadata": {
        "id": "w-1sVMQwwqu-",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "62dc1c67-afac-4112-a824-f03d293e37e2"
      },
      "execution_count": 10,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "7 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 10
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO LOCALIZACOES_DEP VALUES\n",
        "(1, 'Coxim'),\n",
        "(5, 'Campo Grande'),\n",
        "(10, 'Rio Verde');"
      ],
      "metadata": {
        "id": "F3XwbMuM1D9X",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "a73415af-8fe3-49cd-d6b3-7c35301f0693"
      },
      "execution_count": 11,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "3 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 11
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO PROJETO VALUES\n",
        "(1, 'Alpha', 'Coxim', 1),\n",
        "(2, 'Beta', 'Campo Grande', 5),\n",
        "(3, 'Gamma', 'Rio Verde', 10),\n",
        "(7, 'ProjetoX', 'Coxim', 1);"
      ],
      "metadata": {
        "id": "kFbdOKVI1ytt",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "96cc445a-f2e3-45d9-a5c3-d6945ed507cc"
      },
      "execution_count": 12,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "4 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 12
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO TRABALHA_EM VALUES\n",
        "('44444444444', 1, 20),\n",
        "('55555555555', 2, 15),\n",
        "('77777777777', 3, 30);"
      ],
      "metadata": {
        "id": "e7XMID0A2QH8",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "dbaeec65-a615-4f16-a4c6-5ad61098c4ca"
      },
      "execution_count": 13,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "3 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 13
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "INSERT INTO DEPENDENTE VALUES\n",
        "('44444444444', 'Carlos da Silva', 'M', '2010-05-01', 'Filho');"
      ],
      "metadata": {
        "id": "ml2ZBpz22o0I",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "86ee71a5-0b65-457b-a225-b487ebf2a19d"
      },
      "execution_count": 14,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "1 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 14
        }
      ]
    },
    {
      "cell_type": "markdown",
      "source": [
        "**Consultas**"
      ],
      "metadata": {
        "id": "GIp6kabBUxzq"
      }
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT Datanasc, Endereco\n",
        "From FUNCIONARIO\n",
        "WHERE Nome='Maria Julia Silva';"
      ],
      "metadata": {
        "id": "_4EU6O7dU1ba",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 95
        },
        "outputId": "4475021e-7c05-4bdb-e1c4-5f2b5208bcb4"
      },
      "execution_count": 15,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('1999-05-10', 'Rua Amarela, Coxim-MS')]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Datanasc</th>\n",
              "            <th>Endereco</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>1999-05-10</td>\n",
              "            <td>Rua Amarela, Coxim-MS</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 15
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT F.nome, F.Endereco\n",
        "FROM FUNCIONARIO F\n",
        "JOIN DEPARTAMENTO D ON F.Dnumero=D.Dnumero\n",
        "WHERE D.DNOME='Pesquisa';"
      ],
      "metadata": {
        "id": "OhU-HbADU0Ms",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 137
        },
        "outputId": "ba5a9436-e93c-4ddf-dafb-c0c79072dea4"
      },
      "execution_count": 16,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('Marcos Viana', 'Rua Azul, Coxim-MS'),\n",
              " ('Maria Julia Silva', 'Rua Amarela, Coxim-MS'),\n",
              " ('Carlinda Almeida Mendonça', 'Rua Branca, Coxim-MS')]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Nome</th>\n",
              "            <th>Endereco</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>Rua Azul, Coxim-MS</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Maria Julia Silva</td>\n",
              "            <td>Rua Amarela, Coxim-MS</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Carlinda Almeida Mendonça</td>\n",
              "            <td>Rua Branca, Coxim-MS</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 16
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT P.Projnumero,\n",
        "       P.Dnumero,\n",
        "       F.Nome AS Sobrenome_Gerente,\n",
        "       F.Endereco,\n",
        "       F.Datanasc\n",
        "FROM PROJETO P\n",
        "JOIN DEPARTAMENTO D ON P.Dnumero = D.Dnumero\n",
        "JOIN FUNCIONARIO F ON D.Cpf_gerente = F.Cpf\n",
        "WHERE P.Projlocal = 'Coxim';"
      ],
      "metadata": {
        "id": "kwZ8CLNlWssO",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 116
        },
        "outputId": "a1505e81-a977-4455-de56-84921d71c24d"
      },
      "execution_count": 17,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[(1, 1, 'Marcos Viana', 'Rua Azul, Coxim-MS', '1980-04-18'),\n",
              " (7, 1, 'Marcos Viana', 'Rua Azul, Coxim-MS', '1980-04-18')]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Projnumero</th>\n",
              "            <th>Dnumero</th>\n",
              "            <th>Sobrenome_Gerente</th>\n",
              "            <th>Endereco</th>\n",
              "            <th>Datanasc</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>1</td>\n",
              "            <td>1</td>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>Rua Azul, Coxim-MS</td>\n",
              "            <td>1980-04-18</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>7</td>\n",
              "            <td>1</td>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>Rua Azul, Coxim-MS</td>\n",
              "            <td>1980-04-18</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 17
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT Cpf FROM FUNCIONARIO;"
      ],
      "metadata": {
        "id": "5SUzTaeSWswY",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 221
        },
        "outputId": "35f35d14-8a11-4c8a-ad75-1886797ed4c8"
      },
      "execution_count": 18,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('11111111111',),\n",
              " ('22222222222',),\n",
              " ('33333333333',),\n",
              " ('44444444444',),\n",
              " ('55555555555',),\n",
              " ('66666666666',),\n",
              " ('77777777777',)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Cpf</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>11111111111</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>22222222222</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>33333333333</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>44444444444</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>55555555555</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>66666666666</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>77777777777</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 18
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT F.Cpf, D.Dnome\n",
        "FROM FUNCIONARIO F\n",
        "CROSS JOIN DEPARTAMENTO D;"
      ],
      "metadata": {
        "id": "d8cY_AHEXbIN",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 514
        },
        "outputId": "79e74695-49d3-4ce0-d95f-e7b74b7198c6"
      },
      "execution_count": 19,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('11111111111', 'Pesquisa'),\n",
              " ('11111111111', 'Administração'),\n",
              " ('11111111111', 'Operações'),\n",
              " ('22222222222', 'Pesquisa'),\n",
              " ('22222222222', 'Administração'),\n",
              " ('22222222222', 'Operações'),\n",
              " ('33333333333', 'Pesquisa'),\n",
              " ('33333333333', 'Administração'),\n",
              " ('33333333333', 'Operações'),\n",
              " ('44444444444', 'Pesquisa'),\n",
              " ('44444444444', 'Administração'),\n",
              " ('44444444444', 'Operações'),\n",
              " ('55555555555', 'Pesquisa'),\n",
              " ('55555555555', 'Administração'),\n",
              " ('55555555555', 'Operações'),\n",
              " ('66666666666', 'Pesquisa'),\n",
              " ('66666666666', 'Administração'),\n",
              " ('66666666666', 'Operações'),\n",
              " ('77777777777', 'Pesquisa'),\n",
              " ('77777777777', 'Administração'),\n",
              " ('77777777777', 'Operações')]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Cpf</th>\n",
              "            <th>Dnome</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>11111111111</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>11111111111</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>11111111111</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>22222222222</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>22222222222</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>22222222222</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>33333333333</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>33333333333</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>33333333333</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>44444444444</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>44444444444</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>44444444444</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>55555555555</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>55555555555</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>55555555555</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>66666666666</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>66666666666</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>66666666666</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>77777777777</td>\n",
              "            <td>Pesquisa</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>77777777777</td>\n",
              "            <td>Administração</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>77777777777</td>\n",
              "            <td>Operações</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 19
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT Nome,Salario FROM FUNCIONARIO;"
      ],
      "metadata": {
        "id": "LqF9s9atXbOX",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 221
        },
        "outputId": "a62bc4ce-0258-4cd3-f464-c9ae0bc8d12d"
      },
      "execution_count": 20,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('Marcos Viana', 15500),\n",
              " ('Flávia Ferreira', 16200),\n",
              " ('Ricardo de Castro', 17100),\n",
              " ('Maria Julia Silva', 7500),\n",
              " ('Carlinda Almeida Mendonça', 9500),\n",
              " ('Juliano Florencio', 5200),\n",
              " ('Lucas Pereira', 11500)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Nome</th>\n",
              "            <th>Salario</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>15500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Flávia Ferreira</td>\n",
              "            <td>16200</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Ricardo de Castro</td>\n",
              "            <td>17100</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Maria Julia Silva</td>\n",
              "            <td>7500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Carlinda Almeida Mendonça</td>\n",
              "            <td>9500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Juliano Florencio</td>\n",
              "            <td>5200</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Lucas Pereira</td>\n",
              "            <td>11500</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 20
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT DISTINCT Salario\n",
        "FROM FUNCIONARIO;"
      ],
      "metadata": {
        "id": "GvHB6FAErAlL",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 221
        },
        "outputId": "2001f1a2-c9c3-44ea-e03e-278df8621fce"
      },
      "execution_count": 21,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[(15500,), (16200,), (17100,), (7500,), (9500,), (5200,), (11500,)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Salario</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>15500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>16200</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>17100</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>7500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>9500</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>5200</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>11500</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 21
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT Nome,Endereco\n",
        "FROM FUNCIONARIO\n",
        "WHERE Endereco LIKE '%Coxim%';"
      ],
      "metadata": {
        "id": "jJYsgBU2XbR6",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 158
        },
        "outputId": "773ee8b7-4d2f-4c6e-9ac1-5bf08aa4acff"
      },
      "execution_count": 22,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('Marcos Viana', 'Rua Azul, Coxim-MS'),\n",
              " ('Maria Julia Silva', 'Rua Amarela, Coxim-MS'),\n",
              " ('Carlinda Almeida Mendonça', 'Rua Branca, Coxim-MS'),\n",
              " ('Juliano Florencio', 'Rua Verde, Coxim-MS')]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Nome</th>\n",
              "            <th>Endereco</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>Rua Azul, Coxim-MS</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Maria Julia Silva</td>\n",
              "            <td>Rua Amarela, Coxim-MS</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Carlinda Almeida Mendonça</td>\n",
              "            <td>Rua Branca, Coxim-MS</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>Juliano Florencio</td>\n",
              "            <td>Rua Verde, Coxim-MS</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 22
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT Nome, Salario\n",
        "FROM FUNCIONARIO\n",
        "WHERE Dnumero=5 and Salario BETWEEN 5000 AND 10000;"
      ],
      "metadata": {
        "id": "ShCJVdolXbVp",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 95
        },
        "outputId": "0c82b6d6-83ee-4e70-bc08-05be12294f14"
      },
      "execution_count": 23,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('Juliano Florencio', 5200)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Nome</th>\n",
              "            <th>Salario</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>Juliano Florencio</td>\n",
              "            <td>5200</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 23
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "UPDATE PROJETO\n",
        "SET Projlocal = 'Rio Verde',\n",
        "    Dnumero = 10\n",
        "WHERE Projnumero = 7;"
      ],
      "metadata": {
        "id": "WM7HedOtfpWk",
        "colab": {
          "base_uri": "https://localhost:8080/"
        },
        "outputId": "3685da36-bc20-45b4-ddb8-dffa7e800289"
      },
      "execution_count": 24,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "1 rows affected.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[]"
            ]
          },
          "metadata": {},
          "execution_count": 24
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT *\n",
        "FROM PROJETO\n",
        "WHERE Projnumero = 7;"
      ],
      "metadata": {
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 95
        },
        "id": "uzQ8_kynyR0n",
        "outputId": "72a0dd02-c42f-46e8-edf8-feb5fcde1fd6"
      },
      "execution_count": 25,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[(7, 'ProjetoX', 'Rio Verde', 10)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Projnumero</th>\n",
              "            <th>Projnome</th>\n",
              "            <th>Projlocal</th>\n",
              "            <th>Dnumero</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>7</td>\n",
              "            <td>ProjetoX</td>\n",
              "            <td>Rio Verde</td>\n",
              "            <td>10</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 25
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT *\n",
        "FROM FUNCIONARIO;"
      ],
      "metadata": {
        "id": "dmv5sPkysHW9",
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 221
        },
        "outputId": "475b343b-589c-41d1-ac6b-8c237caf8306"
      },
      "execution_count": 26,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('11111111111', 'Marcos Viana', '1980-04-18', 'Rua Azul, Coxim-MS', 'M', 15500, None, 1),\n",
              " ('22222222222', 'Flávia Ferreira', '1977-11-03', 'Rua Diamante, Campo Grande-MS', 'F', 16200, None, 5),\n",
              " ('33333333333', 'Ricardo de Castro', '1985-06-27', 'Rua Primavera, Rio Verde-MS', 'M', 17100, None, 10),\n",
              " ('44444444444', 'Maria Julia Silva', '1999-05-10', 'Rua Amarela, Coxim-MS', 'F', 7500, None, 1),\n",
              " ('55555555555', 'Carlinda Almeida Mendonça', '1997-10-02', 'Rua Branca, Coxim-MS', 'F', 9500, None, 1),\n",
              " ('66666666666', 'Juliano Florencio', '1992-02-12', 'Rua Verde, Coxim-MS', 'M', 5200, None, 5),\n",
              " ('77777777777', 'Lucas Pereira', '1988-08-08', 'Rua Marrom, Campo Grande-MS', 'M', 11500, None, 10)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>Cpf</th>\n",
              "            <th>Nome</th>\n",
              "            <th>Datanasc</th>\n",
              "            <th>Endereco</th>\n",
              "            <th>Sexo</th>\n",
              "            <th>Salario</th>\n",
              "            <th>Cpf_supervisor</th>\n",
              "            <th>Dnumero</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>11111111111</td>\n",
              "            <td>Marcos Viana</td>\n",
              "            <td>1980-04-18</td>\n",
              "            <td>Rua Azul, Coxim-MS</td>\n",
              "            <td>M</td>\n",
              "            <td>15500</td>\n",
              "            <td>None</td>\n",
              "            <td>1</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>22222222222</td>\n",
              "            <td>Flávia Ferreira</td>\n",
              "            <td>1977-11-03</td>\n",
              "            <td>Rua Diamante, Campo Grande-MS</td>\n",
              "            <td>F</td>\n",
              "            <td>16200</td>\n",
              "            <td>None</td>\n",
              "            <td>5</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>33333333333</td>\n",
              "            <td>Ricardo de Castro</td>\n",
              "            <td>1985-06-27</td>\n",
              "            <td>Rua Primavera, Rio Verde-MS</td>\n",
              "            <td>M</td>\n",
              "            <td>17100</td>\n",
              "            <td>None</td>\n",
              "            <td>10</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>44444444444</td>\n",
              "            <td>Maria Julia Silva</td>\n",
              "            <td>1999-05-10</td>\n",
              "            <td>Rua Amarela, Coxim-MS</td>\n",
              "            <td>F</td>\n",
              "            <td>7500</td>\n",
              "            <td>None</td>\n",
              "            <td>1</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>55555555555</td>\n",
              "            <td>Carlinda Almeida Mendonça</td>\n",
              "            <td>1997-10-02</td>\n",
              "            <td>Rua Branca, Coxim-MS</td>\n",
              "            <td>F</td>\n",
              "            <td>9500</td>\n",
              "            <td>None</td>\n",
              "            <td>1</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>66666666666</td>\n",
              "            <td>Juliano Florencio</td>\n",
              "            <td>1992-02-12</td>\n",
              "            <td>Rua Verde, Coxim-MS</td>\n",
              "            <td>M</td>\n",
              "            <td>5200</td>\n",
              "            <td>None</td>\n",
              "            <td>5</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>77777777777</td>\n",
              "            <td>Lucas Pereira</td>\n",
              "            <td>1988-08-08</td>\n",
              "            <td>Rua Marrom, Campo Grande-MS</td>\n",
              "            <td>M</td>\n",
              "            <td>11500</td>\n",
              "            <td>None</td>\n",
              "            <td>10</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 26
        }
      ]
    },
    {
      "cell_type": "code",
      "source": [
        "%%sql\n",
        "SELECT name FROM sqlite_master WHERE type='table';"
      ],
      "metadata": {
        "colab": {
          "base_uri": "https://localhost:8080/",
          "height": 200
        },
        "id": "7ovuRAwytMcX",
        "outputId": "91769aea-2513-4e3c-a347-6ccdbc4da6a4"
      },
      "execution_count": 27,
      "outputs": [
        {
          "output_type": "stream",
          "name": "stdout",
          "text": [
            " * sqlite:///bd25.db\n",
            "Done.\n"
          ]
        },
        {
          "output_type": "execute_result",
          "data": {
            "text/plain": [
              "[('DEPARTAMENTO',),\n",
              " ('FUNCIONARIO',),\n",
              " ('LOCALIZACOES_DEP',),\n",
              " ('PROJETO',),\n",
              " ('TRABALHA_EM',),\n",
              " ('DEPENDENTE',)]"
            ],
            "text/html": [
              "<table>\n",
              "    <thead>\n",
              "        <tr>\n",
              "            <th>name</th>\n",
              "        </tr>\n",
              "    </thead>\n",
              "    <tbody>\n",
              "        <tr>\n",
              "            <td>DEPARTAMENTO</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>FUNCIONARIO</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>LOCALIZACOES_DEP</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>PROJETO</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>TRABALHA_EM</td>\n",
              "        </tr>\n",
              "        <tr>\n",
              "            <td>DEPENDENTE</td>\n",
              "        </tr>\n",
              "    </tbody>\n",
              "</table>"
            ]
          },
          "metadata": {},
          "execution_count": 27
        }
      ]
    }
  ]
}
