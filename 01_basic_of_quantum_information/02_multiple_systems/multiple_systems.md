# Sistemas quânticos múltiplos

Nesta seção iremos explorar sistemas quânticos com mais de 1 qubit.

Vamos sair da ideia de um único qubit e explorar sistemas com múltiplos qubits.

> [!NOTE]
> Quando juntamos dois ou mais qubits, não estamos juntandos apenas os seus valores. Estamos criando um novo sistema quântico, cujo o estado precisa ser descrito matematicamente como um todo.

## Como combinar sistemas?

$$X = \{0,1\}$$

$$Y = \{0,1\}$$

$$
X \times Y = \{00,01,10,11\}
$$

Perceba, 2 qubits podem representar 4 estados diferentes, 3 qubits representam 8 estados diferentes, 4 qubits representam 16 estados diferentes e assim por diante.

---

## Produto cartesiano

O produto cartesiano combina os estados possíveis de sistemas clássicos. Para dois sistemas com os estados $X = \{0,1\}$ e $Y = \{0,1\}$, temos:

$$
X \times Y = \{00,01,10,11\}
$$

Assim, dois qubits têm quatro estados da base computacional, três qubits têm oito, quatro qubits têm dezesseis, e assim por diante. Para descrever os estados quânticos conjuntos, usamos o produto tensorial.

### Química computacional

<div style="display: flex; align-items: center; gap: 24px; padding: 18px; margin: 16px 0; border: 1px solid #88888855; border-radius: 12px; ">

<img  src="image.png"  alt="Representação de uma estrutura molecular"  style="  width: 130px;  height: 130px;    object-fit: contain;    flex-shrink: 0;  " />

<div style="flex: 1;">
&#x20;   A combinação de sistemas quânticos permite representar matematicamente interações entre múltiplos elétrons e simular estruturas moleculares.

Essa abordagem é utilizada em métodos como **Hartree-Fock** e em algoritmos quânticos como **VQE (Variational Quantum Eigensolver)**, que busca estimar a energia fundamental de sistemas quânticos.

</div>

</div>

---

## Produto tensorial

O produto tensorial combina os estados quânticos individuais em um estado conjunto. Lembre-se da representação dos estados de um qubit na notação de Dirac:

$$
|0\rangle =
\begin{bmatrix}1\\0\end{bmatrix}
\qquad
|1\rangle =
\begin{bmatrix}0\\1\end{bmatrix}
$$

Imagine que cada qubit esteja no estado:

$$
|+\rangle = \frac{1}{\sqrt{2}}(|0\rangle+|1\rangle)
$$

Quando combinamos os dois qubits fazemos:

$$
|+\rangle\otimes|+\rangle
$$

Aplicando a propriedade distributiva do produto tensorial, temos:

$$
=\frac{1}{2}(
|0\rangle\otimes|0\rangle+
|0\rangle\otimes|1\rangle+
|1\rangle\otimes|0\rangle+
|1\rangle\otimes|1\rangle)
$$

Portanto:

$$
\boxed{
|\psi\rangle =
\frac{1}{2}(|00\rangle+|01\rangle+|10\rangle+|11\rangle)
}
$$

O resultadoé um vetor de 4 aplitudes:

$$
|\psi\rangle =
\begin{bmatrix}
1/2\\
1/2\\
1/2\\
1/2
\end{bmatrix}
$$

> [!NOTE]
> o produto tensorial não está simplesmente somando os estados. Ele constrói um novo espaço vetorial, combinando as amplitudes dos sistemas individuais.

É essa operação que permite representar matematicamente sistemas com vários qubits.

## Depois do produto tensorial, os estados do produto:

Aqui surge uma distinção fundamental.

Nem todo estado de dois qubits pode ser separado em dois estados individuais.

Um estado que pode ser escrito como:

$$
|\psi\rangle=|\phi\rangle\otimes|\varphi\rangle
$$

é chamado de estado produto.

Exemplo:

$$
|\psi\rangle =
\frac{1}{2}(|00\rangle+|01\rangle+|10\rangle+|11\rangle)
$$

Pode ser separado em:

$$|\psi\rangle=|+\rangle\otimes|+\rangle$$

Isso significa que o estado conjunto pode ser descrito a partir dos estados individuais.

Essa ideia prepara você para compreender o conceito mais importante que vem a seguir: emaranhamento quântico.

## Emaranhamento quântico

O emaranhamento quântico é quando duas ou mais partículas passam a compartilhar um único estado físico juntos.

<p align="center">
  <img
    src="./assets/emaranhamento.svg"
    alt="Introdução à Computação Quântica"
    width="90%"
  />
</p>

Considere agora:

$$
|\Phi^+\rangle =
\frac{1}{\sqrt{2}}(|00\rangle+|11\rangle)
$$

Esse estado poossui uma característica diferente, não pode ser representado como:

$$
|\phi\rangle\otimes|\varphi\rangle
$$

Ele é um estado emaranhado. Quando formos medir os dois qubits na base computacional:

- Se o primeiro qubit for 0 o segundo será 0
- Se o primeiro qubit for 1, o segundo qubit será um

isso não significa que os qubits estejam armazenando o mesmo valor, significa que o estado conjunto apresenta correlações quânticas que não podem ser explicadas por estados individuais independentes.

> [!TIP]
> E por que o eramanhamento quântico importa?
> Ele é um recurso central em protocolos de informação quântica
>

