# Procedures e functions em PostgreSQL

Rotinas criadas no banco do projeto **Crediário Dona Márcia**, no Supabase (PostgreSQL).
Todos os clientes e valores são fictícios.

- **Procedure:** faz uma ação no banco, como cadastrar ou pagar. Usa-se com `CALL`.
- **Function:** calcula e devolve um valor. Usa-se dentro de um `SELECT`.

| Nome | Tipo | O que faz |
|---|---|---|
| [`cadastrar_cliente`](procedures/cadastrar_cliente.sql) | procedure | Cadastra um cliente novo |
| [`pagar_parcela`](procedures/pagar_parcela.sql) | procedure | Marca uma parcela como paga |
| [`aumentar_limite`](procedures/aumentar_limite.sql) | procedure | Aumenta o limite de um cliente; recusa valor negativo |
| [`total_devido`](functions/total_devido.sql) | function | Devolve quanto um cliente ainda deve (0 se nada) |

## O que aprendi

- `CREATE OR REPLACE` altera uma rotina sem apagar. Para mudar os parâmetros, é preciso apagar antes com `DROP`.
- A chave primária continua valendo dentro da procedure: cadastrar o mesmo `id` duas vezes dá erro.
- Um `UPDATE` sem `WHERE` muda todas as linhas. Por isso a `aumentar_limite` também recusa valores negativos.
- `COALESCE(SUM(valor), 0)` devolve 0 quando o cliente não deve nada, em vez de um valor vazio.

Projeto completo: https://github.com/miguelfrancisca/site-crediario
