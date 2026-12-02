# Gramática libre de contexto: delimitadores balanceados

## 1. Objetivo

Definir una gramática libre de contexto capaz de generar secuencias balanceadas de paréntesis, corchetes y llaves.

El propósito es demostrar cómo, mediante un conjunto de reglas de producción, es posible construir diferentes secuencias cuyos símbolos de apertura y cierre se encuentren correctamente emparejados.

## 2. Definición de la gramática

La gramática está compuesta por los siguientes elementos:

**Símbolo inicial:**

- `S`

**Símbolos no terminales:**

- `S`

**Símbolos terminales:**

- `(`, `)`, `[`, `]`, `{`, `}`

**Reglas de producción:**

```text
S → SS
S → (S)
S → [S]
S → {S}
S → ε
```

### Descripción de las reglas

| Regla | Función |
|---|---|
| `S → SS` | Permite concatenar dos secuencias balanceadas. |
| `S → (S)` | Permite generar un par de paréntesis. |
| `S → [S]` | Permite generar un par de corchetes. |
| `S → {S}` | Permite generar un par de llaves. |
| `S → ε` | Permite generar una cadena vacía y finalizar una secuencia. |

## 3. Derivación de una cadena

Demostracion:

**Cadena que deseamos generar:**

```text
[()(){}]
```

Partiendo del símbolo inicial `S` y aplicamos las reglas de producción de manera sucesiva:

```text
S
⇒ [S]
⇒ [SS]
⇒ [(S)S]
⇒ [()S]
⇒ [()SS]
⇒ [()(S)S]
⇒ [()()S]
⇒ [()(){S}]
⇒ [()(){}]
```

### Explicación del proceso

1. Simbolo inicial `S`.
2.  `S → [S]` para generar el par de corchetes exterior.
3.  `S → SS` para permitir dos secuencias dentro de los corchetes.
4.  `S → (S)` para generar el primer par de paréntesis.
5.  `S → ε` para completar el primer par de paréntesis.
6.  `S → SS` para generar otra secuencia.
7.  `S → (S)` para construir el segundo par de paréntesis.
8.  `S → ε` para completar el segundo par.
9.  `S → {S}` para generar el par de llaves.
10. `S → ε` para completar el interior de las llaves.

**Resultado de la derivación:**

```text
[()(){}]
```

Se genera la secuencia mediante las reglas de aplicacion.

## 4. Otras cadenas generadas

```text
()
(())
()()
[()]
{[]}
[()(){}]
```

Estas secuencias representan diferentes combinaciones de delimitadores, incluyendo estructuras anidadas y concatenadas.

## Enlace al video de la defensa:

- https://drive.google.com/file/d/1YDPiCXvRP7KyhbhwsfBzKKShizsMPOi9/view?usp=sharing