Por que o estado de Bell não pode ser separado?

Observamos até agora que o estado de dois qubits pode ser o estado do produto, ou seja, pode ser escrito como:

$$
|\psi\rangle=|\phi\rangle\otimes|\varphi\rangle
$$

Pode ser escrito como:

$$
|+\rangle\otimes|+\rangle
=
\frac{1}{2}(|00\rangle+|01\rangle+|10\rangle+|11\rangle)
$$

Neste caso, conseguimos ver o estado individual de cada qubit.

O que muda no emaranhamento?

Considere agora o estado:

$$
|\Phi^+\rangle=
\frac{1}{\sqrt{2}}(|00\rangle+|11\rangle)
$$

Diferentemente do exemplo anterior, não temos os quatro estados com amplitudes iguais. Temos apenas duas possibilidades na base computacional.

Mas isso, isoladamente, não prova que existe emaranhamento. Precisamos verificar se o estado pode ser separado matematicamente.

Vamos supor que:

$$
|\Phi^+\rangle=|\phi\rangle\otimes|\psi\rangle
$$

Cada qubit possui duas aplitudes:

$$
|\phi\rangle=a|0\rangle+b|1\rangle
$$

$$
|\psi\rangle=c|0\rangle+d|1\rangle
$$


Aplicando o produto tensorial:

$$
\begin{aligned}
|\phi\rangle\otimes|\psi\rangle
={}&ac|00\rangle+ad|01\rangle\\
&+bc|10\rangle+bd|11\rangle
\end{aligned}
$$

Agora compare com o estado de Bell:

$$
\frac{1}{\sqrt{2}}|00\rangle+
\frac{1}{\sqrt{2}}|11\rangle
$$

Para que fossem iguais, precisaríamos satisfazer:

$$
\begin{cases}
ac=1/\sqrt{2}\\
ad=0\\
bc=0\\
bd=1/\sqrt{2}
\end{cases}
$$

Observe a contradição:
- Como $ac\ne0$, tanto $a$ quanto $c$ precisam ser diferentes de zero.
- Como $ad=0$ e $a\ne0$, necessariamente $d=0$.
- Mas, se $d=0$, então $bd=0$, contradizendo $bd=1/\sqrt{2}$.
Portanto, não existe essa fatoração.

$$
\boxed{
|\Phi^+\rangle\ne|\phi\rangle\otimes|\psi\rangle
}
$$

> [!TIP]
> Estado produto: pode ser separado em estados individuais

> [!TIP]
> Estado emaranhado: nào pode ser separado em estados individuais

> [!TIP]
> O emaranhamento é uma propriedade do estado conjunto, não uma propriedade isolada de cada qubit.

## Continuação de medições múltiplas

Estado completo medindo o segundo qubit:

$$
\begin{aligned}
|\psi\rangle={}&
\frac{1}{\sqrt2}|00\rangle+
\frac12|01\rangle\\
&+\frac{1}{2\sqrt2}|10\rangle
-\frac{1}{2\sqrt2}|11\rangle
\end{aligned}
$$

Queremos calcular o apenas o primeiro qubit:

1. Passo, precismos agrupar os termos pelo primeiro qubit

$$
\begin{aligned}
|\psi\rangle={}&
|0\rangle\otimes
\left(\frac{1}{\sqrt2}|0\rangle+\frac12|1\rangle\right)\\
&+
|1\rangle\otimes
\left(\frac{1}{2\sqrt2}|0\rangle-\frac{1}{2\sqrt2}|1\rangle\right)
\end{aligned}
$$

2. Passo 2: Calcular as probabilidades

Para obtermos P(X=0) (por que queremos obter isso?), calculamos a soma dos módulos dos coeficientes do primeiro grupo.

$$
P(X=0)=\left|\frac1{\sqrt2}\right|^2+
\left|\frac12\right|^2
$$

isso dá no total: 75%

Para obter $X=1$: 1 / 8 + 1 / 8 = 1 / 4, ou seja, 25%.

3. Para calcular o estados após a medição

Se o resultado for $X=0$, mantemos o primeiro grupo:

$$
|0\rangle\otimes
\frac{
\frac1{\sqrt2}|0\rangle+\frac12|1\rangle
}{\sqrt{3}/2}
$$

Simplificando:

$$
\boxed{
|0\rangle\otimes
\left(
\sqrt{\frac23}|0\rangle+
\frac1{\sqrt3}|1\rangle
\right)
}
$$

Se o resultado for $X=1$:

$$
\boxed{
|1\rangle\otimes
\frac{|0\rangle-|1\rangle}{\sqrt2}
}
$$


> [!NOTE]
> Medir um qubit não siginifica necessariamente medir os demais

5. Medindo o segundo qubit

Agrupar os termos pelo segundo qubit

$$
\begin{aligned}
|\psi\rangle={}&
\left(
\frac1{\sqrt2}|0\rangle+
\frac1{2\sqrt2}|1\rangle
\right)\otimes|0\rangle\\
&+
\left(
\frac12|0\rangle-
\frac1{2\sqrt2}|1\rangle
\right)\otimes|1\rangle
\end{aligned}
$$

Calcular as probabilidades:

$$
P(Y=0)=\frac12+\frac18=\frac58
$$

$$
P(Y=1)=\frac14+\frac18=\frac38
$$

## 7. Operação e portas quânticas

