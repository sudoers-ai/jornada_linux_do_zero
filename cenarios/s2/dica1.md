**Dica 1: onde olhar.** Aqui contar não basta: é **somar** o valor (3ª coluna) por UF (2ª coluna).
O `awk` faz conta somando numa "memória" por grupo. O `-F,` diz que as colunas são separadas por
vírgula, e `$2` e `$3` são a 2ª e a 3ª coluna.
